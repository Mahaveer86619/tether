# Feedback: letting the agents say what Tether is like to use

Tether is used almost entirely by models. They are the only ones who see a
tool that needs three calls where one would do, a description that sends them
to the wrong tool, a result that does not say it was cut. The user never sees
any of it — they see the answer, late or wrong, and cannot tell why.

Feedback is how that gets back. An agent calls `give_feedback` the moment
something gets in its way; once a week the hub reads what came in, together
with how Tether was actually used, and writes an Insights report the user
approves one recommendation at a time.

## The shape

- `give_feedback` — `kind` (friction, bug, idea, praise), `title`, `detail`,
  and optionally `tool`, `severity`, `node`. Also `POST /api/v1/feedback` for
  anything that is not an MCP client.
- `list_feedback` — what has already been said, so the same thing is not said
  twice. `only_new` is what no review has read.
- `review_feedback` / `POST /api/v1/feedback/review` — run the review now.
- `GET /api/v1/feedback` — everything, for the app.

Feedback lives in the hub's store under `feedback`, newest 500.

## Masking

Feedback is written by a model in the middle of a task, so it carries whatever
was on screen: absolute paths, a device's name, a token it just used. It is
masked **on the way in**, through the same `maskForModel` the Insights sample
uses, so nothing unmasked is ever stored. That matters because it may later be
filed as an issue, which can be public and cannot be taken back once indexed.

## The weekly review

`feedbackLoop` ticks hourly and runs on `FeedbackReviewDay` (Saturday by
default), at most once every six days, and only when something is waiting.
It starts a scratch session with a brief holding the new feedback and the same
usage statistics an Insights analysis gets, and asks for a report through
`save_insight`.

Feedback is marked read when the review **starts**, not when it answers: a
review that fails should not make every later one chew the same backlog.

Nothing the review proposes is applied. It writes `rule`, `skill` and
`context` recommendations onto the Insights page, and the user decides. That
is deliberate: an agent proposing changes to the thing it runs on should never
be able to make them.

## Filing issues

Off unless the user sets both `-feedback-repo owner/repo` and
`TETHER_FEEDBACK_TOKEN`. With both, each piece of feedback is opened as an
issue labelled `agent-feedback` and its kind, and the issue URL is recorded
against it. Without both, feedback stays on the hub.

## Issue housekeeping

A tracker nobody tidies stops being worth reading, and a tracker an agent files
into fills up fast. Once a week, on the same day as the review, a session reads
every open issue, checks each against the code that is checked out, and gives a
verdict through `resolve_issue`:

| verdict | what happens |
|---|---|
| `confirmed` | labelled `confirmed`, **stays open** |
| `duplicate` | commented with `duplicate_of`, closed as *not planned* |
| `fixed` | commented with the file or test that fixes it, closed as *completed* |
| `not_an_issue` | commented, closed as *not planned* |
| `needs_info` | labelled `needs-info`, **stays open** |

Every verdict is commented on the issue publicly, in the session's own words,
for whoever opened it. `housekeep_issues` and `POST /api/v1/issues/housekeeping`
run the pass now.

### It must be able to read the code

Set `-issue-repo-dir` to the repository's checkout on the hub's machine; the
session runs there. It is told to `git fetch` and check the checkout is
current before judging anything, and to give nothing a `fixed` verdict when
the checkout is behind or absent — something fixed after it would be
invisible, and a verdict on evidence that old is worse than no verdict.

### The limits are in code, not in the prompt

The brief asks; these refuse.

- **The hub holds the token.** A session triaging issues never sees it: it
  calls `list_issues` and `resolve_issue`, and the hub talks to GitHub. The
  token cannot leave in a transcript.
- **`keep` is an absolute veto.** An issue carrying that label is refused
  before anything is commented, whatever the verdict says.
- **At most 15 closes in a pass.** More than that is a sign the pass went
  wrong, not that the tracker was that dirty. Confirming still works after
  the cap, so the triage can finish.
- **A verdict needs a reason**, and a duplicate needs `duplicate_of`.
- **Pull requests are left alone**, and an already-closed issue is refused.
- Every action is in the audit log, and each closing comment says to reopen
  if it is wrong — being reopened is the signal that the pass is miscalling
  things.

Closing is reversible; that is what makes this safe to run unattended. Filing
is not, which is why it is the half that stays off by default.

## Flags

```
-feedback-review          run the weekly review (default true)
-feedback-review-day      which day (default Saturday)
-feedback-repo            owner/repo to file issues in (default: off)
-issue-housekeeping       triage that repo's open issues weekly (default true)
-issue-repo-dir           where the repo is checked out on the hub's machine
TETHER_FEEDBACK_TOKEN     the token to file and triage with
```

The token needs `issues: write` on that repository and nothing else.
