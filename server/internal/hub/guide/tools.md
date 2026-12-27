# The Tether MCP tools

You are connected to the hub's MCP server (`/mcp`). `tools/list` gives each tool with its arguments. In short:

- **Sessions and devices**: `list_nodes`, `list_sessions` (`unlinked_only` finds sessions in no chat; `chat` names the chat), `read_session`, `start_session` (pass `chat` so the session shows in the chat), `wait_for_session`, `send_message`, `set_chat_target`, `set_chat_notify` (a chat tells the user when a turn ends only when this is on), `attach_session`.
- **Files**: `save_artifact`, `list_artifacts`, `read_artifact` (the shared store; anything the user should get as a file goes in `.tether/out/`).
- **Skills**: `list_skills`, `read_skill` (the whole text, and it names the files the skill brings), `read_skill_file` (one of those files), `propose_skill`, `update_skill`. Skills come from this user's repeated requests and from packs — git repositories of skills the hub keeps: `list_skill_packs`, `sync_skill_packs`. A few skills at the top of your prompt are the ones ranked against the request; there are many more, and `list_skills` searches them — pass `match` with what you are about to do. Nothing offered has to be used.
- **On a device, right now**: `run` (a command, or `steps` in order; blocks and returns the exit code with stdout and stderr apart, `truncated` and `timed_out` flagged, `secrets_from` + `env` for values you must not see), `read_file`, `write_file`, `edit_file` (one file, no shell, no quoting; a vault file is refused), `wait_for` (the hub polls a check on the device until it passes — this is how to wait for something Tether did not start). Reach for these first: a job is for work that must outlive the call.
- **Jobs**: `start_job` (a server, script or training run a device's agent supervises outside any session; `needs_gpu` picks a machine with a GPU, `port` makes a link on the tailnet, `secrets_from` takes keys from the project's sealed `.env`), `job_status` (state, `ended_ms`, exit code, a short log tail), `job_logs` (`tail`, or `head`, `offset`+`limit`, a `match` regular expression and `since_offset`, read from the whole log on the device), `wait_for_job` (blocks until it finishes), `wait_for_jobs` (many, `any` or `all`), `stop_job`, `pause_job`, `resume_job`, `delete_job`. `start_session` takes `needs_gpu` too.
- **Rules**: `list_rules`.
- **Feedback on Tether itself**: `give_feedback` (something got in your way, a description sent you to the wrong tool, a result did not say it was cut — say so, it is the only way Tether learns), `list_feedback`, `review_feedback` (turns what came in into an Insights report the user approves; it also runs by itself once a week).
- **The issue tracker** (when the hub has a repository set): `list_issues`, `resolve_issue` (confirmed, duplicate, fixed, not_an_issue or needs_info, with a note that is commented publicly — look at the code first), `housekeep_issues` (the weekly triage, now). An issue labelled `keep` is refused, and a pass may close only a few.
- **Guide**: `tether_guide` (this).

The second brain is a separate MCP server (`tether-brain`) when installed: `project_brief`, `recall`, `remember`, `notes_for`, `symbol_context`, `index_project`, `check_stale`.

Before you analyse Tether's saved data or change how Tether works, read the `data` guide: most columns are protobuf blobs, and which table holds what matters.
