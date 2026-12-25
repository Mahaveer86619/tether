# Jobs

A job is a process an agent starts and supervises for the hub: a dev server, a script, a training run. It is not a Claude Code session and uses no Claude login; it runs under the device's own user, like anything else the agent starts. The plan it comes from is [shared-workspace.md](../plans/shared-workspace.md#jobs).

```
App / lead's MCP ──POST /api/v1/jobs──► Hub ──AgentCommand.job (start, secret_env)──► Agent ──► process group / Job Object
App ◄──job frames, GET …/logs──────────  Hub ◄──JobReport, JobLog──────────────────── Agent ◄── output.log (tailed)
```

## On the agent (`server/internal/jobs`)

| Part | How |
|---|---|
| Start | The command runs in the platform's shell (`/bin/sh -c`, `cmd /d /s /c`) in the job's folder, with the agent's environment, the job's plain `env`, then the secrets the hub sent. Linux and macOS: its own process group (`Setpgid`). Windows: started suspended, put in a new Job Object, then resumed, so no child escapes. |
| Output | stdout and stderr go straight to `<agent data>/jobs/<id>/output.log` (the process holds the file, not a pipe, so it survives the agent). The agent tails the file every 500 ms and sends new lines to the hub. Above the cap (8 MB) the last half is kept in `output.log.1` and the log is emptied; the process keeps appending at the new end. Lines written between that copy and the truncation are lost. |
| Stop | The checkpoint command first, if the job has one (2 minutes at most). A paused job is resumed. Then `SIGTERM` to the group, and `SIGKILL` after the grace period (10 s). On Windows the polite step is `taskkill /T` without `/F`, which only reaches programs with a window; console programs are ended at once with `TerminateJobObject`. |
| Pause, resume | `SIGSTOP` / `SIGCONT` to the group. Windows: every thread of every process in the Job Object is suspended or resumed. Memory and a GPU's memory stay held; peers of a paused server may time out. |
| End | When the job's own process ends, whatever is left of its group is ended too. Exit 0 is `exited`; another code is `failed`; a stop is `stopped`. |
| Restart policy | `never`, `on-failure` or `always`, at most `restart_limit` times (5 by default), waiting 1 s, 2 s, 4 s and so on, up to 30 s. A manual restart resets the count. |
| Records | `<agent data>/jobs/<id>/job.json`: the job without its secrets, its pid, and the process's creation time. Records of jobs that ended more than 7 days ago are deleted at start. |
| Agent restart | Jobs are not ended when the agent stops or updates itself. At start, the agent reads its records: a process that is still there (same pid and, on Windows, the same creation time) is followed again, in a new Job Object on Windows, and its exit code is then unknown. One that is gone is `lost`: the device restarted or slept. |

States: `starting` (a server until its port takes connections on localhost), `running`, `paused`, `queued` (waiting for free time), `exited`, `failed`, `stopped`, `lost`.

## On the hub (`server/internal/hub/jobs.go`)

- The `jobs` table holds every job (plain columns plus the `Job` blob) and the hub keeps the newest 2000 lines of each job's output in memory. On each connection the agent sends all its jobs (`JobReport.full`) and the last 200 lines of each (`JobLog.replace`), so either side can restart. A live job the agent no longer has becomes `lost`.
- An agent that has sent a `JobReport` runs jobs; older agents get a clear error instead of a command they would ignore.
- **Secrets.** A job's `env_from` names keys in a project's sealed setup files ([remote-projects.md](../plans/remote-projects.md)). The hub opens them only when it sends a start, and only for a device the owner allowed for that project, or the device the project's folder is on. Values travel in `JobCommand.secret_env`, which the agent keeps in memory for restarts; neither side stores them, and they never appear on a command line. An empty `repo` means the project of the job's own folder.
- **Servers.** A job with a port gets `address`: `http://<machine>:<port>`, with the machine's MagicDNS name from the hub's last background `tailscale status` read, or the address its agent connects from. Nothing is opened beyond the tailnet; the process itself decides which interfaces it listens on.
- **GPUs.** A job with `needs_gpu` and no node goes to an online machine with the `gpu` capability, the one running fewest jobs. `start_session` takes `needs_gpu` the same way.
- **Waiting.** `wait_for_job` and `wait_for_jobs` hold an MCP call until a job leaves `queued`, `starting`, `running` or `paused` (or until the timeout, 300 seconds by default and 900 at most). A job change wakes every waiter, so the call returns as the job ends rather than at the next poll. A timeout is a normal result with the job's current state: the work keeps running, so check again with `job_status` in about 30 seconds. The agent's MCP call has no way to cancel a wait, so a client that times out first loses the answer, not the job.
- **Status.** `job_status` carries `ended_ms`, the exit code, and the last 20 lines of output for one job, plus a hint while it still runs.
- **Windows command limit.** `cmd /d /s /c "<command>"`, so total command length must stay under cmd's 8191-character limit. Handle quoting once: keep the command short, quote paths with spaces (`"C:\my scripts\build.cmd"`), and **prefer a script file** — `command` can be just a quoted path to a `.cmd`/`.bat` on the device; the `/s` + `/c` construction preserves the quoting. No wrapper needed.
- **Smoke.** `tetherctl smoke <node>` and the MCP `smoke` tool start a short harmless scratch job in a fresh folder on a device (hardware report; NVIDIA GPU check if `nvidia-smi` is present; a tiny compute timing; write/read-back), wait, print state and logs, remove the scratch folder, and remove the job. Never starts a Claude session. Precise timing output is currently Unix-only; on Windows it reports that a compute loop ran, and GPU timing on a real GPU machine is verified manually.
- Every start and action is in the audit log.
- **Waiting for free time.** A job with `queueWhenBusy`, `schedule: "next_free"` or a booked slot id is created as `queued` when the device is busy or outside the user's allowed hours; a plain job is refused instead. Every 15 seconds the scheduler dispatches waiting jobs in creation order when the window or their slot opens, and pauses running non-owner jobs when it closes. A job tied to a slot waits for that slot even if the grant window is open; a cancelled slot leaves it queued. The owner of a device is never paused.
- **Who may use a device.** A grant gives a user `full` or `jobs` access, with optional hours, weekdays and a time zone (equal start and end hours mean 24/7; a start after the end spans midnight). A booked `DeviceSlot` gives its user the node for that block; overlapping bookings are refused. The device owner always keeps priority and can cancel any booking.

