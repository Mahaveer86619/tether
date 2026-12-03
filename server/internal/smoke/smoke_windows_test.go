//go:build windows

package smoke

import (
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"testing"
)

func TestWindowsCommandRunsInScratchAndCleansUp(t *testing.T) {
	base := t.TempDir()
	scratch := "tether-smoke-test"
	shell := os.Getenv("ComSpec")
	if shell == "" {
		shell = `C:\Windows\System32\cmd.exe`
	}
	cmd := exec.Command(shell)
	cmd.Dir = base
	cmd.SysProcAttr = &syscall.SysProcAttr{CmdLine: `/d /s /c "` + Command("windows", scratch, "nonce") + `"`}
	out, err := cmd.CombinedOutput()
	if err != nil {
		t.Fatalf("command failed: %v\n%s", err, out)
	}
	s := string(out)
	for _, want := range []string{"SMOKE_MARKER nonce", "readback: ok", OK + " nonce", "compute_timing"} {
		if !strings.Contains(s, want) {
			t.Fatalf("output missing %q:\n%s", want, s)
		}
	}
	if _, err := os.Stat(filepath.Join(base, scratch)); !os.IsNotExist(err) {
		t.Fatalf("scratch folder not cleaned up")
	}
}
