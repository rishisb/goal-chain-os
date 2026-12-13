---
name: friday-reflection
description: Friday. Turn the week's daily journals into a weekly reflection, score each weekly goal, record patterns, and append the week's wins to the accomplishments log.
---

# Friday reflection

**Outputs:**
- `continuous-learning/journal/weekly/YYYY-Www.md`
- New block in `context/me/accomplishments.md`
- New entries in `continuous-learning/insights/patterns.md` (only if a pattern repeats)

**Time:** 5 minutes with the user.

## Step 1 — Read, fresh from disk
1. Every file in `continuous-learning/journal/daily/` dated Monday through Friday of this ISO week. Read each one that exists. Note the missing days. Don't fail over them.
2. `continuous-learning/outcomes/weekly/<YYYY-Www>.md` (the plan)
3. `continuous-learning/tasks/weekly.md` (the tasks)
4. `continuous-learning/outcomes/monthly/<YYYY-MM>.md`
5. `continuous-learning/insights/patterns.md`
6. The newest block in `context/me/accomplishments.md`, to avoid repeating last week

## Step 2 — Draft the reflection

```
---
week: YYYY-Www
written_by: friday-reflection
status: confirmed
---

# Week nn reflection

## Scorecard
| Goal | Result |
|---|---|
| W-1 [goal] | Done / Partly done / Not done. [one line on why] |

## What moved
- **[outcome]**: [why it matters, one line]  [chain]

## What I learned
- [2–3 observations. Say what's true, not what happened.]

## Decisions
- [decisions from the week, or "none"]

## Drift
- [time that went to DRIFT tasks, roughly, and where it came from]

## For Sunday
- [what to carry over, what to ask]
```

**Writing rules:**
- **"What moved" lists outcomes, not activities.** "Spec passed engineering review" beats "worked on spec."
- **Be honest about drift.** If a week had none, say so. If most of the week was drift, say that too.
- **Don't force a chain.** If a win links to no goal, write "no goal."

Show it and ask: **"Anything to change before I save?"**

## Step 3 — Append to accomplishments
Add the "What moved" items to the top of the log in `context/me/accomplishments.md` (below the format block), under `## Week of YYYY-MM-DD (YYYY-Www)`. Use the Monday date. Keep the chain tags. The Monday email reads from this block.

## Step 4 — Record patterns
Compare "What I learned" with earlier weekly reflections and with `insights/patterns.md`.
- **Seen before:** add this week to the pattern's "Seen" line.
- **Seen at least twice now, but not yet listed:** add a new pattern.
- **Seen once:** leave it in the reflection only.

## Unattended runs
Save the reflection with `status: draft`. Add a line to `continuous-learning/tasks/pending.md`. Don't touch `accomplishments.md` or `patterns.md` until the user confirms.
