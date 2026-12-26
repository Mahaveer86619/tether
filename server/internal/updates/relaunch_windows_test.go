//go:build windows

package updates

import (
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"testing"
	"time"
)

// The restart command contains a quoted task name. Go's own argument
// escaping is not what cmd.exe reads, so passing it through Args turned
// `/TN "Tether Agent"` into something schtasks refused — and nothing read
// the error, so every relaunch failed in silence (#96). Relaunch sets
// CmdLine instead; this checks that a quoted argument actually survives.
func TestAQuotedArgumentReachesTheCommandIntact(t *testing.T) {
	dir := t.TempDir()
	marker := filepath.Join(dir, "a file with spaces.txt")

	cmd := exec.Command("cmd")
	cmd.SysProcAttr = &syscall.SysProcAttr{
		HideWindow:    true,
		CreationFlags: relaunchFlags,
		CmdLine:       `/c echo ok > "` + marker + `"`,
	}
	if err := cmd.Start(); err != nil {
		t.Fatalf("start: %v", err)
	}
	if err := cmd.Wait(); err != nil {
		t.Fatalf("the quoted command failed: %v", err)
	}
	b, err := os.ReadFile(marker)
	if err != nil {
		t.Fatalf("the quoted path never reached cmd: %v", err)
	}
	if !strings.Contains(string(b), "ok") {
		t.Errorf("wrote %q", b)
	}
}

// Going through Args is what was broken; keep the proof next to the fix so
// nobody switches back.
func TestGoEscapingBreaksTheSameCommand(t *testing.T) {
	dir := t.TempDir()
	marker := filepath.Join(dir, "a file with spaces.txt")

	err := exec.Command("cmd", "/c", `echo ok > "`+marker+`"`).Run()
	_, statErr := os.Stat(marker)
	if err == nil && statErr == nil {
		t.Skip("this Windows build accepts Go's escaping through cmd; the CmdLine path is still the safe one")
	}
}

// A helper spawned this way must outlive the agent, which exits straight
// after asking for the restart.
func TestTheRestartHelperOutlivesTheProcessThatStartedIt(t *testing.T) {
	dir := t.TempDir()
	marker := filepath.Join(dir, "done.txt")

	cmd := exec.Command("cmd")
	cmd.SysProcAttr = &syscall.SysProcAttr{
		HideWindow:    true,
		CreationFlags: relaunchFlags,
		CmdLine:       `/c ping -n 3 127.0.0.1 >nul & echo done > "` + marker + `"`,
	}
	if err := cmd.Start(); err != nil {
		t.Fatalf("start: %v", err)
	}
	// Let go of it exactly as the agent does, without waiting.
	if err := cmd.Process.Release(); err != nil {
		t.Fatalf("release: %v", err)
	}
	deadline := time.Now().Add(15 * time.Second)
	for time.Now().Before(deadline) {
		if _, err := os.Stat(marker); err == nil {
			return
		}
		time.Sleep(250 * time.Millisecond)
	}
	t.Fatal("the helper never finished: a restart asked for on the way out would be lost")
}
