# scheduling/ — run routines while you're away

You don't need to touch this folder. During setup, Claude picks a scheduler and installs it for you (see `SETUP.md`, step 5). To change the schedule later, tell Claude "change my schedule."

## What's here

- **`run-routine.sh`** runs one routine unattended. It's used when Claude schedules routines through your operating system's scheduler.
- **`crontab.example`** shows the default times in cron format.

## How a scheduled run works

1. The scheduler starts a routine at its set time.
2. The routine follows its "Unattended runs" section. It saves a draft and adds a line to `continuous-learning/tasks/pending.md`.
3. The next time you open a session, Claude shows the draft and asks you to confirm it.

Scheduled runs never send email and never change your monthly or quarterly goals.

## Logs

`run-routine.sh` writes each run's output to `scheduling/logs/<routine>.log`. Git ignores that folder.
