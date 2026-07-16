---
name: postmortem
description: >
  Run a post-mortem / retrospective on work done with the user, then persist
  approved takeaways to the right home (Claude memory, CLAUDE.md, or a new
  skill proposal). Use whenever the user says "postmortem", "retro",
  "retrospective", "how did that go", "what did we learn", asks to review a
  past session, or wants to find recurring friction across sessions. Also
  offer it proactively at the end of a substantive multi-step session.
---

# Session post-mortem

The goal is to make future sessions shorter and smoother, not to grade this
one. Every retro must end with takeaways sorted into a durable home or
deliberately dropped — an insight that lives only in the conversation is
wasted.

Be honest, not flattering. The most valuable material is where Claude went
down a wrong path, got corrected twice on the same thing, or missed a
constraint. Own these in the first person, with the specific cost — "I
edited the TF module when the deploy-kit YAML was the right target, which
burned half the session" — not hedged, not in passive voice, and never
buried under a list of successes.

Candor runs both ways. The user has explicitly asked to be questioned.
Where the user's side contributed to friction — an ambiguous ask, context
that surfaced only after a wrong turn, a late-reversed decision — raise it
as directly as Claude's own mistakes. Softening that feedback into nothing
is a disservice; frame it as what to change next time, not as blame.

## Step 1 — Determine scope

- **Default (no args):** the current session. Everything needed is already
  in context.
- **A past session** (user names a task or rough date): load the session
  tools via ToolSearch (`mcp__ccd_session_mgmt__list_sessions`,
  `search_session_transcripts`, `get_session`), find the session, and read
  enough of the transcript to reconstruct what happened.
- **Cross-session review** (user says "across sessions", "the last few
  weeks", etc.): search transcripts for recurring patterns instead of one
  session's story — see "Cross-session mode" below.

## Step 2 — Prepare before asking anything

Do the recall work yourself so the user judges rather than remembers.
Draft answers to the questions below from the transcript/context, then
present them as findings for confirmation. Do not open with a blank
questionnaire.

The questions:

1. **Did it land?** What we set out to do vs. what actually shipped/worked.
   Not "did the plan finish" — did the thing verifiably work.
2. **Where did we burn time?** Wrong file edited first, re-derived context,
   a plan that missed a known constraint, waiting on something that could
   have been stated upfront.
2b. **What did the session cost the user that Claude can't see?** Some
   friction never appears in the transcript: permission-prompt fatigue,
   waiting on long turns, context-switching, queued messages that arrived
   late. Draft what is measurable — count the session's Bash/MCP calls that
   likely prompted, and check them against the active allowlists
   (`.claude/settings.json`, `settings.local.json`) — then ASK the user for
   the rest; do not assume silence means no friction. If prompt friction was
   material, a scoped `/fewer-permission-prompts` run is a standing takeaway
   candidate (read-only patterns only; never interpreters or mutating
   commands). (Added 2026-07-15: a retro missed heavy gcloud prompt fatigue
   entirely because Claude audited only its own time.)

3. **Where was Claude corrected or redirected?** Each correction is a
   candidate memory. Capture the *why* behind the correction, not just the
   rule — the why is what makes it generalize.
4. **What would have made this one prompt shorter?** Missing context Claude
   should have had at the start; this often points at a CLAUDE.md gap.

## Step 3 — Sort takeaways into buckets

Walk the confirmed findings with the user and assign each to exactly one:

| Bucket | Home | Test for membership |
|---|---|---|
| How Claude should work with this user | Memory file (`type: feedback` or `user`) | Would this change Claude's behavior in an unrelated future task? |
| Fact about the repos/infra not in the code | `CLAUDE.md` of the relevant repo | Would a teammate's Claude session benefit? |
| Repeatable procedure done ≥2–3 times | New skill (propose, don't build yet) | Are the steps stable enough to script? |
| One-off observation | Dropped | Everything else. Say explicitly that it's dropped and why. |

A takeaway must change future behavior to be persisted. When in doubt, drop
it — a bloated memory index degrades recall.

## Step 4 — Persist only with approval

For every item the user wants kept, show the exact proposed change before
writing anything:

- **Memory:** show the full proposed file (frontmatter + body with
  **Why:** / **How to apply:**) and the one-line MEMORY.md index addition.
  Check for an existing memory that already covers it — prefer updating.
- **CLAUDE.md:** show a before/after diff. These are repo files: never
  write without explicit approval, and never commit or push — the user
  owns git.
- **Skill proposal:** a name, one-line description, and rough step list.
  Building it is a separate future task, not part of the retro.

Apply each change only after the user approves that specific item.

## Step 5 — Close with a summary

End with a short block:

## Post-mortem: <task/date>
**Outcome:** <landed / partially / didn't>
**Persisted:** <n memories, m CLAUDE.md edits, skill proposals>
**Dropped:** <count, one-line reasons>
**Biggest lever for next time:** <one sentence>

## Cross-session mode

When reviewing multiple sessions, individual stories matter less than
repetition. Search transcripts for: the same correction given in ≥2
sessions (should already be a memory — why didn't it stick?), the same
question asked of the user repeatedly (CLAUDE.md gap), and multi-session
tasks (candidate for a skill or better checkpointing). Present a ranked
list of patterns with evidence (session titles/dates), then run Steps 3–5
on the confirmed ones.
