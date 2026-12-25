package hub

import (
	"strings"
	"testing"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

func TestEveryToolTellsAModelWhatItDoesAndHowToCallIt(t *testing.T) {
	verbs := map[string]bool{
		"List": true, "Read": true, "Start": true, "Create": true, "Explain": true,
		"Save": true, "Choose": true, "Show": true, "Change": true, "Delegate": true,
		"Wait": true, "Collect": true, "Stop": true, "Record": true, "Send": true, "Attach": true,
		"Correct": true, "Pause": true, "Resume": true, "Run": true, "Write": true, "Forget": true,
	}
	seen := map[string]bool{}
	for _, tool := range mcpTools {
		if seen[tool.Name] {
			t.Errorf("%s is defined twice", tool.Name)
		}
		seen[tool.Name] = true
		if tool.Name == "" || tool.Description == "" || tool.Example == "" || len(tool.InputSchema) == 0 {
			t.Errorf("%s needs a name, description, example and input schema", tool.Name)
			continue
		}
		if verb := strings.Fields(tool.Description)[0]; !verbs[verb] {
			t.Errorf("%s should describe itself with a verb first, not %q", tool.Name, verb)
		}
	}
}

func TestTheCapabilityGuideIsBuiltFromLiveState(t *testing.T) {
	h, _ := newTestHubWith(t)
	h.mu.Lock()
	h.nodes["desk"] = &v1.NodeStatus{Node: "desk", Os: "linux", Online: true, Capabilities: []string{"gpu"},
		Gpus: []*v1.Gpu{{Name: "NVIDIA GeForce RTX 4090", MemoryBytes: 24 << 30}}, Cpus: 16}
	h.mu.Unlock()

	out, err := h.mcpGuide(rootID, map[string]any{"topic": "overview"})
	if err != nil {
		t.Fatal(err)
	}
	for _, want := range []string{
		"Tether test", "0.15.0", "desk", "RTX 4090", "claude-main",
		"wait_for_job", "8191", "single point of failure", `{"topic":"overview"}`,
		"Save text to the central artifact store, e.g. a report or notes to keep or hand to another session.",
	} {
		if !strings.Contains(out, want) {
			t.Errorf("the guide is missing %q", want)
		}
	}
	if strings.Contains(out, "192.168.") || strings.Contains(out, "100.") {
		t.Error("the guide should not carry addresses")
	}

	served, _ := h.mcpGuide(rootID, nil)
	if served != out {
		t.Fatal("the default topic should be the generated overview")
	}
}

func TestLLMsTxtServesTheGuideToTheTailnet(t *testing.T) {
	_, srv := newTestHubWith(t)
	code, body := call(t, srv, "GET", "/llms.txt", "secret", "")
	if code != 200 || !strings.HasPrefix(body, "# Tether test:") {
		t.Fatalf("llms.txt: %d %.100s", code, body)
	}
	if !strings.Contains(body, "wait_for_job") {
		t.Fatal("llms.txt should list the wait tools")
	}
	if code, _ := call(t, srv, "GET", "/llms.txt", "", ""); code != 401 {
		t.Fatalf("llms.txt without a token: %d, want 401", code)
	}
}

func TestMCPInitializeGivesTheCapabilityGuide(t *testing.T) {
	_, srv := newTestHubWith(t)
	_, m := rpc(t, srv, "secret", `{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18"}}`)
	instructions, _ := m["result"].(map[string]any)["instructions"].(string)
	if !strings.Contains(instructions, "wait_for_job") || !strings.Contains(instructions, "Compatibility:") {
		t.Fatalf("initialize instructions should be the capability guide: %.200s", instructions)
	}
}
