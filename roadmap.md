# Roadmap: personal productivity system

Read this when working on the system itself (rituals, skills, ledger format, tooling),
not during daily rituals. Designed in a separate Claude chat; continued here from 2026-11-30.

## Why this exists

I stall on the last few bits of tickets, stall on hard parts, and keep work open
too long. The biggest pain is hard parts that need careful review of Claude's
output: my capacity varies (sharp / normal / foggy), and on low days I postpone
review hoping for a better day. The goal isn't just nagging; it's tooling that
makes hard work and review doable on any day.

## Environment (decided)

- Windows machine, Claude Desktop app. No Cowork available, so this local Code-tab
  session (Windows, not WSL) is the hub. It has connectors (Atlassian V2 connector
  set up; Jira site mirantis.jira.com) and supports scheduled tasks.
- My coding happens in Code-tab WSL sessions. Those can't use connectors yet. They
  read the ledger at /mnt/c/Users/derny/work/ledger.md but never write it; each task keeps
  its own task file under `tasks/`, following `ledger-protocol.md`. My Linux
  ~/.claude/CLAUDE.md has a "Work ledger" section that imports the protocol (copy at the
  bottom of ledger.md). The hub is the only writer of ledger.md.
  - Open: confirm a new WSL session actually loads the protocol (headless check failed
    2026-11-30: WSL `claude` CLI login expired).
- Jira scope: only my tickets in open sprints (query is in CLAUDE.md).
- Never change Jira without my explicit approval.

## Design principles (decided)

