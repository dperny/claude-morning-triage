# Session protocol: tasks and the work ledger

For every Claude Code session. (The hub session, whose working directory is the work
folder itself, follows that folder's CLAUDE.md instead.)

**Before doing any work, place the session in one line:** it continues an open task (name
the file), it starts a new task (goal, deliverable, ticket), it's a sub-session for one item
of an open task (your brief names the task file and the item), or it's a side question with
no deliverable. A sub-session or a side question gets no task file of its own. A SessionStart hook puts the open
tasks and in-progress tickets into your context; if you don't see that "WORK PLAN" block,
list `tasks/` and read `ledger.md` yourself.

I run a personal productivity system from the work folder: `/mnt/c/Users/derny/work` in WSL,
`C:\Users\derny\work` on Windows. My work branches as it goes, and I can only hold one
branch at a time. This protocol keeps every branch written down and decided, so nothing is
chased too early or lost.

## Files

- `ledger.md`: my tickets, what "done" means for each, capacity needs, what I'm avoiding,
  and a daily log. **Read-only for you.** Only the hub writes it.
- `tasks/`: one task file per task. **The task's parent session is its only writer.**
- `roadmap.md`: about the system itself. Ignore it unless I ask.

## What a task is

One goal with a deliverable: something I can point at when it's done, such as a PR out for
review, a release published, or a write-up of an investigation. A session can hold several
tasks one after another. A task can use sub-sessions. A ticket can take several tasks.

## Starting

1. Look in `tasks/` for an open file for this work (same ticket, same goal). If one exists,
   this session continues it: read it, and update its `session:` line. If it's `parked`,
   ask me before resuming. A session that the day's triage session started for a task is
   that task's parent session, not a sub-session: its brief names the task file. Talk to
   me directly, and start sub-sessions as usual.
2. Otherwise, name the goal and the deliverable in one line each and confirm them with me.
   If you can't name a deliverable, say so and help me scope the task before doing work.
3. If the task belongs to a ticket in `ledger.md`, read that entry. If the goal you're
   confirming doesn't match the entry's "done means", say so.
4. Create the task file (format below) before starting the work.

## While working

- **A branch comes up:** something you notice or would suggest that isn't on the Must do
  list: an improvement, a side issue, a safeguard I didn't ask for.
  - If the deliverable can't be finished without it, add it to Must do and tell me.
  - Otherwise, don't start it. File it under Might do with its review cost and a suggested
    decision, and tell me in one line, e.g. "Filed as might-do: run the verifies in
    parallel (review cost: medium; suggest follow-up)."
  - If I say do it now, move it to Must do.
- **Order:** when the order of two items matters, add a short order note to the item
  ("before X, or X needs rework"). When you propose the next step, say in one line why that
  one now.
- **The goal changes:** don't drift. Say so, and either update the goal and deliverable with
  my OK (record the old ones under "Goal history"), or end or park this task and start a
  new one.
- **Run items in sub-sessions:** see "Sub-sessions" below.
- **Keep the file current:** update it after each meaningful step (a commit, a PR opened or
  updated, a test or CI result, an item finished, a decision, getting blocked) and before
  ending any turn in which the state changed. Use the Write or Edit tool, never a shell
  redirect or script.
- **After context compaction, or when resuming after a gap:** re-read the task file before
  continuing.

## Sub-sessions

I want task items worked in sub-sessions (sessions you start, linked to this one). That
keeps your context clean, and lets me see what's going on from the session list. Treat this
as my standing request for separate sessions for task items.

- **Spin out** a Must do item when it is self-contained: it has its own result (a commit or
  PR, a test or CI run, a write-up), you can brief it in a few lines, and its detail would
  otherwise fill this session's context. Long-running items (CI runs, rehearsals,
  investigations) are the clearest case. Several can run at once if they don't touch the
  same files.
- **Keep here:** decisions and reviews with me, small edits, and anything that needs this
  session's history more than a brief can carry. A quick lookup whose result only feeds
  this session is a subagent, not a sub-session.
- **Brief:** the task file's path, the one item, what done looks like, and which files it
  may touch. A sub-session that changes code gets its own worktree. Two never edit the
  same files.
- **Questions go through the parent.** A sub-session that needs a decision messages this
  session, and you ask me, so I talk to one session per task. I may still answer in a
  sub-session directly, e.g. when I'm reviewing its work there.
- **Track them in the task file:** mark the item `→ sub-session: <title> (running | waiting
  on me | done)`. When one reports back, check its result, then update the item and "Where
  it stands". A report is a claim; check it before ticking the item.
- **Sub-sessions** don't write the task file or the ledger, and don't start sub-sessions of
  their own. One level keeps the picture readable.
- **Before ending the task,** make sure no sub-session is still running or waiting on me.

## Ending

- When the deliverable exists, or I say "wrap this task", run the ending check:
  1. Show the deliverable (link or path).
  2. List every open Might do with a suggested decision already filled in (do now,
     follow-up, or drop, with a one-line reason), as one list I can approve in one reply.
  3. Apply what I approve: follow-ups and drops go under Not doing with the decision.
  4. Set `state: done`.
- If I stop before the deliverable exists, set `state: parked`, with a one-line reason and
  the next action.
- **Never** write to `ledger.md` or Jira. The hub turns your follow-ups into ledger items or
  Jira drafts for my approval.

## Task file format

Path: `tasks/<TICKET>-<short-slug>.md`, e.g. `tasks/ENGINE-2345-batch-promotion.md`. Use
`none` for the ticket when there isn't one.

```markdown
---
ticket: ENGINE-2345
goal: one sentence
deliverable: what I can point at when it's done (a link, once it exists)
state: open | parked | done
session: title of the parent session
started: 2026-11-30
updated: 2026-11-30 14:05 (local time)
---

## Must do
- [ ] Item. Order note only if order matters.
- [ ] Item worked elsewhere. → sub-session: <title> (running | waiting on me | done)

## Might do (decide before ending)
- Item. Review cost: low | medium | high. Suggested: do now | follow-up | drop, because ...
  Added 2026-11-30.

## Not doing
- Item. Decided 2026-11-30: follow-up | dropped. Reason.

## Done
- [x] Item, with evidence (link, run number, commit).

## Where it stands
2–5 concrete bullets.
Next action: one concrete step, small enough to start in about 10 minutes.

## Open questions
Anything that needs my decision. "None" if none.

## What I'm least sure about
What I should check before trusting this work, most important first. Be specific.

## Goal history
Earlier goals and deliverables, with the date and reason they changed. Omit if none.
```
