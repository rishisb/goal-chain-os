# SETUP.md — instructions for Claude

You are setting up goal-chain-os for the person you're working with. Follow these steps in order. The person should only have to answer a few questions. You do the file work.

Setup is done when `context/me/profile.md` contains `setup: done`. If it already does, stop. Tell the person setup is already done and offer `/morning-briefing`.

---

## Step 1 — Say what's about to happen
Tell the person, in three short lines:
- "I'll ask you four questions, then set up your files."
- "Then I'll schedule your routines, if I can, and run your first morning briefing."
- "It takes about 10 minutes."

## Step 2 — Ask four questions, in one message
1. **Your name, your role, and who you report to.** Who should get the Monday update?
2. **Your time zone and workdays.** The default is Monday–Friday.
3. **One to three big goals for this year.** Rough is fine.
4. **How should the routines reach you?**
   - **A.** Only when I open a session. Claude offers what's due. (Works everywhere.)
   - **B.** Prepared on a schedule, so drafts are waiting for me.
   - **C.** B, plus emailed to me. (Only if you have an email tool connected.)

## Step 3 — Move the samples aside
Every sample file has a `SAMPLE` banner. Move them into `examples/`, keeping their folder paths, so the person can still look at them. For example, `continuous-learning/journal/daily/2027-01-11.md` goes to `examples/continuous-learning/journal/daily/2027-01-11.md`.

Move these:
- `continuous-learning/journal/daily/*`, `continuous-learning/journal/weekly/*`
- `continuous-learning/outcomes/weekly/*`, `continuous-learning/outcomes/monthly/*`, `continuous-learning/outcomes/quarterly/*`
- `continuous-learning/tasks/today.md`, `continuous-learning/tasks/weekly.md`
- `projects/sample-project/`

Copy these, then reset them to their empty format:
- `context/me/accomplishments.md`, `context/decisions/log.md`, `context/people/manager.md`, `continuous-learning/insights/patterns.md`, `continuous-learning/tasks/backlog.md`, `continuous-learning/INTAKE.md`, `context/org/*`, `context/glossary.md`

To reset a file, keep its heading, its explanation and its format block. Delete everything under the `SAMPLE` banner, and the banner itself.

## Step 4 — Write their files from the answers
- **`context/me/profile.md`:** fill in name, role, manager, time zone and workdays. Set `delivery:` to `session`, `scheduled` or `scheduled+email` (answer 4).
- **`context/people/<manager>.md`:** create it from `_template.md` with the role you know. Leave the rest blank.
- **`continuous-learning/outcomes/yearly.md`:** write their goals as `Y-1`, `Y-2`, `Y-3`. Tighten the wording so each one can be judged done or not done on December 31. Show them your version.
- **The current quarter's file:** propose 1–2 quarterly goals per yearly goal. Mark each `→ Y-n (proposed)`.
- **The current month's file:** propose 1–2 monthly goals per quarterly goal. Mark each `→ Qn-n (proposed)`.
- **This week, so day one starts GREEN:** write `continuous-learning/outcomes/weekly/<YYYY-Www>.md` with 2–3 weekly goals, each `→ M-n`. Then write `continuous-learning/tasks/weekly.md` with 1–3 tasks per weekly goal, each tagged with its full chain. Use the layouts in `examples/` for both files.
- **Near the end of a period:** if the quarter ends within 3 weeks, also draft next quarter's file. If the year ends within 3 weeks, ask one extra question: "Are these goals for this year or next year?" Date `yearly.md` to match.
- **`projects/`:** copy `_template/` to `projects/work/`, unless they named a main project, in which case use its name. Set `monday_email_project` in the profile, so the Monday email has a place to save.

Show the goal files together and ask: **"Does this ladder look right? Change anything you like."** Once they agree, remove `(proposed)` from every link.

## Step 5 — Set up delivery
Skip this step if they chose **A**.

**Scheduling.** Use whatever scheduler you have. Check in this order:
1. **Your own scheduled-task feature,** if you have one. Create one task per routine. Use the prompt: "In the folder `<repo path>`, run the `<routine>` routine: read `routines/<routine>/SKILL.md` and follow it. This is an unattended run."
2. **The operating system's scheduler,** if you can run shell commands. Have it call `scheduling/run-routine.sh <routine>`. Use launchd on macOS (it catches up on runs missed while asleep), cron on Linux, and Task Scheduler on Windows (through WSL or Git Bash). `scheduling/crontab.example` shows the times.
3. **Neither available.** Tell the person plainly. Switch them to delivery **A**.

Default times, in their time zone:

| Routine | When |
|---|---|
| morning-briefing | workdays 07:30 |
| monday-email | Mondays 07:45 |
| evening-journal | workdays 17:30 |
| friday-reflection | Fridays 16:00 |
| sunday-planning | Sundays 17:00 |

Write what you installed, and where, into the `## Schedule` section of the profile. Then it can be changed or removed later.

**Email (only if they chose C).** Use whatever email tool you have connected. Only ever create drafts, never send. If you have no email tool, say so and fall back to **B**.

## Step 6 — Prove it works
Run `/morning-briefing` now, live. If you set up a scheduler, also do one unattended test run of the morning briefing through it. Confirm a line appeared in `continuous-learning/tasks/pending.md`, then clear that line.

## Step 7 — Finish
Add `setup: done` and today's date to the profile. Then tell the person, briefly:
- What's set up, and how the routines will reach them.
- The five commands: `/morning-briefing`, `/evening-journal`, `/friday-reflection`, `/sunday-planning`, `/monday-email`.
- That the samples are in `examples/` if they want to see a filled-in week.
- That they can say "change my schedule" or "add a goal" any time.

---

## Changing things later
If the person asks to change the schedule, delivery or goals, read the profile's `## Schedule` section, make the change the same way as above, and update the section. To remove everything, delete each scheduled item listed there and set `delivery: session`.
