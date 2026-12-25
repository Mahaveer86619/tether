//go:build windows

package updates

import (
	"log/slog"
	"os/exec"
	"syscall"
)

// Relaunch asks Task Scheduler to start the agent again once this process
// has exited. See relaunchCommand for why it looks the way it does.
func Relaunch(log *slog.Logger) {
	cmd := exec.Command("cmd", "/c", relaunchCommand())
	// DETACHED_PROCESS | CREATE_NEW_PROCESS_GROUP | CREATE_NO_WINDOW, so it outlives the agent.
	cmd.SysProcAttr = &syscall.SysProcAttr{HideWindow: true, CreationFlags: 0x00000008 | 0x00000200 | 0x08000000}
	if err := cmd.Start(); err != nil {
		log.Error("schedule the restart", "err", err)
	}
}
