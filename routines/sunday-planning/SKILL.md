---
name: sunday-planning
description: Sunday. Check the whole goal chain, review last week, sort INTAKE, and set next week's 3–5 goals and tasks, each linked up the ladder.
---

# Sunday planning

**Outputs:**
- `continuous-learning/outcomes/weekly/YYYY-Www.md` (next week's goals)
- `continuous-learning/tasks/weekly.md` (next week's tasks, rewritten)
- `continuous-learning/INTAKE.md` (sorted)

**Time:** 10–15 minutes with the user.

"Next week" means the ISO week that starts tomorrow (Monday).

## Step 1 — Read, fresh from disk
1. `context/me/profile.md` and `context/org/north-star.md`
2. `continuous-learning/outcomes/yearly.md`
3. This quarter's file in `outcomes/quarterly/`
4. The monthly file for the month that next Monday falls in, in `outcomes/monthly/`
5. Last week's reflection in `journal/weekly/`. If there isn't one, read last week's daily journals instead and say the reflection is missing.
6. `continuous-learning/tasks/weekly.md` (last week's, for carry-overs)
7. `continuous-learning/tasks/backlog.md`
8. `continuous-learning/insights/patterns.md`
9. `continuous-learning/INTAKE.md`

**New period checks:**
- If next week starts a new month and there's no monthly file, stop and help the user write it first. Offer last month's file as a starting point.
- Do the same for a new quarter.

## Step 2 — Check the whole chain
Walk the ladder top-down and give each level a GREEN / YELLOW / RED status (same rules as the morning briefing).

Then check the gaps the other way, from top to bottom:
- **A yearly goal with no quarterly goal under it.** Ask: is this goal paused this quarter on purpose?
- **A quarterly goal with no monthly goal under it.** Ask the same question.

**If any level is RED:** show the broken links. Suggest one fix for each: link it, park it, or add the missing goal as `(proposed)`. Don't set next week's goals until the user has seen the breaks.

## Step 3 — Review last week in one paragraph
Say what moved, what slipped and where the drift went. Base it on the Friday reflection. Name any pattern from `patterns.md` that showed up again.

Be diagnostic. Say what it means, not just what happened.

## Step 4 — Set next week's goals
Propose 3–5 weekly goals. Each one:
- Moves one monthly goal. Write `→ M-n`.
- Can be finished, or clearly advanced, in five workdays.
- Is written as an outcome. "Engineering lead reviews the spec" beats "work on spec."

Then add one line: **"If only two things happen this week:"** and name them.

If the user wants a goal that links to nothing, don't block it. Ask whether it needs a new monthly goal, then add one marked `(proposed)` if they agree.

## Step 5 — Break the goals into tasks
For each weekly goal, list 2–4 tasks with the full chain, like `[W-1 → M-1 → Q1-1 → Y-2]`. Pull from the backlog where it fits. Add known UPKEEP tasks. Carry over unfinished tasks from last week that still matter. Drop the rest, or move them to the backlog.

## Step 6 — Sort INTAKE
For each unsorted line, pick one destination:
- **A task for this week** → `tasks/weekly.md`
- **A task for later** → `tasks/backlog.md`
- **A fact about a person, a term or the company** → the matching `context/` file
- **Nothing** → delete it

Then add one line under "Sorted" in `INTAKE.md`, like `- YYYY-MM-DD — 5 items sorted (2 backlog, 1 glossary, 2 dropped)`. Don't show the sorting table unless the user asks.

## Step 7 — Show the plan
Show it in this order, exactly as it will be saved:
1. Chain health
2. Last week in one paragraph
3. Next week's goals, plus the "only two things" line
4. Next week's tasks

Then list only the questions the user must answer. End with: **"Anything to change before I lock the week?"**

## Step 8 — Save
Write `outcomes/weekly/<next YYYY-Www>.md` and rewrite `tasks/weekly.md`. Use the same frontmatter and layout as the sample files in those folders. Remove `(proposed)` from any link the user confirmed.

## Unattended runs
Draft everything, but don't sort INTAKE and don't change any monthly or quarterly file. Save the two weekly files with `status: draft`. Add a line to `continuous-learning/tasks/pending.md`.
