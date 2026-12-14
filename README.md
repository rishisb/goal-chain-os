# goal-chain-os

**A plain-text personal operating system for Claude Code.** It links every task you do today to a goal you set for the year. It also runs five routines for you: a morning briefing, an evening journal, a Friday reflection, a Sunday plan and a Monday update email to your manager.

Everything is Markdown in three folders. There is no app, no database and no account.

**To set it up, download the repo and tell your Claude: "Set up the goal-chain-os folder for me."** Claude reads [`SETUP.md`](SETUP.md), asks you four questions, and does the rest.

---

## The problems it solves

| Problem | What goal-chain-os does |
|---|---|
| You stay busy all week and still can't say what moved. | Every task carries a tag showing the yearly goal it serves. Tasks with no goal get flagged as **drift**. |
| Yearly goals get written in January and forgotten by March. | A goal ladder (year → quarter → month → week → today) gets checked every morning and every Sunday. A broken link shows up as **RED**. |
| Planning takes an hour, so you skip it. | Sunday planning reads your week and drafts the next week's plan. You edit it instead of starting from nothing. |
| You can't remember what you did when review season comes. | The evening journal and the Friday reflection build a running wins log without extra effort. |
| The Monday update email to your manager takes 30 minutes. | The Monday routine drafts the email from the wins log. You read it, change a word, and send it. |
| Claude forgets who you are between sessions. | The `context/` folder holds your role, your people and your terms. Every routine reads it first. |

## Who it's for

- **Individual contributors moving toward leadership.** You need to show impact, not activity.
- **Managers and founders** who juggle several projects and keep losing the thread.
- **Anyone already using Claude Code** who wants it to act like a chief of staff, not just a chat box.

It works best if you spend most of your day at a computer and write things down. It is not a team tool. One repo serves one person.

---

## How it works

### Three folders, three questions

```
context/              WHO    who you are, who you work with, what words mean
continuous-learning/  WHY    your goal ladder, your tasks, your journal
projects/             WHAT   the actual work and the emails about it
```

A fourth folder, `routines/`, holds the five routines. These are the only files that act on their own.

| Folder | Changes | Read by | Written by |
|---|---|---|---|
| `context/` | Rarely | Every routine | You, plus Friday adds wins to `me/accomplishments.md` |
| `continuous-learning/` | Daily | Every routine | Every routine |
| `projects/` | Weekly | Monday email | Monday email, and you |
| `routines/` | When you customize | Claude | You |

### The five routines

| Routine | When | Reads | Writes | What you get |
|---|---|---|---|---|
| **Morning briefing** | Weekdays before 10am | goal ladder, this week's tasks, yesterday's journal | `tasks/today.md` | Today's list sorted into Goal work / Upkeep / Drift, with a chain health check at the top |
| **Evening journal** | Weekdays, end of day | today's list | `journal/daily/YYYY-MM-DD.md` | A 3-question journal entry, drafted for you to confirm |
| **Friday reflection** | Fridays | the week's journals and plan | `journal/weekly/YYYY-Www.md`, `context/me/accomplishments.md` | What moved, what you learned, what you decided |
| **Sunday planning** | Sundays | monthly goals, Friday reflection, backlog, INTAKE | `outcomes/weekly/YYYY-Www.md`, `tasks/weekly.md` | Next week's 3–5 goals, each linked up the ladder |
| **Monday email** | Mondays before 10am | accomplishments, weekly goals | `projects/<project>/weeks/<date>/comms/manager-email.md` | A ready-to-send status email to your manager |

Routines never send anything on their own. Each one shows you a draft and waits for your OK before saving it.

---

## The goal chain, with an example

Every goal names its parent. Every task names its whole chain. Here is one task from the sample files, traced to the top:

```
continuous-learning/outcomes/yearly.md
  Y-2  Ship self-serve onboarding that cuts customer setup time in half
        ▲
continuous-learning/outcomes/quarterly/2027-Q1.md
  Q1-1 Launch the onboarding beta to 20 customers            → Y-2
        ▲
continuous-learning/outcomes/monthly/2027-01.md
  M-1  Finish the onboarding spec and get engineering sign-off  → Q1-1
        ▲
continuous-learning/outcomes/weekly/2027-W02.md
  W-1  Engineering lead reviews the spec by Thursday          → M-1
        ▲
continuous-learning/tasks/today.md
  - [ ] [GOAL] Write the error-state section of the spec  [W-1 → M-1 → Q1-1 → Y-2]
```

Each morning the briefing walks the chain from top to bottom and prints a health check:

```
## Chain health
Yearly    GREEN
Q1        GREEN
January   YELLOW  M-4 has no link to a quarterly goal yet
Week 02   GREEN
```

**GREEN** means every goal at that level links to the one above. **YELLOW** means a link is proposed but not confirmed. **RED** means a goal at that level links to nothing. The briefing won't lock the day until a RED link is fixed or the goal is parked.

Tasks get one of three tags:

- **[GOAL]**: moves a weekly goal. Do these first.
- **[UPKEEP]**: has to happen but moves no goal, like expenses or 1:1 prep. Batch it and cap the time.
- **[DRIFT]**: links to nothing. Drop it, park it, or decide it deserves a goal.

---

## Install

You need a Claude that can read and write files on your computer, such as Claude Code or the Claude desktop app with folder access.

