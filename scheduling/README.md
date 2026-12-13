# scheduling/ — run routines while you're away

You don't need this folder. At session start, `CLAUDE.md` already offers the routine that's due. Schedule a routine only if you want the draft ready before you sit down.

## How a scheduled run works

1. Your computer runs `run-routine.sh <routine>` at a set time.
2. The script starts Claude Code in non-interactive mode (`claude -p`).
3. The routine follows its "Unattended runs" section. It saves a draft with `status: draft` and adds a line to `continuous-learning/tasks/pending.md`.
4. On macOS, you get a notification.
5. The next time you open Claude Code in the repo, it shows the draft and asks you to confirm it.

Scheduled runs never send email and never change your monthly or quarterly goals.

## Option A — cron (macOS or Linux)

```bash
crontab -e
```

Paste the lines from `crontab.example`. Fix the repo path, and the `PATH` line if `which claude` shows a different folder.

**Catch:** cron skips any job that comes due while your computer is asleep.

## Option B — launchd (macOS)

Use this one if your laptop sleeps at night. It runs a missed job when the Mac wakes up.

```bash
cp scheduling/com.goalchainos.morning-briefing.plist.example \
   ~/Library/LaunchAgents/com.goalchainos.morning-briefing.plist
# edit the file: replace /Users/YOU/goal-chain-os with your path
launchctl load ~/Library/LaunchAgents/com.goalchainos.morning-briefing.plist
```

Copy the file once per routine. Change the `Label`, the routine name argument and the times.

## Option C — Claude's own scheduled tasks

If your Claude plan offers scheduled tasks, point one at this folder with a prompt like:

> Run the morning-briefing routine: read `routines/morning-briefing/SKILL.md` and follow it. This is an unattended run.

## Permissions

`run-routine.sh` lets Claude read and edit files in the repo and run `date`. Nothing else. To let a routine use a connector (email, calendar, an issue tracker), add that tool's name to `--allowedTools` in the script.

## Logs

Each run appends its output to `scheduling/logs/<routine>.log`. Git ignores that folder.
