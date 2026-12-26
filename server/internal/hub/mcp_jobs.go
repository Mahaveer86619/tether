package hub

import (
	"fmt"
	"slices"
	"strings"
	"time"

	"github.com/google/uuid"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

var jobTools = []mcpTool{
	{
		Name: "start_job",
		Description: "Start a job: a server, script or training run that a machine's agent runs and supervises, outside any session. " +
			"It keeps running when this session ends. Returns the job id at once; follow it with wait_for_job, job_status and job_logs. " +
			"Only for work that must outlive this call. For anything that finishes on its own — reading a file, grepping, curling a port, a quick build — use run, which blocks and hands back the output in one call and leaves no job behind.",
		InputSchema: schema([]string{"command", "cwd"}, map[string]string{
			"command":      "string: the command, run by the machine's shell",
			"cwd":          "string: the folder on that machine",
			"node":         "string: the machine, as list_nodes names it; omit with needs_gpu to pick one with a GPU",
			"name":         "string: a short name to show",
			"port":         "integer: the port a server listens on; the user gets a link to it on the tailnet",
			"restart":      "string: never (default), on-failure or always",
			"needs_gpu":    "boolean: run it on a machine with a GPU",
			"secrets_from": "string: a sealed setup file of the project in cwd (e.g. .env) whose keys go into the job's environment",
			"checkpoint":   "string: a command run before a stop so the job can save its state",
		}),
		Example: `{"node":"desk","cwd":"/work/trainer","command":"python train.py","needs_gpu":true}`,
		call:    (*Hub).mcpStartJob,
	},
	{
		Name:        "job_status",
		Description: "Show a job's state (queued, starting, running, paused, exited, failed, stopped, lost), exit code, end time, error, address and last log lines. Without id, shows every job.",
		InputSchema: schema(nil, map[string]string{"id": "string: one job", "node": "string: only this machine's jobs"}),
		Example:     `{"id":"a1b2c3"}`,
		call:        (*Hub).mcpJobStatus,
	},
	{
		Name: "job_logs",
		Description: "Read a job's output. By default the last lines; pass head for the first ones instead, offset and limit to page from the start, match to keep only the lines of a regular expression, or since_offset to continue where a previous call ended. " +
			"head, offset, limit, match and since_offset read the whole log file on the device, so the first section of a long run is not lost and a large build log is filtered there rather than shipped here. " +
			"Every answer says the file's line count and next_offset, and sets truncated when the page was cut.",
		InputSchema: schema([]string{"id"}, map[string]string{
			"id":           "string: the job",
			"tail":         "integer: how many lines from the end (default 200, at most 2000)",
			"head":         "integer: how many lines from the start instead",
			"offset":       "integer: skip this many lines from the start, then take limit",
			"limit":        "integer: how many lines with offset or match (default 200, at most 2000)",
			"match":        "string: a regular expression; only lines matching it",
			"since_offset": "integer: the byte offset a previous call returned as next_offset",
		}),
		Example: `{"id":"a1b2c3","match":"ERROR|FAILED","limit":50}`,
		call:    (*Hub).mcpJobLogs,
	},
	{
		Name: "wait_for_job",
		Description: "Wait for a job to finish: blocks until it leaves queued/starting/running/paused or the timeout, then returns its state, end time, exit code and last log lines. " +
			"Use this instead of polling job_status.",
		InputSchema: schema([]string{"id"}, map[string]string{
			"id":              "string: the job id from start_job",
			"timeout_seconds": "integer: give up after this long (default 300, at most 900)",
			"tail":            "integer: log lines to include (default 20, at most 2000)",
		}),
		Example: `{"id":"a1b2c3","timeout_seconds":600}`,
		call:    (*Hub).mcpWaitJob,
	},
	{
		Name:        "wait_for_jobs",
		Description: "Wait for several jobs at once: mode any returns when the first finishes, mode all (default) when every one has. Returns each job's state and last log lines.",
		InputSchema: map[string]any{
			"type": "object",
			"properties": map[string]any{
				"ids":             map[string]any{"type": "array", "items": map[string]any{"type": "string"}, "description": "the job ids from start_job"},
				"mode":            map[string]any{"type": "string", "description": "any (return when one finishes) or all (default)"},
				"timeout_seconds": map[string]any{"type": "integer", "description": "give up after this long (default 300, at most 900)"},
				"tail":            map[string]any{"type": "integer", "description": "log lines to include per job (default 20, at most 2000)"},
			},
			"required": []string{"ids"},
		},
		Example: `{"ids":["a1b2c3","d4e5f6"],"mode":"any"}`,
		call:    (*Hub).mcpWaitJobs,
	},
	{
		Name:        "stop_job",
		Description: "Stop a job: its checkpoint command first if it has one, then a polite signal, then a kill after a grace period. The job's child processes end with it.",
		InputSchema: schema([]string{"id"}, map[string]string{"id": "string: the job"}),
		Example:     `{"id":"a1b2c3"}`,
		call:        jobActionTool("stop"),
	},
	{
		Name:        "pause_job",
		Description: "Pause a job: every process of it is suspended. Its memory, and a GPU's, stays held, and network peers may time out. Resume with resume_job.",
		InputSchema: schema([]string{"id"}, map[string]string{"id": "string: the job"}),
		Example:     `{"id":"a1b2c3"}`,
		call:        jobActionTool("pause"),
	},
	{
		Name:        "resume_job",
		Description: "Resume a paused job.",
		InputSchema: schema([]string{"id"}, map[string]string{"id": "string: the job"}),
		Example:     `{"id":"a1b2c3"}`,
		call:        jobActionTool("resume"),
	},
	{
		Name:        "smoke",
		Description: "Start a short harmless smoke check on a device: a scratch job that prints a hardware report, checks for an NVIDIA GPU if present, does a tiny compute timing, verifies a write/read-back, waits, returns state and logs, removes the scratch folder and the job. Never starts a Claude session.",
		InputSchema: schema([]string{"node"}, map[string]string{
			"node":            "string: the machine to check",
			"cwd":             "string: a folder on that machine to create the scratch folder in (default '.')",
			"timeout_seconds": "integer: give up after this long (default 60, at most 900)",
		}),
		Example: `{"node":"desk"}`,
		call:    (*Hub).mcpSmoke,
	},
}

func (h *Hub) mcpStartJob(caller identity, args map[string]any) (string, error) {
	h.mu.Lock()
	defer h.mu.Unlock()
	spec := &v1.JobSpec{Command: str(args, "command"), Cwd: str(args, "cwd"), Node: str(args, "node"), Name: str(args, "name"),
		Port: int32(num(args, "port", 0)), Restart: str(args, "restart"), NeedsGpu: args["needs_gpu"] == true, Checkpoint: str(args, "checkpoint")}
	if f := str(args, "secrets_from"); f != "" {
		spec.EnvFrom = []*v1.EnvRef{{File: f}}
	}
	j, err := h.startJob(caller, spec, mcpSource)
	if err != nil {
		return "", opErr(err)
	}
	return jsonText(map[string]any{"id": j.Id, "node": j.Spec.Node, "name": j.Spec.Name,
		"note": "Follow it with wait_for_job, job_status and job_logs, passing id."})
}

func (h *Hub) mcpJobStatus(caller identity, args map[string]any) (string, error) {
	h.mu.Lock()
	defer h.mu.Unlock()
	id := str(args, "id")
	if id != "" && !h.can(caller, actView, objJob, id) {
		return "", fmt.Errorf("unknown job %s", id)
	}
	var out []map[string]any
	for _, j := range h.jobList(caller, str(args, "node")).Jobs {
		if id != "" && j.Id != id {
			continue
		}
		m := map[string]any{"id": j.Id, "name": j.Spec.Name, "node": j.Spec.Node, "cwd": j.Spec.Cwd, "command": j.Spec.Command,
			"state": jobStateName(j.State), "restarts": j.Restarts}
		if j.StartedMs > 0 {
			m["started"] = time.UnixMilli(j.StartedMs).Format(time.RFC3339)
		}
		if j.EndedMs > 0 {
			m["ended"], m["ended_ms"], m["exit_code"] = time.UnixMilli(j.EndedMs).Format(time.RFC3339), j.EndedMs, j.ExitCode
		}
		if j.Error != "" {
			m["error"] = j.Error
		}
		if j.Address != "" {
			m["address"] = j.Address
		}
		if !jobFinished(j.State) {
			m["hint"] = "still " + jobStateName(j.State) + "; call wait_for_job, or check again in 30 seconds"
		}
		if id != "" {
			if lines := h.jobLogs[j.Id]; len(lines) > 0 {
				m["log_tail"] = slices.Clone(lines[max(0, len(lines)-20):])
			}
		}
		out = append(out, m)
	}
	if len(out) == 0 {
		if id != "" {
			return "", fmt.Errorf("unknown job %s", id)
		}
		return "No jobs.", nil
	}
	return jsonText(out)
}

func (h *Hub) mcpJobLogs(caller identity, args map[string]any) (string, error) {
	id := str(args, "id")
	h.mu.Lock()
	if !h.can(caller, actView, objJob, id) {
		h.mu.Unlock()
		return "", fmt.Errorf("unknown job %s", id)
	}
	j := h.jobs[id]
	if j == nil {
		h.mu.Unlock()
		return "", fmt.Errorf("unknown job %s", id)
	}
	node, secret := j.Spec.GetNode(), h.jobSecretVals[id]
	h.mu.Unlock()

	if paged(args) {
		return h.jobLogPage(node, id, args, secret)
	}
	h.mu.Lock()
	defer h.mu.Unlock()
	t, err := h.jobTail(id, min(num(args, "tail", defaultJobTail), jobLogLines))
	if err != nil {
		return "", opErr(err)
	}
	if len(t.Lines) == 0 {
		return "No output yet.", nil
	}
	return strings.Join(t.Lines, "\n"), nil
}

// paged says whether job_logs was asked for anything the hub's tail of the
// log cannot answer, and so must go to the device.
func paged(args map[string]any) bool {
	for _, k := range []string{"head", "offset", "limit", "match", "since_offset"} {
		if _, ok := args[k]; ok {
			return true
		}
	}
	return false
}

// jobLogPage asks the device for part of the job's whole log file.
func (h *Hub) jobLogPage(node, id string, args map[string]any, secret map[string]string) (string, error) {
	q := &v1.AgentCommand_JobLogQuery{
		Id: uuid.NewString(), Job: id,
		Head: int32(num(args, "head", 0)), Tail: int32(num(args, "tail", 0)),
		Offset: int32(num(args, "offset", 0)), Limit: int32(num(args, "limit", 0)),
		Match: str(args, "match"),
	}
	if n := optNum(args, "since_offset"); n != nil && *n > 0 {
		q.SinceOffset = *n
	}
	v, aerr := h.askNode(node, q.Id, q, time.Minute)
	if aerr != nil {
		return "", opErr(aerr)
	}
	page, ok := v.(*v1.JobLogPage)
	if !ok {
		return "", fmt.Errorf("%s answered with something unexpected", node)
	}
	if page.Error != "" {
		return "", fmt.Errorf("%s", page.Error)
	}
	var b strings.Builder
	fmt.Fprintf(&b, "job %s on %s: %d lines in the log", id, node, page.TotalLines)
	if q.Match != "" {
		fmt.Fprintf(&b, ", %d matching %q", page.Matched, q.Match)
	}
	fmt.Fprintf(&b, "; showing %d from line %d, next_offset %d", len(page.Lines), page.FirstLine, page.NextOffset)
	if page.Truncated {
		b.WriteString("\ntruncated: true — the page was cut; raise limit, narrow match, or read on with since_offset")
	}
	if len(page.Lines) == 0 {
		b.WriteString("\n\n(no lines)")
		return b.String(), nil
	}
	fmt.Fprintf(&b, "\n\n%s", strings.Join(redactLines(page.Lines, secret), "\n"))
	return b.String(), nil
}

func (h *Hub) mcpWaitJob(caller identity, args map[string]any) (string, error) {
	id := str(args, "id")
	if id == "" {
		return "", fmt.Errorf("wait_for_job needs the job id from start_job")
	}
	return h.waitJobs(caller, []string{id}, "all", args)
}

func (h *Hub) mcpWaitJobs(caller identity, args map[string]any) (string, error) {
	ids := strList(args, "ids")
	if len(ids) == 0 {
		return "", fmt.Errorf("wait_for_jobs needs the job ids from start_job")
	}
	mode := firstNonEmpty(strings.ToLower(str(args, "mode")), "all")
	if mode != "any" && mode != "all" {
		return "", fmt.Errorf("mode must be any or all")
	}
	return h.waitJobs(caller, ids, mode, args)
}

// waitJobs blocks until mode is met or the timeout, then says where each job
// is. A timeout is a result, not an error: the jobs are still running.
func (h *Hub) waitJobs(caller identity, ids []string, mode string, args map[string]any) (string, error) {
	timeout := time.Duration(min(num(args, "timeout_seconds", 300), mcpWaitMax)) * time.Second
	tail := min(num(args, "tail", 20), jobLogLines)
	deadline := time.Now().Add(timeout)
	for {
		h.mu.Lock()
		found := make([]*v1.Job, 0, len(ids))
		waiting := 0
		for _, id := range ids {
			if !h.can(caller, actView, objJob, id) {
				h.mu.Unlock()
				return "", fmt.Errorf("unknown job %s", id)
			}
			j := h.jobs[id]
			if j == nil {
				h.mu.Unlock()
				return "", fmt.Errorf("unknown job %s", id)
			}
			found = append(found, j)
			if !jobFinished(j.State) {
				waiting++
			}
		}
		done := mode == "any" && waiting < len(found) || mode == "all" && waiting == 0
		remain := time.Until(deadline)
		if done {
			if stable := h.jobLogsSettled(found, tail); !stable && remain > 0 {
				ch := h.jobCh
				if ch == nil {
					h.jobCh = make(chan struct{})
					ch = h.jobCh
				}
				h.mu.Unlock()
				timer := time.NewTimer(min(remain, 100*time.Millisecond))
				select {
				case <-ch:
				case <-timer.C:
				}
				timer.Stop()
				continue
			}
			text := h.jobWaitText(found, tail, done, timeout)
			h.mu.Unlock()
			return text, nil
		}
		if remain <= 0 {
			text := h.jobWaitText(found, tail, done, timeout)
			h.mu.Unlock()
			return text, nil
		}
		ch := h.jobCh
		if ch == nil {
			h.jobCh = make(chan struct{})
			ch = h.jobCh
		}
		h.mu.Unlock()
		timer := time.NewTimer(min(remain, mcpWaitPoll))
		select {
		case <-ch:
		case <-timer.C:
		}
		timer.Stop()
	}
}

// jobWaitText is what the wait tools return: each job's state and output,
// then what to do next. Caller holds h.mu.
func (h *Hub) jobWaitText(jobs []*v1.Job, tail int, done bool, timeout time.Duration) string {
	var b strings.Builder
	for _, j := range jobs {
		b.WriteString(h.jobLines(j, tail))
		b.WriteString("\n\n")
	}
	if done {
		b.WriteString("Done waiting. Read job_logs for more output; job_status shows every job.")
	} else {
		fmt.Fprintf(&b, "The wait ran out after %s; anything unfinished keeps running. Check again in 30 seconds with job_status or wait_for_job.", timeout)
	}
	return b.String()
}

// jobLogsSettled gives a finished job's last log lines a moment to arrive.
// The final state and the final output are sent as separate messages.
func (h *Hub) jobLogsSettled(jobs []*v1.Job, tail int) bool {
	settled := true
	for _, j := range jobs {
		if !jobFinished(j.State) {
			continue
		}
		n := len(h.jobLogs[j.Id])
		if n != h.jobSeen[j.Id] {
			h.jobSeen[j.Id] = n
			h.jobSeenAt[j.Id] = time.Now()
			settled = false
			continue
		}
		if h.jobSeenAt[j.Id].IsZero() {
			h.jobSeenAt[j.Id] = time.Now()
		}
		if time.Since(h.jobSeenAt[j.Id]) < 150*time.Millisecond {
			settled = false
		}
	}
	return settled
}

// jobLines describes one job and the last of its output. Caller holds h.mu.
func (h *Hub) jobLines(j *v1.Job, tail int) string {
	var b strings.Builder
	name := ""
	if n := j.Spec.GetName(); n != "" {
		name = " (" + n + ")"
	}
	fmt.Fprintf(&b, "job %s%s on %s: %s", j.Id, name, j.Spec.GetNode(), jobStateName(j.State))
	if j.StartedMs > 0 {
		fmt.Fprintf(&b, ", started %s", time.UnixMilli(j.StartedMs).Format(time.RFC3339))
	}
	if j.EndedMs > 0 {
		fmt.Fprintf(&b, ", ended %s (ended_ms %d)", time.UnixMilli(j.EndedMs).Format(time.RFC3339), j.EndedMs)
		if j.ExitCode >= 0 {
			fmt.Fprintf(&b, ", exit code %d", j.ExitCode)
		}
	}
	b.WriteString("\n")
	if j.Error != "" {
		fmt.Fprintf(&b, "error: %s\n", j.Error)
	}
	if j.Address != "" {
		fmt.Fprintf(&b, "address: %s\n", j.Address)
	}
	if lines := h.jobLogs[j.Id]; len(lines) > 0 && tail > 0 {
		lines = lines[max(0, len(lines)-tail):]
		fmt.Fprintf(&b, "last %d log lines:\n%s\n", len(lines), strings.Join(lines, "\n"))
	}
	if !jobFinished(j.State) {
		fmt.Fprintf(&b, "still %s.", jobStateName(j.State))
	}
	return strings.TrimRight(b.String(), "\n")
}

// jobFinished says whether a job has reached a state it will not leave on
// its own, so a wait can return.
func jobFinished(st v1.JobState) bool {
	switch st {
	case v1.JobState_JOB_STATE_QUEUED, v1.JobState_JOB_STATE_STARTING,
		v1.JobState_JOB_STATE_RUNNING, v1.JobState_JOB_STATE_PAUSED:
		return false
	}
	return true
}

// strList reads a list of ids given as an array or as comma- or space-separated text.
func strList(args map[string]any, k string) []string {
	var out []string
	switch v := args[k].(type) {
	case string:
		out = strings.FieldsFunc(v, func(r rune) bool { return r == ',' || r == ' ' || r == '\n' })
	case []any:
		for _, x := range v {
			if s, ok := x.(string); ok {
				out = append(out, strings.FieldsFunc(s, func(r rune) bool { return r == ',' || r == ' ' || r == '\n' })...)
			}
		}
	}
	seen := map[string]bool{}
	ids := out[:0]
	for _, id := range out {
		if id != "" && !seen[id] {
			seen[id] = true
			ids = append(ids, id)
		}
	}
	return ids
}

func jobActionTool(action string) func(*Hub, identity, map[string]any) (string, error) {
	return func(h *Hub, caller identity, args map[string]any) (string, error) {
		h.mu.Lock()
		defer h.mu.Unlock()
		if !h.can(caller, actStop, objJob, str(args, "id")) {
			return "", fmt.Errorf("unknown job %s", str(args, "id"))
		}
		j, err := h.jobAction(str(args, "id"), action, mcpSource)
		if err != nil {
			return "", opErr(err)
		}
		return fmt.Sprintf("Asked %s to %s job %s; job_status shows when it has.", j.Spec.Node, action, j.Id), nil
	}
}

// hardwareText is a node's hardware for a prompt: "gpu (RTX 4090, 24 GB), 64 GB RAM, 16 CPUs".
func hardwareText(n *v1.NodeStatus) string {
	var parts []string
	if len(n.Gpus) > 0 {
		var gpus []string
		for _, g := range n.Gpus {
			name := strings.TrimSpace(strings.NewReplacer("NVIDIA ", "", "GeForce ", "", "(R)", "", "(TM)", "").Replace(g.Name))
			if g.MemoryBytes > 0 {
				name += ", " + gigabytes(g.MemoryBytes)
			}
			gpus = append(gpus, name)
		}
		parts = append(parts, "gpu ("+strings.Join(gpus, "; ")+")")
	}
	if n.MemoryBytes > 0 {
		parts = append(parts, gigabytes(n.MemoryBytes)+" RAM")
	}
	if n.Cpus > 0 {
		parts = append(parts, fmt.Sprintf("%d CPUs", n.Cpus))
	}
	return strings.Join(parts, ", ")
}

func gigabytes(b int64) string {
	return fmt.Sprintf("%.0f GB", float64(b)/(1<<30))
}
