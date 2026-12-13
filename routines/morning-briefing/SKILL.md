---
name: morning-briefing
description: Workday morning. Build today's task list from the goal ladder, this week's tasks and yesterday's journal. Tag every task GOAL, UPKEEP or DRIFT and check the chain's health.
---

# Morning briefing

**Output:** `continuous-learning/tasks/today.md`
**Time:** 2–5 minutes with the user.

## Step 1 — Get the date
Use the date from the system context. Work out the ISO week (`YYYY-Www`), the month (`YYYY-MM`) and the quarter (`YYYY-Qn`).

## Step 2 — Read the inputs, fresh from disk
Read every file below, even if it was read earlier in the session. Keep a list of what you read and what was missing. That list goes at the top of the output.

1. `context/me/profile.md`
2. `continuous-learning/outcomes/yearly.md`
3. `continuous-learning/outcomes/quarterly/<YYYY-Qn>.md`
4. `continuous-learning/outcomes/monthly/<YYYY-MM>.md`
5. `continuous-learning/outcomes/weekly/<YYYY-Www>.md`
6. `continuous-learning/tasks/weekly.md`
7. `continuous-learning/tasks/today.md` (the previous one, for unchecked tasks to carry over)
8. The newest file in `continuous-learning/journal/daily/`. Look back up to 7 days, skipping non-workdays.

**If a file is missing:**
- **Quarterly file missing, and the quarter started more than 7 days ago:** stop. Say: "There's no goal file for this quarter. The chain can't link today's tasks to a yearly goal without it. Want to write it now?" Don't build the list.
- **Quarterly file missing, quarter started within 7 days:** build the list. Put this at the top: `Quarterly goals due by Sunday.`
- **Monthly or weekly file missing:** build the list anyway. Mark that level RED and say which file is missing.
- **No recent journal:** note it under "Still open."

## Step 3 — Check the chain's health
Walk the ladder top-down. Give each level one status:

- **GREEN**: every goal at this level has a `→` pointing to a goal that exists one level up.
- **YELLOW**: at least one link is marked `(proposed)`.
- **RED**: at least one goal has no `→`, or points to an ID that doesn't exist.

For anything not GREEN, write one short reason, naming the goal ID.

## Step 4 — Build today's list
Start from the unchecked tasks in `tasks/weekly.md`, the carry-overs from the previous `today.md`, and anything the journal flagged as blocked or next.

Tag every task. Never leave a task untagged.

- **[GOAL]**: the task moves a weekly goal. Add its full chain in brackets, like `[W-1 → M-1 → Q1-1 → Y-2]`. List these first.
- **[UPKEEP]**: has to happen but moves no goal. Examples: 1:1 prep, expenses, routine reviews.
- **[DRIFT]**: links to no goal. Say in a few words where it came from.

If the profile lists **Areas**, add an area tag after the task tag, like `[GOAL] [Delivery]`.

Keep [GOAL] to what fits in one day. Three to five items is usually right. Leave the rest of the week's goal tasks in `weekly.md`.

Skip anything the weekly file marks as parked.

## Step 5 — Show the brief
Open with: **"Good morning. Here's your day."**

Then show the full list, exactly as it will be saved. Include the chain-health block. Don't shorten it.

Then list only the questions the user must answer before the day is locked. Examples: confirm a `(proposed)` link, or decide on a DRIFT item.

End with one "Still open:" line for gaps, like a missing journal or a missing monthly file.

Ask: **"Anything to change before I lock the day?"**

**Tone:** remind, don't pressure. Say what the task is, its chain and its date. Never write lines like "if this slips, the quarter is lost."

## Step 6 — Save
After the user answers, write `continuous-learning/tasks/today.md` in this shape:

```
---
date: YYYY-MM-DD
written_by: morning-briefing
status: confirmed
---

# Today — [Weekday] YYYY-MM-DD

> Read: [the files you read]. Missing: [any missing files, or "none"]

## Chain health
Yearly    GREEN
Qn        GREEN | YELLOW | RED  [reason]
[Month]   GREEN | YELLOW | RED  [reason]
Week nn   GREEN | YELLOW | RED  [reason]

## [GOAL] Moves a goal. Do these first.
- [ ] [task]  [W-n → M-n → Qn-n → Y-n]

## [UPKEEP] Has to happen. Batch it and cap the time.
- [ ] [task]

## [DRIFT] Links to no goal. Drop it, park it, or give it a goal.
- [ ] [task] [where it came from]

**Still open:** [gaps]
```

## Step 7 — Optional email to self
If the profile says `email_briefing: yes` and an email connector (Gmail or Outlook) is available, create an email **draft** to the user. Use the subject `Today — YYYY-MM-DD` and put the list in the body. Never send it. If no connector is available, say so in one line and continue.

## Unattended runs
If no one is there to answer, skip Step 5's questions. Save with `status: draft`. Add `- YYYY-MM-DD HH:MM — morning-briefing — continuous-learning/tasks/today.md` to `continuous-learning/tasks/pending.md`.
