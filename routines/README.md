# routines/ — HOW

Five routines, one folder each. Each `SKILL.md` is a plain-language instruction file that Claude follows step by step.

| Routine | Slash command | Offered |
|---|---|---|
| `morning-briefing/` | `/morning-briefing` | Workdays before 10:00 |
| `evening-journal/` | `/evening-journal` | Workdays after 16:00 |
| `friday-reflection/` | `/friday-reflection` | Fridays |
| `sunday-planning/` | `/sunday-planning` | Sundays |
| `monday-email/` | `/monday-email` | Mondays before 10:00 |

## How the routines feed each other

```
Sunday planning ──► weekly goals + tasks/weekly.md
        │
        ▼
Morning briefing ──► tasks/today.md          (Mon–Fri)
        │
        ▼
Evening journal ──► journal/daily/            (Mon–Fri)
        │
        ▼
Friday reflection ──► journal/weekly/ + context/me/accomplishments.md
        │                         │
        ▼                         ▼
Sunday planning (next week)    Monday email ──► projects/<project>/weeks/<date>/comms/
```

If one routine gets skipped, the next one still runs. It notes the gap and works from what exists.

## Every routine follows the same shape

1. **Read** its input files from disk, fresh.
2. **Check** that what it depends on exists. If something is missing, name it.
3. **Draft** its output.
4. **Show** the draft and ask "Anything to change before I save?"
5. **Save** after the user answers. On an unattended run, save as `status: draft` and add a line to `continuous-learning/tasks/pending.md`.

## Editing a routine

Open the `SKILL.md` and change the step you want. Keep the frontmatter `name` the same, so the slash command still finds it. To add a new routine, copy a folder, rename it, and add a matching file in `.claude/commands/`.