- Ledger = shared memory across sessions; Jira = official status.
- WIP limit 3; `waiting` and `parked` don't count.
- Match work to daily capacity. Sharp days go to decisions and specs ("what does
  correct mean?"); any day can do checking against an existing spec.
- Stalled items get shrunk into a specific, checkable question, not nagged.
- Claude's output should be built for cheap review: a "what I'm least sure about"
  list, results proven by running things, small chunks, an adversarial second pass.
- For risky work (e.g. deploy testing near production), prefer structural safety
  (scoped credentials, preflight guard scripts, runbooks with a Target column) over
  careful plan review.

## Where we are (as of 2026-11-30)

- Ledger seeded with 6 open-sprint tickets. ENGINE-2345 (delay promotion from
  staging) is active: rehearsal test running; finish checklist is in the ledger.
- Still to fill in: `?` fields for ENGINE-2544, 2524, 908, 2648, 2649 (release
  target dates matter).
- Currently 4 in progress, over the WIP limit. Decide whether ENGINE-908 (open
  ~2.5 years) should be parked.
  - _Note (Claude, 2026-11-30):_ the ledger already has ENGINE-2524 parked, so the WIP
    count is 3 (2345, 2544, 908): at the limit, not over. 4 is the Jira In Progress count.
- The rituals are untested first drafts.

## Roadmap

1. Fill in the remaining ledger fields with me.
2. Run the rituals by hand for about a week. When something feels too long, too
   naggy or too soft, edit the skill files. Keep a short "tuning notes" section in
   this file recording what changed and why.
3. Add the Slack connector, then scheduled check-ins (Code tab scheduled tasks),
   probably delivered as Slack DMs to myself so the nag reaches me outside Claude.
   Remember that scheduled tasks only run while the app is open and the computer
   is awake.
4. Build review tooling: reusable review checklists for recurring work types, a
   standard "make this reviewable" prompt for WSL sessions, and a reusable
   deploy-testing harness with preflight guards.
5. Track capacity over time in the daily log and review the patterns.

Added 2026-11-30, to do before step 2 continues:

- **Every session knows the workflow.** _(Built 2026-11-30, first as status cards, then
  as task files, plus a SessionStart hook; see tuning notes. Left: see it fire in a real
  WSL session.)_ All Claude Code sessions (Windows and WSL) are
  aware of the workflow and the ledger and keep it up to date, without lost updates when
  several sessions run at once.
- **Better communication with Claude in sessions.** Improve how I communicate with Claude
  in sessions. In progress: defining the problem; see "Branching work" below.

## Branching work: problem statement (draft, 2026-11-30)

Still being refined. No tools are planned until I agree the problem is fully stated.

**The problem.** Work branches as it goes: side-tasks appear, and some parts can run in
parallel. A plan is a first guess, not a script, and the order work gets done in changes how
hard the rest is. I can hold one branch at a time. When a branch comes up I have two bad
moves: chase it now (a rabbit hole, and more to review than I have capacity for) or defer it
(it gets skipped before I finalize). Sessions mostly go quiet instead of ending, so deferred
items never get decided. Example: the parallel staging re-verify suggested for ENGINE-2345
on 2026-11-30.

**Definitions.**
- A **task** is one goal with a deliverable: a PR out for review, a release published, a
  write-up for an investigation. No obvious deliverable means the task is poorly scoped.
- A **session** is a container. It can hold several tasks in sequence; long sessions are fine.
- A task can fan out into **sub-sessions** (clean context, possibly parallel). They belong
  to the parent's task.
- A **ticket** is one or more tasks over time. The ledger keeps the ticket-level view.

**Requirements so far.**
1. A per-task memory, readable at a glance: the goal and deliverable; what needs to happen;
   what we might do; what we've decided not to do.
2. Capturing a branch is cheap: Claude files it when it proposes it, with a suggested
   category and its review cost. I only confirm.
3. A task has a checked ending: the deliverable exists and every "might do" is decided
   (do it now, follow-up, or drop).
4. A task that goes quiet without an ending gets caught by the hub rituals.
5. One writer per task: the parent session. Sub-sessions read the memory and report back.
6. Scope stays controlled: branches are judged against the written goal, and changing the
   goal is an explicit step.
7. Naming the deliverable at task start doubles as a scoping check.

**Open.**
- How, or whether, to capture order effects ("doing A first makes B cheaper").
- Where task memories live and how sessions find them. They probably replace status cards.
- What triggers the ending check once the deliverable exists.

Problem statement confirmed complete, 2026-11-30.

## Branching work: tool plan (agreed 2026-11-30; pilot running)

Built as planned, except: no `/task-end` skill yet ("wrap this task" in plain words
triggers the ending check). Add the skill if the phrase proves unreliable.

1. **Task memory file.** `tasks/<TICKET>-<slug>.md` in the work folder, one per task,
   written only by the task's parent session. It replaces status cards (`status/` retired,
   `ledger-protocol.md` rewritten). Sections:
   - header: ticket, goal, deliverable, state (open / done / parked), last updated
   - Must do
   - Might do: each item with its review cost, a suggested decision, and the date added
   - Not doing: the decision, the reason, and where it went (follow-up or dropped)
   - Done
   - Where it stands, and the next action
   - What I'm least sure about
2. **Session protocol** (in `ledger-protocol.md`, which WSL sessions already load):
   - Start: write the goal and deliverable before working. If no deliverable can be named,
     help scope the task first.
   - A branch appears: file it under Might do with its review cost and a suggested
     decision, tell me in one line, and don't chase it unless I say so.
   - New goal in the same session: end or park the current task first.
   - Sub-sessions: the brief names the memory file. They read it and report back, and the
     parent updates it.
   - After compaction or on resuming: re-read the memory before continuing.
3. **Ending.** When the deliverable exists, or I say "wrap this task", Claude runs the
   ending check. It shows every open Might do with a pre-filled decision, so I can approve
   them all at once even on a foggy day, files each one, and marks the task done. Possibly
   a `/task-end` skill in WSL.
4. **Hub.** "Sync from sessions" reads `tasks/` and flags open tasks with no update in 3+
   days as gone quiet. Ledger entries link to their task files. Follow-ups decided at an
   ending become ledger items, or Jira drafts for my approval.
