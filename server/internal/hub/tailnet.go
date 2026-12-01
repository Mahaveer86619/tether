package hub

import (
	"context"

	"google.golang.org/protobuf/proto"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/tailnet"
)

const prefsKey = "preferences"

// TailscaleStatus runs `tailscale status --json` on the hub's machine. Only
// the background read in registry.go calls it.
func TailscaleStatus(ctx context.Context) ([]byte, error) {
	return tailnet.StatusCLI(ctx)
}

// setPreferences stores the shared app settings and sends them to every
// client. Caller holds h.mu.
func (h *Hub) setPreferences(p *v1.Preferences) *opError {
	b, err := proto.Marshal(p)
	if err == nil {
		err = h.store.Put(prefsKey, b)
	}
	if err != nil {
		return &opError{"internal", err.Error(), 500}
	}
	h.prefs = p
	h.broadcast(&v1.Frame{Body: &v1.Frame_Preferences{Preferences: proto.Clone(p).(*v1.Preferences)}})
	return nil
}
