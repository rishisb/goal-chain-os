---
name: monday-email
description: Monday morning. Draft the weekly status email to your manager from last week's accomplishments and this week's goals. Never sends.
---

# Monday email

**Output:** `projects/<monday_email_project>/weeks/<this Monday YYYY-MM-DD>/comms/manager-email.md`
**Time:** 2 minutes with the user.

## Step 1 — Read, fresh from disk
1. `context/me/profile.md`. Get `monday_email_to`, `monday_email_project` and the user's name.
2. The recipient's file in `context/people/`. Check how they like updates (length, tone, format).
3. The newest block in `context/me/accomplishments.md`. That's last week.
4. `continuous-learning/outcomes/weekly/<this YYYY-Www>.md`. That's this week.
5. Last Monday's email in `projects/<project>/weeks/<last Monday>/comms/`, if it exists. Use it for continuity.

**If the accomplishments block for last week is missing,** the Friday reflection didn't run. Say so. Offer to run `/friday-reflection` first, or to draft from last week's daily journals instead.

## Step 2 — Check continuity
Compare last Monday's "In flight" items with last week's accomplishments.
- **An item that landed** → goes under "Landed" this week.
- **An item still in flight** → stays under "In flight." Add a word on progress.
- **An item that vanished** → ask the user about it. Never drop it without saying so. A manager notices when something disappears.

## Step 3 — Draft

```
---
week_reported: YYYY-Www
to: [recipient]
written_by: monday-email
status: draft
---

**Subject:** Weekly update — week of [Mon Mmm D]

Hi,

**Landed**
- [outcome]. [one-line impact]

**In flight**
- [item]. [where it's headed this week]

**Need from you**
- [a specific ask with a date, or delete this section]

Thanks,
[user's name]
```

**Rules for the email:**
- Outcomes, not activities.
- One line per bullet.
- **No internal labels.** Never include goal IDs, chain tags, GOAL/UPKEEP/DRIFT tags, or private goals like career goals. Those stay in your own files.
- Match the recipient's preferences from their people file. If they want fewer than ten lines, keep it under ten.

Show it and ask: **"Anything to change before I save?"**

## Step 4 — Save and hand off
Save to the output path. Create the folders if they don't exist.

If an email connector (Gmail or Outlook) is available, offer to create a **draft** in the user's mailbox addressed to the recipient. Never send it. Once the user says they've sent it, set `status: sent` in the file.

## Unattended runs
Save with `status: draft`. Add a line to `continuous-learning/tasks/pending.md`. Don't create a mailbox draft.