5. **Order effects.** No dependency graph. Items carry a short order note when order
   matters ("easier after X", "do before Y or Y needs rework"), and when Claude proposes
   the next step it says why that one now. Revisit if that isn't enough.
6. **Pilot.** The ENGINE-2345 "Staging to production promotion" session first, since it has
   a live might-do. Run it for a few days and record changes in Tuning notes.

## Tuning notes

Record each change to the rituals or skills here: date, what changed, why.

- **2026-11-30: Status cards replace direct ledger writes by coding sessions.**
  - What: coding sessions read `ledger.md` but write only their own `status/<TICKET>-<topic>.md`
    card, overwritten from their own context after each meaningful step. All three rituals
    run "Sync from sessions" (CLAUDE.md), which folds new cards into the ledger and falls
    back to reading transcripts of active sessions that have no card. Protocol in
    `ledger-protocol.md`, imported from WSL ~/.claude/CLAUDE.md (old version backed up as
    `~/.claude/CLAUDE.md.bak-2026-11-30`).
  - Why: one shared file written by many sessions risks lost updates, and parallel sessions
    on one ticket are normal (11-25: two 2648 rebases two minutes apart). Pull-only
    (rebuilding state from transcripts) was rejected as "playing telephone": the session
    with the context should write its own state. Cards also give a precise "active today"
    signal via file times, which transcripts lack.
  - Found while doing it: the old WSL snippet pointed at `work-ledger.md`, a file that
    doesn't exist, so no WSL session could have read or updated the ledger before this.
  - Not done: Windows sessions outside the hub don't get the protocol (no Windows
    user-level CLAUDE.md; coding happens in WSL). Add one if that changes.
- **2026-11-30: Task files replace status cards (same day, before any card was written).**
  - What: one `tasks/<TICKET>-<slug>.md` per task (a goal with a deliverable), written only
    by the task's parent session: Must do, Might do (with review cost and a suggested
    decision), Not doing, Done, where it stands. Sessions file branches instead of chasing
    them, re-read the file after compaction, and run an ending check that resolves every
    Might do. Sync now reads `tasks/`, flags open tasks quiet for 3+ days, and turns
    follow-ups into ledger items or Jira drafts. `status/` removed (it was empty). Protocol
    and WSL snippet rewritten; it now covers any deliverable work, not only ticket work.
  - Why: the "Branching work" problem statement above. A task is a session-sized goal, not
    a session, and its sub-sessions report to one parent, so one writer per task holds even
    for parallel work and per-session cards were the wrong unit.
  - Pilot: the ENGINE-2345 "Staging to production promotion" session.
- **2026-11-30: SessionStart hook in WSL; every session places itself first.**
  - What: `hooks/session-start.sh` (this folder), run from WSL `~/.claude/settings.json` on
    startup, resume, clear and compact (settings backed up as
    `~/.claude/settings.json.bak-2026-11-30`). It injects a "WORK PLAN" block: open and
    parked task files, in-progress ledger tickets with status and next action, and the
    instruction to place the session in one line before any work. After compaction or
    resume it says to re-read the task file instead. Silent in the hub folder; exits 0 on
    any error. The protocol now applies to every session, not only deliverable work.
  - Why: CLAUDE.md rules are guidance a focused session can skip, and they're static. The
    hook is run by the app, carries the live plan, and re-fires after compaction, which is
    when long sessions lose their task.
  - Verified: pipe-tested with startup, compact, hub-folder and empty input. Not yet seen
    firing in a real session (the WSL `claude` CLI login has expired).
  - Pilot result so far: the 2345 session wrote `tasks/ENGINE-2345-batch-promotion.md` with
    goal, deliverable, 10 Must do and 3+ Might do items, each with review cost and a
    suggested decision. Its goal (batching, two PRs) has drifted from the ledger's "done
    means" (PR #667 out for review). Ledger updated to the two-PR goal at my request.
