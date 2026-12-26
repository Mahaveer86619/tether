package updates

import (
	"strings"
	"testing"
)

func TestTheRestartWaitsWithSomethingThatRunsWithoutAConsole(t *testing.T) {
	cmd := relaunchCommand()
	// `timeout` reads the console; the relaunch has none, so it died at once
	// and the restart fired while the old agent still held the task (#96).
	if strings.Contains(cmd, "timeout") {
		t.Fatalf("the restart waits with timeout, which needs a console: %q", cmd)
	}
	if !strings.Contains(cmd, "ping -n") {
		t.Fatalf("the restart has no working wait: %q", cmd)
	}
}

func TestTheRestartIsAskedForMoreThanOnce(t *testing.T) {
	cmd := relaunchCommand()
	runs := strings.Count(cmd, "schtasks /Run")
	if runs < 2 {
		t.Fatalf("the restart is asked for %d time(s); one can be dropped while the agent is still exiting: %q", runs, cmd)
	}
	if waits := strings.Count(cmd, "ping -n"); waits != runs {
		t.Errorf("%d waits for %d runs: every run needs the agent to have gone first", waits, runs)
	}
	if !strings.HasPrefix(cmd, "ping") {
		t.Errorf("the first thing the restart does must be to wait: %q", cmd)
	}
}

// The helper must never be visible. It was: DETACHED_PROCESS makes Windows
// ignore CREATE_NO_WINDOW, so `ping` writing output opened a console window,
// and closing that window killed the restart before it ran (#96).
func TestTheRestartHelperCannotShowAWindow(t *testing.T) {
	const detachedProcess = 0x00000008
	if relaunchFlags&detachedProcess != 0 {
		t.Fatalf("DETACHED_PROCESS is set (flags 0x%X): it makes Windows ignore CREATE_NO_WINDOW", relaunchFlags)
	}
	const createNoWindow = 0x08000000
	if relaunchFlags&createNoWindow == 0 {
		t.Errorf("CREATE_NO_WINDOW is not set (flags 0x%X): the helper would be seen", relaunchFlags)
	}
}

func TestTheRestartNamesTheTaskTheInstallerRegisters(t *testing.T) {
	if !strings.Contains(relaunchCommand(), `/TN "Tether Agent"`) {
		t.Fatalf("the restart does not name the installed task: %q", relaunchCommand())
	}
}
