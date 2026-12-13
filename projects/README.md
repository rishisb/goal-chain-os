# projects/ — WHAT

One folder per piece of real work. A project is anything with a deliverable: a launch, a spec, a hiring round, a talk.

## Start a project

```bash
cp -r projects/_template projects/my-new-project
```

Then fill in `README.md` inside the new folder. The most important line is **Goal**. It links the project to the ladder, so the routines know which goal the work serves.

## Folder layout

```
projects/<name>/
  README.md                       goal, status, links, open questions
  artifacts/                      specs, drafts, decks, exports
  weeks/YYYY-MM-DD/comms/         that week's emails and updates
    manager-email.md              written by the Monday email routine
```

`weeks/` folders are named after that week's Monday.

## Which project gets the Monday email?

`context/me/profile.md` → `monday_email_project`. Set it to the project folder you report on most. If you report on several, the email still covers all your work. The setting only chooses where the draft is saved.

## When a project ends

Set `Status: done` in its README. Leave the folder where it is. Old projects are cheap to keep and useful in review season.
