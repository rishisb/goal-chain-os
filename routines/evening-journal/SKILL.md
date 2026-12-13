---
name: evening-journal
description: Workday end. Draft today's journal entry from today's task list and session, ask three short questions, and capture decisions, people and terms into context.
---

# Evening journal

**Output:** `continuous-learning/journal/daily/YYYY-MM-DD.md`
**Time:** under 2 minutes with the user.

## Step 1 — Read, fresh from disk
1. `context/me/profile.md`
2. `continuous-learning/tasks/today.md`. Which tasks are checked off, and which aren't?
3. Today's journal file, if it already exists. You may be updating it.
4. What happened in this session today, if anything.

## Step 2 — Draft, then ask three questions
Write a short draft from what you know. Then ask these three questions together, in one message:

1. **What moved today?** (Your draft answer goes here. Ask the user to correct it.)
2. **What got in the way?**
3. **Anything worth keeping?** A decision, a new person, a new term, or something you noticed about how you work.

Keep it light. If the user answers in one line, that's enough.

## Step 3 — Write the entry
Link each item under "What moved" to its chain where you can. If something moved but links to no goal, say so plainly.

```
---
date: YYYY-MM-DD
written_by: evening-journal
status: confirmed
---

# [Weekday] YYYY-MM-DD

## What moved
- [outcome, one line]  [chain, or "no goal"]

## What got in the way
- [one line]

## One thing I noticed
- [one line, optional]

## Captured
- [what was routed where, or "nothing today"]
```

Show it and ask: **"Anything to change before I save?"**

## Step 4 — Route what was captured
- **A decision** → append to `context/decisions/log.md` in that file's format.
- **A new person** → create `context/people/<name>.md` from `_template.md`, with what you know.
- **A new term** → add a row to `context/glossary.md`.
- **A loose idea** → add a line to `continuous-learning/INTAKE.md`.

Say what you routed in one line, like "Logged 1 decision and 1 term."

## Unattended runs
If no one is there to answer, draft from `today.md` alone. Save with `status: draft`. Add `- YYYY-MM-DD HH:MM — evening-journal — continuous-learning/journal/daily/YYYY-MM-DD.md` to `continuous-learning/tasks/pending.md`. Don't route anything to `context/` until the user confirms.
