# Work Ledger (example)

A template for `ledger.md`. Copy it to `ledger.md` and replace the example tickets with
your own; `ledger.md` itself is ignored by git. Every ticket, date, pull request and name
below is made up to show the format.

Jira holds official status; this file holds what Jira doesn't: what "done" means, the next
concrete action, and what's actually blocking you.

## About this system (context for any Claude session reading this)

The owner has trouble finishing work: stalling on the last few bits, stalling on hard
parts, and keeping work open too long. The biggest pain is hard parts that need careful
review of Claude's output: on low-capacity days they get postponed, waiting for a
"better day". This ledger is the shared memory for a self-management system:

- **Morning triage:** ask today's capacity (sharp / normal / foggy), pull open-sprint tickets
  from Jira, update this file, propose 1–2 tickets to *finish* before anything new starts.
  Match work to capacity; on foggy days keep review-heavy items out of the way.
- **WIP limit:** push back on starting new work while over the limit.
- **Stalled items:** don't just nag. Ask "can we make this reviewable today?" and shrink
  the blocker to a specific, checkable question.
- **End of day:** log what finished, draft Jira updates for approval, write tomorrow's
  first action here.
- Never change Jira without the owner's approval.
- **Coding sessions** read this file but never write it. Each task keeps its own task file
  under `tasks/` (see `ledger-protocol.md`); the rituals fold them in here.

**Setup status:** see `roadmap.md`.

## Settings

- **Scope:** only tickets in currently open sprints. Jira query:
  `assignee = currentUser() AND sprint in openSprints() AND statusCategory != Done`
- **WIP limit:** 3. Currently 2 in progress (PROJ-101, PROJ-102); PROJ-103 waiting, PROJ-104 parked.
- **Capacity scale:** sharp / normal / foggy
- **Today's capacity:** normal (2026-01-06)

## Field guide

- **ledger-status:** `active` · `stalled-on-review` · `waiting` (on someone else) · `parked` (deliberately not now)
- **review-load:** low / medium / high — how much careful checking finishing it needs
- **capacity-needed:** foggy / normal / sharp — the minimum day this can safely be worked on
- **what-needs-checking:** only for `stalled-on-review` — the specific question you're avoiding
- **where:** where the ticket's task sessions start: a saved environment (e.g. `example-app`), or `WSL` plus a folder. Morning triage starts sessions there.
- Fields marked `?` need your input. Anything marked _(guess)_ is Claude's; confirm or fix.

> Jira's "updated" date isn't a reliable activity signal (bulk sprint moves touch it).
> This ledger tracks last real activity separately.

---

## In progress

### PROJ-101 — Retry failed uploads in the nightly export
- Jira: In Progress · open 2 weeks (since 2025-12-22)
- ledger-status: active
- where: saved environment `example-app`
- review-load: medium (one pull request, about 150 lines, plus a test run to read)
- capacity-needed: normal to review the diff; foggy to start the test run
- task file: `tasks/PROJ-101-export-retry.md` (open; 2 Might do items, none high review cost)
- done means: pull request #12 out for review, with the retry covered by a test
  - [x] Retry logic written (2026-01-05)
  - [ ] Test that fails without the retry and passes with it
  - [ ] Pull request #12 out of draft, reviewer requested
- where it stands (task file, 2026-01-05 16:10): the retry is written and passes by hand; the test isn't written yet.
- next action: ask the session to write the failing test first, then run it against the change
- last real activity: 2026-01-05 (retry logic committed)

### PROJ-102 — Move the build runners to the new image
- Jira: In Progress · open 5 weeks (since 2025-12-01)
- ledger-status: stalled-on-review
- what-needs-checking: does the new image build the same artifacts as the old one? Nobody has compared them yet.
- where: `WSL`, folder `/home/you/repos/build-config`
- review-load: high (comparing two builds' outputs)
- capacity-needed: sharp to decide what "the same" means; normal to check against it
- done means: all runners on the new image, the old image retired
  - [x] One runner moved as a trial (2025-12-15)
  - [ ] Decide what "the same artifacts" means (sharp day)
  - [ ] Compare a trial build against that
  - [ ] Move the remaining runners
- next action: on a sharp day, write down which files must match and which may differ (15 minutes)
- last real activity: 2025-12-15 (trial runner moved)

### PROJ-103 — Document the release checklist
- Jira: In Review · open 3 weeks (since 2025-12-15)
- ledger-status: waiting — pull request #9 is out for review (since 2026-01-02)
- where: saved environment `docs`
- review-load: low
- capacity-needed: foggy
- done means: pull request #9 merged
- next action: none until the review comes back; ask again on 2026-01-09 if it hasn't
- last real activity: 2026-01-02 (pull request out for review)

### PROJ-104 — Investigate slow integration tests
- Jira: In Progress · open 8 weeks (since 2025-11-10)
- ledger-status: parked (2026-01-05) — not now; PROJ-101 and PROJ-102 come first. Leave Jira status as is.
- where: ?
- review-load: ?
- capacity-needed: ?
- done means: ? _(open-ended title; worth defining a finish line)_
- next action: ?
- last real activity: ?

## Up next

(nothing)

---

## Daily log

### 2026-01-05
- last sync: 2026-01-05 08:50
- capacity: foggy
- planned focus: PROJ-101: start the session on the retry logic (Claude writes it; review waits for a better day). Not today: PROJ-102's "what does the same mean" decision (sharp). PROJ-104 parked to stay within the WIP limit.
- finished (filled by catch-up, 2026-01-06, from the task files):
  - PROJ-101: retry logic written and committed; test not written yet
- outside task files: nothing else (asked 2026-01-06)
- Jira: progress comment posted on PROJ-101 (approved 2026-01-06); no status changes
- closed: 2026-01-06 09:02, catch-up by morning-triage

### 2026-01-06
- last sync: 2026-01-06 09:00
- capacity: normal
- planned focus: PROJ-101 → waiting: get the failing test written, review the diff, take pull request #12 out of draft. WIP 2/3.
- finished:

---

## Claude Code setup (goes in ~/.claude/CLAUDE.md in WSL)

Replace the path with your own work folder.

```markdown
## Work ledger
I track my work in /mnt/c/Users/<you>/work/ledger.md (read-only for you). Every session
follows the protocol below: place the session in my work plan before doing any work, keep
each task's file in /mnt/c/Users/<you>/work/tasks/, and file branches instead of chasing
them. If the protocol below didn't load, read /mnt/c/Users/<you>/work/ledger-protocol.md
before starting.

@/mnt/c/Users/<you>/work/ledger-protocol.md
```
