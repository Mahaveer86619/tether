//go:build windows

package updates

import (
	"log/slog"
	"os/exec"
	"syscall"
)

// Relaunch asks Task Scheduler to start the agent again once this process
// has exited. See relaunchCommand for why the command looks the way it does.
func Relaunch(log *slog.Logger) {
	line := relaunchCommand()
	cmd := exec.Command("cmd")
	// CmdLine is passed to Windows as written. Going through Args instead
	// would have Go escape it, and cmd.exe does not read Go's escaping:
	// `/TN "Tether Agent"` arrived as `/TN \"Tether Agent\"` and schtasks
	// answered `Invalid argument/option - 'Agent"'`. Every relaunch failed
	// that way, silently, because nothing reads the helper's output (#96).
	cmd.SysProcAttr = &syscall.SysProcAttr{
		HideWindow:    true,
		CreationFlags: relaunchFlags,
		CmdLine:       "/c " + line,
	}
	if err := cmd.Start(); err != nil {
		log.Error("schedule the restart", "err", err)
		return
	}
	// The one line that says what happened, for when a device goes quiet
	// after an update: without it there is nothing to go on.
	log.Info("restart scheduled", "pid", cmd.Process.Pid, "command", line)
}
