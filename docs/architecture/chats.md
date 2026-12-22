# Chats

The app talks in chats, like a chatbot. A chat is what the user sees: a title, a stream of messages and a composer. The work happens in Claude Code sessions behind it, which the user never has to name. Chats live on the hub (0.16 and later), so every app sees the same ones.

## Chats and sessions

A chat has one **active** session, where messages go, and any number of **linked** ones. Each link has a role:

| Role | When |
|---|---|
| `main` | The session the chat started with, or the one a chat was made from |
| `moved` | The chat carried on in another place (see [Moving](#moving)), or its active session was gone when a message came |
| `fork` | A session split off from one in the chat: a fork, or a continue on the hub. Splitting off the active session makes the new one active. |
| `started` | Claude started it with the hub's MCP `start_session` and passed `chat` |
| `linked` | Added by hand (`POST /chats/{id}/links`) |
| `rewound` | The chat went back to an earlier prompt (see [Rewind](#rewind)); the session it left stays, with this role |
| `handoff` | The chat carried on in a fresh session from a summary (see [Context and the handoff](#context-and-the-handoff)) |

A session is in at most one chat. Linking it to another moves it.

The session the user talks to **leads** the chat. Its system prompt lists the machines online when the message is sent, and tells it to hand work that belongs elsewhere, or can run in parallel, to sessions on those machines (`start_session` with `chat`), follow them with `wait_for_session` or `read_session`, and tell the user in plain words what each did. A session it starts (role `started`) gets a **task** prompt instead: do the one task, don't start other sessions, end with a short report for the lead. The app shows these sessions as tasks inside the chat (see [app.md](app.md)). When a task finishes a turn, the hub adds a **task report** to the lead's timeline (`TaskReport` in render.proto: the task's title, machine and folder, session, whether it failed, and its last reply as parsed blocks, cut between blocks at about 6,000 characters of text), once per turn, so the chat shows the result without the lead having to read it. The app draws it as a card: an accent bar, "Task finished" or "Task failed", the title, the machine and folder, the reply with its lists, tables and code, folded to a fixed height with a fade when long (Show all), and Open, which goes to the task's own session. Older apps do not know the item and skip it. When the task is not waiting on a usage limit, the hub also sends the lead the task's last reply, now if the lead is idle and after its turn if it is busy, so it carries on without polling.

The hub tells sessions which chat they're in through Claude Code's `--append-system-prompt` (`StartRun.system_prompt`, and `SendInput.system_prompt` for a resume, since Claude Code doesn't keep it across `--resume`). It asks Claude to pass `chat` to `start_session`, so sessions it launches on other machines show up in the chat. Agents before 0.16 ignore the field, so the hub only sets it for newer ones.

**Lifecycle.** Creating a chat starts its first session. Sending goes to the active session: the hub resumes it if no process is live, as for any session. If the active session no longer exists (a scratch folder cleaned up by retention, a transcript deleted), the chat moves to a new session at its target, carrying the conversation. Archiving a chat hides it from the recents; a new message brings it back.

## Titles

A new chat is named from its first message: the first line or sentence, without markdown or "please / can you", cut at a word to 60 characters. The user can rename it (`title_by_user`); the title job then leaves it alone. Clearing the name hands it back to the job. A chat made from an existing session keeps the session's title.

Names are unique among an owner's chats, ignoring case, until workspaces scope them. A name the user gives that is taken is refused (`name_taken`, 409); a derived one gets the first free ` (2)`, ` (3)`.

Restarting, moving, rewinding or handing off never makes a chat: each adds a session to the same one and makes it active. The hub names those sessions after the chat. Until Claude names a session, an agent reports the start of its first prompt as its title, which for these sessions is a prompt the hub wrote ("This continues an earlier conversation…", "My message is long…"); the hub keeps its own title over such a one.

## Merging chats

`tetherctl chats merge` (`POST /api/v1/chats/merge`, admin only) repairs what older hubs left: an owner's chats with the same name in the same folder are folded into the oldest, and sessions titled with a hub-written prompt get their chat's title back (or, outside a chat, a title from the long message they were sent). Scratch chats are never folded. Folding moves the links, messages, notes, remote sync, notifications, project filing, limit waits and shares; the active session is a live one, else the one that moved last.

Without `--apply` it only prints the plan. With it, the hub first copies its database to `<data dir>/backups/hub-<time>-pre-chat-merge.db`. A second run finds nothing to do.

## Targets

Where a chat runs is its `ChatTarget`: a node and folder, or `scratch` (a fresh folder on the hub's machine). The mode says how it was chosen:

1. **`auto`** (the default). The hub lists the folders the user works in: every non-scratch session's folder and every codebase, per node. It scores each against the prompt: the folder's whole name as words in the prompt (`tether`, `fk-cn` or `fkcn`) scores 10; each distinctive word of it 3; a parent folder's word 1. Generic words (`app`, `server`, `src`, `work`...) don't count alone. Ties go to the most recently used. Auto picks the best online folder if it scores at least 3 and nothing else ties with it; otherwise it hands over to Claude.
2. **`manual`**. The user picks a device and folder. `GET /targets?prompt=` gives the list, best match and most recent first, so the project being worked on comes first.
3. **`claude`**. The chat starts in a scratch folder on the hub's machine, with `state: detecting`, and the system prompt asks Claude to work out the target (from the prompt and the hub's `list_nodes` / `list_sessions`), say which and why, or ask the user if it's unclear, and then call the MCP tool `set_chat_target`. That records the target and moves the chat there. A general question with no project ends with `scratch=true`, and the chat stays where it is.

The app shows the target under the chat's title, with why it was picked, and lets the user change it.

## Moving

`POST /chats/{id}/target` with `move` (or `set_chat_target` from Claude) starts a new session at the target and makes it active. Its first message is the conversation so far, oldest first, then the user's text, or "carry on" if there is none. The conversation is trimmed to its newest 40,000 characters, 4,000 per message. The hub turns it into an attached file when it's long, like any long message. The new session's lineage is `move`, with the previous one as parent.

## Rewind

`POST /chats/{id}/rewind` with `{"itemId", "session"?, "mode"}` goes back to before one of the user's messages (a `user` row of `chat_messages`). The hub starts a session at the chat's target whose first message is the conversation before that message, trimmed as for a move, and asks it to reply "Ready." and wait. It becomes the active session, linked as `moved`; the session it replaces is interrupted if it is working and its link becomes `rewound`. The answer is plain JSON: the new session, the message's text (the app puts it back in the composer), its number among the chat's prompts and how far back it is.

The cut is kept as a chat note, `rewind:<new session>`, with the old session, the message and its number. From then on the chat's **conversation** (what moves, rewinds, handoffs and the recap read) leaves out what was said from the cut until the new session started, and anything the old session says after it. It also leaves out the first message of every carried session (they start with fixed words and quote what is already stored).

`mode: "fork"` (copying the Claude Code transcript up to that turn and resuming it) is not built: it needs the agent to cut a transcript at a turn, which StartRun can't ask for today. The hub carries as text instead and says so in `note`.

In the app, a user message has a menu (long press on a phone, a button on hover on a desktop) with *Rewind to before this*; the context meter's menu opens a picker with the recap, the quick choices (edit the last prompt, 2 back, 3 back) and the last 30 prompts. Both ask first, saying what will happen. The linked sessions list shows the old session as "Rewound from prompt N".

## The recap

The `recap` job runs with the others when a turn ends. Without a model, it notes the last prompt, the first three lines of the last reply (markdown and code left out) and the active session's to-dos not done, as JSON in the `recap` note. The app shows it as a card above the composer when a chat is opened after 12 hours or more without a turn, and at the top of the rewind picker.

## Context and the handoff

`GET /chats/{id}/desk` returns what the chat page shows around its composer: the recap, a **context estimate**, the rules that cover the chat's device and folder, the rewinds and the last 30 prompts. The estimate is what a resume of the active session would carry: its last turn's input, cache and output tokens when usage was reported, else the conversation's characters / 4. The app draws it as a small meter in the chat's header.

Past a threshold (150,000 tokens by default; `PUT /api/v1/desk {"handoffTokens"}` changes it for the hub) the app shows a banner: *Continue in a fresh session with a summary*. `POST /chats/{id}/handoff` builds the summary by rules, not by a model, and says so at its top: the goal (the first prompt), decisions and instructions (the user's lines that start like a rule, Claude's that say it decided or chose), open items (unfinished to-dos and lines of the last reply about next steps), the files edited or written, and the last three turns verbatim. A session at the chat's target starts with it, linked as `handoff`, with lineage `handoff`.

## Remind

Per chat, off by default: `PUT /chats/{id}/desk {"remind": true}` (the `remind` note). The app then shows chips under the composer, the recap and each rule that applies; tapping one shows it in full. Nothing is sent to a model. *Sharpen*, a short hub session that rewrites a draft for the user to compare, is not built (see [prompt-desk.md](../plans/prompt-desk.md#rewind-and-the-recap)).

## Context store and post-processing

What's said in a chat is kept in the hub's `chat_messages` table: user messages and Claude's replies, as plain text, per session and item, without tool calls or sub-agent chatter. It's filled as items arrive (`commit`), and when a session joins a chat, from its history. It outlives the sessions, so a chat's context survives scratch retention. `GET /chats/{id}/context` returns it with the chat's notes.

Post-processing jobs (`chatJobs` in `server/internal/hub/chats.go`) run when a chat is made and whenever one of its sessions ends a turn. Each gets the chat and its messages and returns a note (`chat_notes`: one value per kind per chat). The **title** job is the first; the **recap** job follows it. Jobs run under the hub lock, so they must be quick. A slow one, like a summary by a model, should start a goroutine and come back through `putChat`.

## Tasks and the usage limit

A task session that ends a turn on Claude's usage limit has not finished. When a task's turn ends (`reportTask`), the hub reads the end of its reply and its error for a limit message (`parseLimitReset` in `server/internal/hub/limitwait.go`: "resets 3pm (Asia/Kolkata)", "resets Nov 30, 7:29pm", or "limit reached|<unix time>"; only a short reply counts, so one that merely talks about limits does not). If it is one, the hub:

1. shows the task's card in the chat as **waiting** (`TaskReport.waiting`, `resume_ms`) instead of finished or failed;
2. keeps the wait in the hub's key-value store (`limit_waits`), so it survives a restart of the hub;
3. checks every 30 seconds, and two minutes after the reset sends the task's session "carry on where you left off" through the normal send path, and rewrites the card as *carried on*. If the send fails it tries again for an hour.

When the task then ends another turn it is reported as usual (or waits again). Only task sessions are covered by the limit wait; the lead is not resumed for you, though it is sent the task's reply once the task ends.

## Projects

A **project** is `{id, name, folders: [{node, cwd}], createdMs}`: a name and the folders it is worked in, one per device (the same repo on the laptop and on the desktop). A chat is **in a project** or a **one-off**. The assignment is kept beside the chat, not in the `Chat` message, so the wire contract did not change; the app merges the two ([app.md](app.md#sidebar)).

A chat joins a project when:

- it is made in one: `POST /chats?project=<id>` (an unknown project is refused before the chat is made);
- it is put in one: `PUT /chats/{id}/project` with `{"project": "<id>"}`, or `""` to make it a one-off;
- its folder is added to a project (`POST /projects`, `PUT /projects/{id}` or `POST /projects/{id}/folders`): every chat working in that folder (its active session's folder, else its target) that is in no project yet goes in. That is how *Add to projects* turns an unfiled folder into a project with its chats.

A chat stays in its project when it moves to another folder. Deleting a chat forgets its project; deleting a project makes its chats one-offs and leaves them otherwise alone. A project chat's spawned sessions are its `started` links, so they need nothing of their own.

| Route | Does |
|---|---|
| `GET /projects` | Every project, oldest first, each with `chats`: the ids of its chats |
| `POST /projects` | Makes one from `name` and/or `folders` (the name defaults to the first folder's); files the chats in its folders |
| `PUT /projects/{id}` | Renames it, and replaces its folders when `folders` is given |
| `POST /projects/{id}/folders` | Adds a folder (`{node, cwd}`); the same folder written another way is not added twice |
| `DELETE /projects/{id}` | Removes it; its chats become one-offs |
| `PUT /chats/{id}/project` | Files a chat, or makes it a one-off |
| `GET /chat-projects` | `{"chats": {chat id: project id}}` |

All are plain JSON. Projects and the chat map are two values in the hub's key-value table (`projects`, `chat_projects`), read and written under the hub lock. There is no push frame for them: apps reload after a change of their own and when a chat they have not seen arrives.

## Owners and sharing

A chat has an `owner` (the user who made it) and `shares` (`{user, access}`, read or collaborate). `PUT /api/v1/chats/{id}/shares` with `{"user", "access"}` shares it, and an empty access stops. A reader sees the chat and its sessions; a collaborator can also send, and the sessions it starts belong to the chat's owner and need the owner's right to run on the target. Each person is sent only their own share. The app has no Share button for chats yet. See [security.md](security.md#users).

## Storage

Four tables, added by migration 2: `chats` (the `Chat` message, without its links), `chat_sessions` (chat, session, role, when), `chat_messages` and `chat_notes`.

## Compatibility

- **Older apps** don't know the `chat` frame or `Welcome.chats`. They skip both and keep working with sessions.
- **A newer app on an older hub** gets no chats in `Welcome`, and `POST /chats` returns 404. The app then shows sessions in the history and starts plain sessions (see [app.md](app.md)).
- **Projects** are plain JSON beside the contract. An older app ignores them and lists chats as before; a newer app on a hub before projects gets 404 from `GET /projects` and groups chats by folder.

## Notifications

A chat has a notify flag, off until set: only a chat with it on notifies when a turn finishes or fails, and approvals and questions notify either way. The first finished turn of a chat whose flag was never set adds a one-time "Turn on notifications for this chat?" item. See [notifications.md](../plans/notifications.md#per-chat-notifications).
