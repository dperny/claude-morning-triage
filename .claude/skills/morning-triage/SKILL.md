---
name: morning-triage
description: Start-of-day triage for my work ledger. Use when I run /morning-triage, say good morning, ask what to work on today, or want to plan my day. Checks my capacity, syncs ledger.md with my open-sprint Jira tickets, proposes what to finish first, and starts today's task sessions.
---

# Morning triage

Follow the rules in this folder's CLAUDE.md. Keep the whole exchange short.

**Title first.** Before step 1, rename this session to "Morning triage YYYY-MM-DD" with
today's date (`set_session_title`, session `self`), so each day's hub can be told apart in
the session list. If the rename fails, say so in one line and carry on.

1. **Capacity.** If I haven't said, ask one question: sharp, normal, or foggy today?
   Then wait for the answer.
2. **Read** `ledger.md`, including yesterday's daily log and any "tomorrow's first action".
   If an earlier day is still open (no `closed:` line), run "Close out open days"
   (CLAUDE.md) first; it includes the sync. Otherwise run "Sync from sessions" to pick up
   task files changed since the last sync and any tasks that have gone quiet.
3. **Sync with Jira** using the scope query in CLAUDE.md.
   - New ticket not in the ledger → add an entry with `?` fields and point it out.
   - Ledger ticket no longer returned (done or moved out of sprint) → tell me, and ask
     before removing its entry.
   - Status changes → update the "Jira:" line.
   - If Jira isn't reachable, say so in one line and continue from the ledger alone.
4. **Check WIP.** Count tickets whose ledger-status isn't `waiting` or `parked`. If over
   the limit, say so and suggest which to finish, hand off, or park.
5. **Propose today's plan:**
   - 1–2 tickets to *finish or move to waiting* today, matched to my capacity
     (see CLAUDE.md rule 2). Start with yesterday's "first action" if there was one.
   - For each, the next concrete action, sized so it can be started in the next 10 minutes.
   - Any `stalled-on-review` items with their "what-needs-checking", and whether today's
     capacity suits them. If not, say "not today" plainly and without guilt.
   - Anything with a deadline in the next few days.
6. **Confirm** the plan with me, then add today's entry to the daily log:
   capacity, planned focus, and a blank "finished" line.
7. **Start today's task sessions.** This session is today's hub: it starts the sessions
   for today's plan and gets their reports. Only tickets in today's plan, never every open
   one.
   - **Work in flight → no new session.** If the task's current session is working or
     waiting on me, or its task file shows a sub-session `running` or `waiting on me`,
     link me to that session with the next action to give it.
   - **Otherwise, a fresh session** in the ticket's `where:` place (ledger). The task file
     carries the state, so a clean context each day is fine. Check the place against
     `list_start_targets`. Name each session and its place in one message and start them
     when I say so: the app starts sessions in another place only when I ask. A ticket
     with no `where:`: ask me, then record it in the ledger.
   - **Start** with `start_session`: initiation `user_asked`, context `fresh`, the saved
     environment as `preset`, or host `WSL` plus `cwd` for a folder; `use_worktree`
     false when `where:` is an existing worktree.
   - **Brief:** "This session continues the task in
     `/mnt/c/Users/derny/work/tasks/<file>` as its parent session, not a sub-session."
     Then today's next action and capacity. With no open task file: the ticket, its "done
     means", and "confirm a goal and deliverable with me first".
   - If a start fails, give me a ready-to-paste prompt instead (CLAUDE.md rule 6).
   - **When a session reports back here,** tell me in one line only if it waits on me.
     Ledger updates wait for the next ritual's sync.

Output: a short plan, not a report. No more than about 12 lines before the confirmation question.