**1. Download the repo.** Clone it, or use **Code → Download ZIP** on GitHub and unzip it.

```bash
git clone https://github.com/rishisb/goal-chain-os.git ~/goal-chain-os
```

**2. Point your Claude at the folder and say:**

> Set up the goal-chain-os folder for me.

That's it. Claude follows [`SETUP.md`](SETUP.md), which takes about 10 minutes:

1. It asks four questions: who you are, your time zone, your big goals this year, and how you want the routines to reach you.
2. It moves the sample files into `examples/`, so you start clean but can still look at a filled-in week.
3. It writes your profile and drafts your goal ladder (year → quarter → month). You check it and edit it.
4. It schedules the routines with whatever scheduler your setup has, or tells you if it can't.
5. It runs your first morning briefing to prove everything works.

If you open a session in the folder before setup, Claude offers to run setup first.

### How the routines reach you

You pick one during setup. You can change it later by telling Claude "change my schedule."

- **In session (works everywhere).** When you open a session, Claude checks the day and offers the routine that's due. You can also type the commands yourself: `/morning-briefing`, `/evening-journal`, `/friday-reflection`, `/sunday-planning`, `/monday-email`.
- **Scheduled.** Routines run while you're away and leave drafts. Your next session asks you to confirm them.
- **Scheduled plus email.** Same as scheduled, and drafts also land in your inbox, if your Claude has an email tool connected. Nothing is ever sent without you.

---

## Make it yours: common modifications

These are the changes people make most often after forking. Each one stays inside a single file.

| You want to… | Change this |
|---|---|
| Change the times or days a routine runs | Tell Claude "change my schedule." It updates the scheduler and the `## Schedule` section of your profile. |
| Rename the task tags, or add a fourth tag | `routines/morning-briefing/SKILL.md`, step 4 |
| Add a lane or area tag to each task (like "Hiring" or "Writing") | Add a list to `context/me/profile.md`. Then tell the morning briefing and Friday reflection to tag with it. |
| Change the journal questions | `routines/evening-journal/SKILL.md`, step 2 |
| Change the Monday email format, or send it to someone besides your manager | `routines/monday-email/SKILL.md` for the format. `context/me/profile.md` for the recipient. |
| Get drafts in your inbox | Connect any email tool to your Claude. Then tell it "switch my delivery to scheduled plus email." |
| Pull tickets from Jira, Linear or GitHub Issues into the morning list | Connect the tracker in Claude and add a step to `routines/morning-briefing/SKILL.md` that lists your open tickets and links each one to a weekly goal |
| Pull meeting notes or calendar events into the evening journal | Connect a calendar or notes tool and add a read step to `routines/evening-journal/SKILL.md` |
| Add a monthly or quarterly review | Copy `routines/friday-reflection/` and point it at the month's or quarter's files. Add a matching file in `.claude/commands/`. |
| Keep the repo private but synced | Fork it, set the fork to private, and commit at the end of each day. Your journal is personal. Don't push it to a public fork. |
| Use it for something besides work (training, study, a side project) | The ladder doesn't care what the goals are. Change the yearly goals and drop the Monday email. |

**One rule worth keeping:** don't break the `→` parent links. The routines rely on them. Change anything else you like.

---

## Repo map

```
goal-chain-os/
├── README.md
├── CLAUDE.md                        session-start rules and the routine schedule
├── .claude/commands/                the five slash commands (each points to a routine)
├── context/
│   ├── README.md
│   ├── me/profile.md                role, manager, time zone, preferences
│   ├── me/accomplishments.md        running wins log (Friday appends, Monday reads)
│   ├── people/_template.md
│   ├── people/manager.md            sample person file
│   ├── org/north-star.md            the company's mission and this year's bets
│   ├── org/product.md
│   ├── glossary.md
│   └── decisions/log.md             append-only decisions record
├── continuous-learning/
│   ├── README.md                    the goal chain, step by step
│   ├── outcomes/yearly.md
│   ├── outcomes/quarterly/2027-Q1.md
│   ├── outcomes/monthly/2027-01.md
│   ├── outcomes/weekly/2027-W02.md
│   ├── tasks/weekly.md              this week's tasks, each tagged with its chain
│   ├── tasks/today.md               today's list (morning briefing)
│   ├── tasks/backlog.md
│   ├── tasks/pending.md             drafts from scheduled runs, waiting for your OK
│   ├── journal/daily/2027-01-11.md
│   ├── journal/weekly/2027-W02.md
│   ├── insights/patterns.md         patterns that repeat across weeks
│   └── INTAKE.md                    inbox for loose ideas, sorted on Sunday
├── projects/
│   ├── README.md
│   ├── _template/
│   └── sample-project/
├── routines/
│   ├── README.md
│   ├── morning-briefing/SKILL.md
│   ├── evening-journal/SKILL.md
│   ├── friday-reflection/SKILL.md
│   ├── sunday-planning/SKILL.md
│   └── monday-email/SKILL.md
└── scheduling/
    ├── README.md
    ├── run-routine.sh
    └── crontab.example
```

Setup adds an `examples/` folder holding the sample files.

## Privacy

Everything stays on your machine unless you push it. The journal, the people files and the wins log are personal. If you fork publicly to share your changes, keep your filled-in copy in a separate private repo.

## License

MIT. See [LICENSE](LICENSE).
