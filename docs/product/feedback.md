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

## Flags

```
-feedback-review          run the weekly review (default true)
-feedback-review-day      which day (default Saturday)
-feedback-repo            owner/repo to file issues in (default: off)
TETHER_FEEDBACK_TOKEN     the token to file them with
```