## Direct commands and files

A job is the wrong shape for most of what an agent wants from a machine. Reading a file, grepping a log, curling a local port, checking `git status` — each finishes in seconds, and as a job it costs `start_job`, `wait_for_job` and usually `job_logs` as well, then leaves a record behind for ever. The direct tools are the answer: one call, blocking, nothing kept.

They share one shape. The hub sends a command carrying a fresh id, parks the caller on a channel in `h.nodeWait[id]`, and the agent answers one frame echoing that id (`server/internal/hub/nodeask.go`). An agent older than **1.1.0** would ignore the command, so the hub checks `NodeStatus.agent_version` first and refuses with a message naming the version rather than letting the call sit until it times out. A version it cannot parse (a development build) is let through.

| Tool | What the agent does |
|---|---|
| `run` | `jobs.Run` (`server/internal/jobs/exec.go`) runs each step in the platform's shell in the job's folder, capturing stdout and stderr into separate capped buffers. Each step is its own process group, so a timeout kills the children too. |
| `read_file`, `write_file`, `edit_file` | `server/internal/nodefs` — plain filesystem work, no shell, so nothing has to be quoted. |
| `wait_for` | Nothing new: the hub runs the caller's check as an exec every `interval_seconds` until it passes. The polling is the hub's, never the model's. |
| `job_logs` with `head`, `offset`, `limit`, `match` or `since_offset` | `Supervisor.Page` (`logpage.go`) scans the job's whole log file once, applies the regular expression there, and sends back only the page. The hub holds 2000 lines; the device holds the log. |

What the design insists on:

- **Nothing is cut silently.** Output over `max_bytes` per stream sets `truncated`; a page cut short says so; a read that stopped short says which `offset` to read on from. A model that cannot tell a short result from a complete one will reason from half the facts.
- **A failure in the middle is never hidden.** With `steps`, each command runs separately and reports its own exit code and output, and the rest are skipped once one fails (`continue_on_error` keeps them going). For one command, `pipefail` is on by default — POSIX `sh` has no `pipefail`, so bash is used where the device has it.
- **A timeout is a kill, and is said to be.** The step's process group is killed, `timed_out` is set, and the whole run reports the reason. A command that quietly kept running would be worse than one that failed.
- **Nothing survives the call.** The group is killed when the step ends too, as a job's is, so `run` cannot leave a stray process behind — and so `run "something &"` does not work. That is `start_job`'s job, and the tool's description says so.
- **A skipped step has no exit code.** It never ran, so the result says `skipped: it did not run` rather than `exit_code: 0`, which would read as success.
- **A secret is used, not seen.** `secrets_from` and `env` resolve through the same vault path as a job's `env_from`; the values go into the command's environment and are replaced by `[redacted:KEY]` in every stream, every step and every job log line before a model sees them (`redactExec`, `redactLines`). The file tools refuse `.env` and friends outright — a tool that can read the vault's files makes the redaction pointless.

## Clearing up

`delete_job` forgets a finished job and its log. Beyond that the hub reaps every 15 seconds (`reapJobs`): a job that ran for under a minute, exited 0, and ended more than 15 minutes ago is forgotten, and only the newest 200 finished jobs are kept however long they took. Anything that failed, was stopped or did real work stays until someone drops it.

REST, MCP tools and frames are listed in [protocol.md](protocol.md#jobs).

## Device hardware

The agent reports `gpus` (name, memory), `memory_bytes` and `cpus` in its `NodeStatus`. GPUs come from `nvidia-smi`, and on Windows from `Win32_VideoController` when there is no `nvidia-smi` (its memory field stops at 4 GB, so a card over that shows no memory). A discrete NVIDIA, AMD or Intel Arc card adds the `gpu` capability. The lead's prompt lists each machine as, for example, `desk (windows) with git, python, gpu (RTX 4090, 24 GB), 64 GB RAM, 16 CPUs`.

## Not yet

- Moving a job to another device (checkpoint, sync, start there).
- Showing a job in a chat's Tasks strip.
- Learned free frames, usage budgets and resource limits for shared devices ([token-pool.md](../plans/token-pool.md#4-shared-devices-the-pool)). Today the owner sets hours and bookings by hand, and a booking does not cap a job's GPU memory or disk use.
