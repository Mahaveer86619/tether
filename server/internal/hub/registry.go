package hub

import (
	"context"
	"sort"
	"time"

	"google.golang.org/protobuf/proto"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/tailnet"
	"github.com/Mahaveer86619/tether/server/internal/wire"
)

// The device registry: each node's state comes from its agent's connection
// and heartbeats, which the hub already holds. Tailscale only adds names
// and addresses, read in the background; no request waits on it. See
// docs/architecture/devices.md.

const (
	// A node that never says it has caught up is online after this long.
	catchUpTimeout = 2 * time.Minute
	// Heartbeats move last-seen in memory; the store gets it this often.
	seenSaveEvery = time.Minute
	tailnetEvery  = 5 * time.Minute
)

func setState(n *v1.NodeStatus, s v1.NodeState) {
	n.State, n.Online = s, s != v1.NodeState_NODE_STATE_OFFLINE
}

// catchUp keeps a newly connected node catching up until its agent says
// its history is in, or for catchUpTimeout. Agents too old to say are
// online at once. Caller holds h.mu.
func (h *Hub) catchUp(node string, conn *wire.Conn) {
	if !h.agentAtLeast(node, historySyncVersion) {
		h.setNodeState(node, v1.NodeState_NODE_STATE_ONLINE)
		return
	}
	time.AfterFunc(catchUpTimeout, func() {
		h.mu.Lock()
		defer h.mu.Unlock()
		if h.agents[node] == conn && h.nodes[node].GetState() == v1.NodeState_NODE_STATE_CATCHING_UP {
			h.setNodeState(node, v1.NodeState_NODE_STATE_ONLINE)
		}
	})
}

func (h *Hub) setNodeState(node string, s v1.NodeState) {
	if n := h.nodes[node]; n != nil && n.State != s {
		next := proto.Clone(n).(*v1.NodeStatus)
		setState(next, s)
		h.putNode(next)
	}
}

// noteHeartbeat records that node's agent is still there. Caller holds h.mu.
func (h *Hub) noteHeartbeat(node string) {
	n := h.nodes[node]
	if n == nil {
		return
	}
	now := time.Now().UnixMilli()
	if n.State == v1.NodeState_NODE_STATE_OFFLINE {
		next := proto.Clone(n).(*v1.NodeStatus)
		next.LastSeenMs = now
		setState(next, v1.NodeState_NODE_STATE_ONLINE)
		h.putNode(next)
		return
	}
	n.LastSeenMs = now
	if now-h.seenSaved[node] >= seenSaveEvery.Milliseconds() {
		if err := h.store.PutNode(n); err != nil {
			h.log.Error("store node", "node", node, "err", err)
		}
		h.seenSaved[node] = now
	}
}

func (h *Hub) tailnetLoop(ctx context.Context) {
	t := time.NewTicker(tailnetEvery)
	defer t.Stop()
	for {
		h.readTailnet(ctx)
		select {
		case <-ctx.Done():
			return
		case <-t.C:
		}
	}
}

// readTailnet reads tailscale status once, keeps it for trust checks and
// the registry, and names each node's machine. Called in the background
// and after pairing, never while a request waits.
func (h *Hub) readTailnet(ctx context.Context) {
	status := h.cfg.TailscaleStatus
	if status == nil {
		status = TailscaleStatus
	}
	ctx, cancel := context.WithTimeout(ctx, 5*time.Second)
	out, err := status(ctx)
	cancel()
	var st *tailnet.Status
	if err == nil {
		st, err = tailnet.ParseStatus(out)
	}
	h.tsMu.Lock()
	if err != nil {
		h.tsErr = "couldn't read tailscale status on the hub: " + err.Error()
	} else {
		h.tsStatus, h.tsAt, h.tsErr = st, time.Now(), ""
	}
	h.tsMu.Unlock()
	if st == nil {
		return
	}
	h.mu.Lock()
	defer h.mu.Unlock()
	byIP := tailnetByIP(st.Devices())
	for node, n := range h.nodes {
		if d := byIP[firstNonEmpty(h.agentIPs[node], n.Ip)]; d != nil && d.Name != n.TailnetName {
			next := proto.Clone(n).(*v1.NodeStatus)
			next.TailnetName = d.Name
			h.putNode(next)
		}
	}
}

func tailnetByIP(devices []*v1.TailnetDevice) map[string]*v1.TailnetDevice {
	out := map[string]*v1.TailnetDevice{}
	for _, d := range devices {
		for _, ip := range d.Ips {
			out[ip] = d
		}
	}
	return out
}

// registry is the device list id may see: every node it can view, with
// its state from heartbeats, on the machine Tailscale last placed it, and
// for the admin the tailnet's other machines too. Caller holds h.mu.
func (h *Hub) registry(id identity) *v1.Tailnet {
	h.tsMu.Lock()
	st, tsErr := h.tsStatus, h.tsErr
	h.tsMu.Unlock()
	res := &v1.Tailnet{Error: tsErr}
	var tsDevices []*v1.TailnetDevice
	if st != nil {
		tsDevices = st.Devices()
	}
	byIP := tailnetByIP(tsDevices)
	admin := h.can(id, actAdmin, objHub, "")
	shown := map[*v1.TailnetDevice]bool{}
	var extra []*v1.TailnetDevice
	for _, name := range sortedKeys(h.nodes) {
		n := h.nodes[name]
		if !h.can(id, actView, objNode, name) {
			continue
		}
		ip := firstNonEmpty(h.agentIPs[name], n.Ip)
		d := byIP[ip]
		if d == nil {
			d = &v1.TailnetDevice{Name: firstNonEmpty(n.TailnetName, name), Hostname: n.Hostname, Os: n.Os}
			if ip != "" {
				d.Ips = []string{ip}
			}
			extra = append(extra, d)
		}
		d.Node, d.State, d.Online, d.LastSeenMs = name, n.State, n.Online, n.LastSeenMs
		shown[d] = true
	}
	for c := range h.clients {
		if d := byIP[c.ip]; d != nil && c.name != "" && (admin || shown[d]) {
			d.Clients = append(d.Clients, c.name)
		}
	}
	for _, d := range tsDevices {
		if admin || shown[d] {
			if d.State == v1.NodeState_NODE_STATE_UNSPECIFIED {
				d.State = v1.NodeState_NODE_STATE_OFFLINE
				if d.Online {
					d.State = v1.NodeState_NODE_STATE_ONLINE
				}
			}
			res.Devices = append(res.Devices, d)
		}
	}
	res.Devices = append(res.Devices, extra...)
	return res
}

func sortedKeys[V any](m map[string]V) []string {
	out := make([]string, 0, len(m))
	for k := range m {
		out = append(out, k)
	}
	sort.Strings(out)
	return out
}

// ownDevice reports whether ip belongs to a machine on the tailnet owned by
// the same Tailscale user as the hub's machine (or a login the hub was told
// to trust), and that machine's name.
// It reads the last background read only: until the first one, nobody is
// let in this way.
func (h *Hub) ownDevice(ip string) (string, bool) {
	h.tsMu.Lock()
	defer h.tsMu.Unlock()
	if h.tsStatus == nil || h.tsStatus.Self == nil {
		return "", false
	}
	return h.tsStatus.OwnDevice(ip, h.cfg.TrustTailnetLogins...)
}
