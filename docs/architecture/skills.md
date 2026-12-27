# Skills: what Tether knows how to do, and how a session gets it

A skill is a `SKILL.md`: front matter naming it and saying *when to use it*,
then the steps. Tether keeps them on the hub and hands them to every session
on every device, so a machine does not have to be set up to know things.

They come from two places:

- **Learned** — Tether notices a request the user makes repeatedly, drafts a
  routine, and the user approves it. See [plans/skills.md](../plans/skills.md).
- **Packs** — a git repository of skills someone else wrote, checked out on
  the hub and pinned to a commit.

Both end up in the same library and reach a session the same way.

## How a session gets one without drowning in them

This is the part that matters. There are over a hundred skills; a session
must be able to use the right one and must not pay for the rest.

1. **The prompt carries names and trigger lines, never the steps.** When a
   chat starts, the hub ranks the skills against the request and puts **at
   most three** in the system prompt, one line each. With no request to go
   on it lists a few. No model, nothing leaves the hub.
2. **A request that fits nothing is offered nothing.** "What is the capital
   of France" gets one line saying skills exist and `list_skills` lists them.
3. **`list_skills` is a search, not a dump.** With packs installed there are
   hundreds; it takes `match` and returns the ones that fit, says how many
   it left out, and caps an unfiltered list.

### How the ranking works, and why it is not a cosine

`internal/skills/router.go`. Each word of the request is weighted by how
rare it is across the skills, so "build" counts for little; a skill scores
the share of that weight it accounts for, with a word's contribution
saturating so repetition cannot run away with it.

Two decisions in it are worth knowing, because both were wrong first and
only showed up once the library was large:

- **No length normalisation.** A cosine divides by the document's length,
  which rewards a terse skill over a thorough one. But a skill's
  description is a list of the situations it is for, so a long one covers
  *more* requests, not fewer. With packs installed, a 700-word trigger list
  lost every time to a one-line recipe that happened to share a word:
  "is this form usable with a screen reader" matched *Google Forms*
  recipes rather than the accessibility skill.
- **The bar is evidence, not share of the sentence.** Ordering is the same
  either way — the request's total weight is identical for every skill — so
  the only thing a share changes is the cut-off, and it makes that cut-off
  depend on how many words the user happened to type that appear nowhere in
  the library. "Summarise yesterday's standup notes" matched the standup
  skill on the only word that could ever have identified it, and was then
  rejected for the other three. Words in no skill at all are dropped, and
  what remains is measured against the rarest a word could be *here*, so
  the bar means the same for a user with six learned skills and for one
  with six packs.
3. **The steps are read on demand.** `read_skill` returns the whole text,
   and only then. A 40 KB skill costs nothing until it is the right one.
4. **Its references are read on demand too.** A skill's text points at its
   own checklists and tables; `read_skill` lists what it brings and
   `read_skill_file` opens one.

So the cost of having a hundred skills available is three lines of prompt,
and the cost of using one is one tool call.

## Skills the model is not offered

A pack can mark a skill `disable-model-invocation: true` in its front
matter. Those are routers and pickers — "ask me which skill fits", "build me
three versions to choose from" — which are for the user to ask for by name.
They are kept, listed and readable, but never put in front of a model by
itself: offering a menu nobody opened just spends context.

The hub holds this in `Skill.UserOnly`, and `Library.Offerable()` is what
the prompt builds from, as against `Active()` which is what `list_skills`
shows.

## Packs

```
GET    /api/v1/skillpacks          what is installed
POST   /api/v1/skillpacks          {"repo":"https://github.com/owner/name"}
DELETE /api/v1/skillpacks/{id}     forget it, and its skills
POST   /api/v1/skillpacks/sync     fetch now
```

and the MCP tools `list_skill_packs`, `sync_skill_packs`, `read_skill_file`.

A pack is cloned shallow into `<DataDir>/skillpacks/<id>` and synced at
startup and daily. Each sync walks for `SKILL.md`, parses the front matter,
and installs what it finds.

### What the walk leaves out

- `.git`, `node_modules`, `vendor`, build output — never skills.
- `tests`, `testdata`, `fixtures`, `evals`, `workspace` — a pack's own test
  data often contains *copies of real skills*, and importing those would put
  fixtures in front of a session.
- The same `SKILL.md` committed once per agent (`.claude/skills/x`,
  `.cursor/skills/x`, `.gemini/skills/x`, …) is one skill, not twenty
  conflicts: the shallowest copy wins.
- Anything over 128 KB, without front matter, without a name or a
  description, or holding what looks like a credential. Each is reported as
  skipped with the reason rather than failing the pack.

### What a pack may not do

A pack is someone else's writing, run on the user's hub, so the limits are
in code:

- **It never overwrites the user's own skill.** A name the user already
  holds is refused and reported.
- **It never un-dismisses a skill.** If the user dismissed it, a later sync
  stores the new text and leaves it hidden.
- **It never deletes the user's work.** Removing a pack removes its
  untouched skills; one the user corrected through `update_skill` is kept,
  with its source rewritten to say why.
- **A skill reads only its own folder.** `read_skill_file` resolves the path
  inside the skill's directory *after* following symlinks, so a link
  committed in a repository cannot reach the rest of the hub's disk. Binary
  files are refused; a large one is cut and flagged.
- Two packs cannot provide the same skill name; the second is refused and
  reported.

### Versions

A pack skill is a normal library skill, so it keeps its version history. An
upstream change adds a version with the commit in its note; `update_skill`
from a session adds one too, and that is what marks the skill as the user's
to keep. Nothing is edited in place, so a bad upstream change can be rolled
back.
