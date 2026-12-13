# continuous-learning/ — WHY and WHEN

This folder holds your goal ladder, your tasks and your journal. Routines write here more than anywhere else.

```
outcomes/            the goal ladder
  yearly.md            Y-1, Y-2 …           3–5 goals for the year
  quarterly/YYYY-Qn.md Q1-1, Q1-2 …         3–5 goals per quarter, each → a Y goal
  monthly/YYYY-MM.md   M-1, M-2 …           3–6 goals per month, each → a Q goal
  weekly/YYYY-Www.md   W-1, W-2 …           3–5 goals per week, each → an M goal (Sunday writes it)
tasks/
  weekly.md            this week's tasks, each tagged with its chain (Sunday writes it)
  today.md             today's list (morning briefing writes it)
  backlog.md           parked tasks
  pending.md           drafts from unattended runs, waiting for your OK
journal/
  daily/YYYY-MM-DD.md  evening journal
  weekly/YYYY-Www.md   Friday reflection
insights/patterns.md   patterns that show up across weeks
INTAKE.md              inbox for loose ideas
```

## How the chain works

1. **IDs reset in each file.** `M-1` in January's file is a different goal from `M-1` in February's file. The file name says which month.
2. **Each goal names one parent** with `→`. Example: `M-1 … → Q1-1`.
3. **Each [GOAL] task carries its whole chain** in square brackets: `[W-1 → M-1 → Q1-1 → Y-2]`.
4. **Each level is checked against the level above.** The morning briefing and Sunday planning walk the chain top-down and mark each level:
   - **GREEN**: every goal links to a goal that exists one level up.
   - **YELLOW**: a link is marked `(proposed)` and waits for your OK.
   - **RED**: a goal has no `→`, or its parent doesn't exist.

## A worked example

```
yearly.md                 Y-2   Ship self-serve onboarding that halves setup time
quarterly/2027-Q1.md      Q1-1  Launch the onboarding beta to 20 customers      → Y-2
monthly/2027-01.md        M-1   Finish the spec and get engineering sign-off    → Q1-1
weekly/2027-W02.md        W-1   Engineering lead reviews the spec by Thursday   → M-1
tasks/today.md            - [ ] [GOAL] Write the error-state section of the spec  [W-1 → M-1 → Q1-1 → Y-2]
```

Read it from the bottom up and you get the reason the task matters today.

## When there's no parent

Sometimes real work doesn't fit any goal. Decide which of these is true:

- **The work is upkeep.** Tag it [UPKEEP]. Upkeep is normal. Just cap the time.
- **The work is drift.** Tag it [DRIFT]. Drop it or park it in `backlog.md`.
- **The ladder is missing a goal.** Add the goal one level up and mark it `(proposed)`. Sunday planning asks you to confirm it.

## Starting a new period

- **New month:** copy last month's file. Rename it `YYYY-MM.md`, rewrite the goals, and keep the `→` links.
- **New quarter:** same idea, in `quarterly/`. Do it in the first week. The morning briefing warns you if the file is missing.
- **New year:** rewrite `yearly.md`. Move the old one to `yearly-YYYY.md`.
