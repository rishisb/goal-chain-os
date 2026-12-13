# context/ — WHO

This folder holds the facts that rarely change: who you are, who you work with, and what your words mean. Every routine reads it before it writes anything.

| File | What goes in it | Who writes it |
|---|---|---|
| `me/profile.md` | Your role, manager, time zone, workdays and writing style | You, once |
| `me/accomplishments.md` | A running log of wins, newest first | The Friday reflection appends. You can edit it. |
| `people/<name>.md` | One file per person you work with often | You, or Claude when you mention someone new |
| `org/north-star.md` | Your company's mission and this year's big bets | You, once a year |
| `org/product.md` | What your company sells, to whom, and why it wins | You |
| `glossary.md` | Team terms and acronyms | You, or Claude when a new term comes up |
| `decisions/log.md` | Decisions you made, with the reason | Any routine, append-only |

## Rules

- Keep each file short. Claude reads all of them often, so long files slow every routine down.
- Write people files about how to work with someone, not as gossip. Assume the person could read the file one day.
- Never edit old entries in `decisions/log.md`. If a decision changes, add a new entry that points back to the old one.

## Add your own

You can add folders under `org/` for whatever your role needs, like `org/customers/`, `org/competitors/` or `org/team/`. Then mention the new folder in `CLAUDE.md` so routines know to read it.
