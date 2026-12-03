package hub

import (
	"context"
	"errors"
	"strings"
	"testing"
	"time"

	"google.golang.org/protobuf/encoding/protojson"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/wire"
)

func nodeState(h *Hub, node string) (v1.NodeState, int64) {
	h.mu.Lock()
	defer h.mu.Unlock()
	n := h.nodes[node]
	if n == nil {
		return v1.NodeState_NODE_STATE_UNSPECIFIED, 0
	}
	return n.State, n.LastSeenMs
}

func noTailscale(t *testing.T, h *Hub) {
	h.cfg.TailscaleStatus = func(context.Context) ([]byte, error) {
		t.Error("the registry read tailscale status on demand")
		return nil, errors.New("not here")
	}
}

func TestADeviceStateComesFromItsAgentNotTailscale(t *testing.T) {
	h, srv := newTestHubWith(t)
	noTailscale(t, h)

	agent, ctx := dialAgent(t, h, srv.URL)
	if s, _ := nodeState(h, "laptop"); s != v1.NodeState_NODE_STATE_CATCHING_UP {
		t.Fatalf("a node that just connected is catching up, got %v", s)
	}
	_ = agent.WriteNow(ctx, &v1.Frame{Body: &v1.Frame_HistorySynced{HistorySynced: &v1.HistorySynced{AtMs: 1}}})
	waitUntil(t, "online once caught up", func() bool {
		s, _ := nodeState(h, "laptop")
		return s == v1.NodeState_NODE_STATE_ONLINE
	})

	_, before := nodeState(h, "laptop")
	time.Sleep(5 * time.Millisecond)
	_ = agent.WriteNow(ctx, &v1.Frame{Body: &v1.Frame_Heartbeat{Heartbeat: &v1.Heartbeat{}}})
	waitUntil(t, "a heartbeat to move last-seen", func() bool {
		_, seen := nodeState(h, "laptop")
		return seen > before
	})

	_, body := call(t, srv, "GET", "/api/v1/tailnet", "secret", "")
	tn := &v1.Tailnet{}
	if err := protojson.Unmarshal([]byte(body), tn); err != nil || len(tn.Devices) != 1 {
		t.Fatalf("registry: %s", body)
	}
	if d := tn.Devices[0]; d.Node != "laptop" || d.State != v1.NodeState_NODE_STATE_ONLINE || !d.Online {
		t.Fatalf("device %v", d)
	}

	agent.Close(nil)
	waitUntil(t, "offline once the agent is gone", func() bool {
		s, _ := nodeState(h, "laptop")
		return s == v1.NodeState_NODE_STATE_OFFLINE
	})
	dialAgent(t, h, srv.URL)
	waitUntil(t, "back on reconnect", func() bool {
		s, _ := nodeState(h, "laptop")
		return s != v1.NodeState_NODE_STATE_OFFLINE
	})
}

func TestAHubRestartShowsNodesOfflineWithTheirLastSeen(t *testing.T) {
	h, srv := newTestHubWith(t)
	noTailscale(t, h)
	agent, _ := dialAgent(t, h, srv.URL)
	agent.Close(nil)
	waitUntil(t, "offline", func() bool {
		s, _ := nodeState(h, "laptop")
		return s == v1.NodeState_NODE_STATE_OFFLINE
	})
	_, seen := nodeState(h, "laptop")

	again, err := New(h.cfg, h.store)
	if err != nil {
		t.Fatal(err)
	}
	s, seenAgain := nodeState(again, "laptop")
	if s != v1.NodeState_NODE_STATE_OFFLINE || again.nodes["laptop"].Online || seenAgain != seen || seen == 0 {
		t.Fatalf("after restart: %v online %v last seen %d, want %d", s, again.nodes["laptop"].Online, seenAgain, seen)
	}
}

func TestEveryClientSeesTheSameRegistryChange(t *testing.T) {
	h, srv := newTestHubWith(t)
	noTailscale(t, h)
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	var apps []*wire.Conn
	for _, name := range []string{"Pixel", "Desk"} {
		c, err := wire.Dial(ctx, "ws"+strings.TrimPrefix(srv.URL, "http")+"/ws", "")
		if err != nil {
			t.Fatal(err)
		}
		defer c.Close(nil)
		_ = c.WriteNow(ctx, &v1.Frame{Body: &v1.Frame_ClientHello{ClientHello: &v1.ClientHello{Token: "secret", ClientName: name}}})
		if _, err := c.Read(ctx); err != nil {
			t.Fatal(err)
		}
		apps = append(apps, c)
	}
	agent, _ := dialAgent(t, h, srv.URL)
	agent.Close(nil)
	for _, c := range apps {
		for {
			f, err := c.Read(ctx)
			if err != nil {
				t.Fatal(err)
			}
			if n := f.GetNodeStatus(); n != nil && n.Node == "laptop" && n.State == v1.NodeState_NODE_STATE_OFFLINE && !n.Online {
				break
			}
		}
	}
}
