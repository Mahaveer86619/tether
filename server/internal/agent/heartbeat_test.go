package agent

import (
	"sync"
	"testing"
	"time"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

type beatConn struct {
	mu   sync.Mutex
	sent int
	done chan struct{}
}

func (c *beatConn) Send(f *v1.Frame) bool {
	c.mu.Lock()
	defer c.mu.Unlock()
	if f.GetHeartbeat() != nil {
		c.sent++
	}
	return true
}

func (c *beatConn) Done() <-chan struct{} { return c.done }

func (c *beatConn) count() int {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.sent
}

func TestHeartbeatsStopWithTheConnection(t *testing.T) {
	c := &beatConn{done: make(chan struct{})}
	stopped := make(chan struct{})
	go func() {
		heartbeat(c, 5*time.Millisecond)
		close(stopped)
	}()
	deadline := time.Now().Add(2 * time.Second)
	for c.count() < 2 && time.Now().Before(deadline) {
		time.Sleep(time.Millisecond)
	}
	if c.count() < 2 {
		t.Fatalf("%d heartbeats", c.count())
	}
	close(c.done)
	select {
	case <-stopped:
	case <-time.After(2 * time.Second):
		t.Fatal("heartbeats went on after the connection closed")
	}
}