- **2026-12-01: `/eod` is optional; the next ritual closes missed days.**
  - What: new "Close out open days" procedure in CLAUDE.md. A day is closed when its log
    entry has a `closed:` line. The first ritual on a later day (usually morning triage, or a
    check-in) closes every open day: sync, log what finished, one question ("anything not in
    a task file?"), Jira drafts for approval, then `closed: ..., catch-up by <ritual>`.
    `/eod` still works as an early close and writes `closed: ..., by /eod`.
  - Why: I don't always sign off cleanly; 11-30 ended without `/eod` on the first day.
    Task files now capture most of what EOD existed to save, so catching up later loses
    little. Rejected: a scheduled 5pm EOD with a Slack DM. Scheduled tasks only run while
    the app is open and the computer is awake (so it misses the "walked away" case it's
    for), the DM is one-way, and it still depends on answering a nag at day's end. Slack
    stays on the roadmap for check-ins away from the computer.
  - First test: 11-30's log entry is still open; the next ritual should close it.
    Result: the 12-01 triage closed 11-30 by catch-up, and the 12-02 triage closed 12-01.
- **2026-12-02: Task sessions run self-contained items in sub-sessions.**
  - What: new "Sub-sessions" section in `ledger-protocol.md`, a standing request to spin
    out Must do items that have their own result, can be briefed in a few lines, and would
    otherwise fill the parent's context (CI runs, rehearsals, investigations first).
    Decisions, reviews with me and small edits stay in the parent; quick lookups go to
    subagents. Sub-sessions read the task file but never write it, route questions through
    the parent, and don't start their own. The task file marks such items
    `→ sub-session: <title> (state)`. The hook's placement list gained "sub-session for
    one item" (no task file of its own), plus a one-line reminder.
  - Why: cleaner context in long task sessions, and an easier picture of what's running.
  - Watch: the desktop app's built-in guidance is conservative about starting sessions for
    pieces of a task. Check whether sessions start sub-sessions or only propose them, and
    whether the "questions through the parent" rule holds.
  - Result so far (2026-12-03, session list): they start them. "MSR Warlock update" started
    four (CI run readout, disk fix in its own worktree, token setup, local runs), and "RC2
    release builds" started two. "Questions through the parent" not checked yet.
- **2026-12-03: Each day's triage session starts that day's task sessions.**
  - What: `/morning-triage` runs in a new session each day, which is that day's hub
    (`/checkin` and `/eod` run there too). New step 7: for each ticket in today's plan,
    either point me to the task's current session (when it has work in flight) or start
    a fresh one in the ticket's new ledger field `where:` (a saved environment, or `WSL`
    plus a folder). The brief tells the session that it is the task's parent session. Rule
    6 now starts sessions; the ready-to-paste prompt is the fallback. The protocol says a
    triage-started session is a parent session, not a sub-session.
  - Why: the day's sessions are linked in one place, and their reports reach the hub as
    they happen instead of at the next sync. The hub's context starts clean each day.
    No more pasting prompts. Fresh sessions per day work because the task file carries
    the state.
  - Environments: WSL is a saved SSH connection named `WSL` in the app, with a saved
    environment per repo, so a Windows session can start sessions there. The app starts a
    session in another place only when I ask for it, so triage names the places and waits
    for my go-ahead.
  - Limits: only today's plan, never every open ticket (WIP and capacity). Not when the
    current session has work in flight: running sub-sessions report to it.
  - Watch (pilot from 2026-12-04): does the SessionStart hook fire in a session started
    over SSH from Windows? Does a task session started this way start its own
    sub-sessions? Are the reports in the triage session noisy? Does a fresh session lose
    anything the task file didn't carry?
- **2026-12-04: Morning triage titles its session with the date.**
  - What: `/morning-triage` now starts by renaming its session to "Morning triage
    YYYY-MM-DD" (`set_session_title`, session `self`), before step 1. Added as an
    unnumbered line so CLAUDE.md's reference to step 7 still holds.
  - Why: the app titled the 12-04 hub just "Morning triage"; with a new hub session every
    day, undated titles can't be told apart in the session list.
