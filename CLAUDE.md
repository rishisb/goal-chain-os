# goal-chain-os: session rules for Claude

This folder is one person's operating system. It has three tiers:

- `context/`: who the user is, who they work with, what their terms mean. Read it before writing anything addressed to the user or to another person.
- `continuous-learning/`: the goal ladder, the tasks and the journal.
- `projects/`: the work itself, plus the weekly emails about it.

The five routines live in `routines/<name>/SKILL.md`. Each slash command in `.claude/commands/` just points to one of them.

---

## Session start

Do these in order, at the start of every session opened in this folder.

0. **First run?** If `context/me/profile.md` doesn't say `setup: done`, offer setup before anything else: "This system isn't set up yet. Want me to set it up now? It takes about 10 minutes." If they say yes, read `SETUP.md` and follow it. Skip the rest of this list until setup is done.
1. **Read `context/me/profile.md`.** It sets the user's name, role, manager, time zone, workdays, writing preferences and delivery choice.
2. **Get the date and local time.** Take the date from the system context if one is given. Get the time of day with `date` in the profile's time zone.
3. **Check `continuous-learning/tasks/pending.md`.** If a scheduled run left a draft there, show it first and ask the user to confirm or edit it.
4. **Offer the routine that's due**, using the schedule below. Offer it once, then wait. Never run a routine the user didn't ask for, apart from the drafts a schedule already prepared.
5. **Check for a missed journal.** If the newest file in `continuous-learning/journal/daily/` is more than one workday old, say: "No journal entry for [day]. What did you work on?" Write the entry from the answer.
6. **Count INTAKE.** If `continuous-learning/INTAKE.md` has unsorted items, mention the count in one line. Sort them on Sunday, not now.

### Routine schedule

| When (user's local time) | Offer |
|---|---|
| Workday, before 10:00 | Morning briefing (`/morning-briefing`) |
| Monday, before 10:00 | Monday email (`/monday-email`), after the briefing |
| Workday, after 16:00 | Evening journal (`/evening-journal`) |
| Friday, any time | Friday reflection (`/friday-reflection`) |
| Sunday, any time | Sunday planning (`/sunday-planning`) |

Workdays come from the profile. The default is Monday through Friday.

---

## Rules for every routine

- **Read from disk every time.** Never reuse a copy of a file read earlier in the session. The user may have edited it since.
- **Draft, then confirm.** Show the draft. Ask "Anything to change before I save?" Save only after the user answers.
- **Unattended runs.** If no one can answer (a scheduled `claude -p` run), save the draft to its normal path with `status: draft` in the frontmatter. Add one line to `tasks/pending.md`. Stop there.
- **Never send email.** The email routines only create drafts.
- **Keep the chain intact.** Every goal below yearly names one parent with `→`. Every [GOAL] task carries its full chain, like `[W-1 → M-1 → Q1-1 → Y-2]`. If a link is missing, say so. Don't invent one.
- **Remind, don't pressure.** State the task, its chain and its date. No "if this slips, it's over" framing.
- **Write in the user's style** as set in the profile. The default is short sentences, plain words and no filler.

## Where things go

| Kind of thing | File |
|---|---|
| A decision the user made | Append to `context/decisions/log.md` |
| A new person | New file in `context/people/` from `_template.md` |
| A new term | `context/glossary.md` |
| A win | `context/me/accomplishments.md` (Friday reflection does this) |
| A loose idea | `continuous-learning/INTAKE.md` |
| A pattern that repeats | `continuous-learning/insights/patterns.md` |
