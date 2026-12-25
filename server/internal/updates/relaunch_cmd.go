package updates

import (
	"strconv"
	"strings"
)

// How the agent gets itself started again on Windows after an update.
//
// This process is detached and has no console, which rules out `timeout`:
// it reads the console, fails at once with "Input redirection is not
// supported", and since the separator is `&` everything after it would run
// immediately. `ping` needs no console, so it is the wait.
//
// The run is asked for more than once because Relaunch is called before the
// agent exits: a run asked for while the task is still running is dropped
// (the task is registered MultipleInstances=IgnoreNew). That same setting is
// what makes retrying safe — Task Scheduler will never start a second agent
// alongside the first, so an extra /Run after a successful one does nothing.
const (
	relaunchTries = 3
	// `ping -n N` waits N-1 seconds: the first reply is immediate.
	relaunchWaitPings = 4
	relaunchTaskName  = "Tether Agent"
)

func relaunchCommand() string {
	step := "ping -n " + strconv.Itoa(relaunchWaitPings) + ` 127.0.0.1 >nul & schtasks /Run /TN "` + relaunchTaskName + `"`
	parts := make([]string, relaunchTries)
	for i := range parts {
		parts[i] = step
	}
	return strings.Join(parts, " & ")
}
