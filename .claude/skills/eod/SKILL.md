---
name: eod
description: Optional end-of-day close for my work ledger. Use when I run /eod, say I'm wrapping up or done for the day, or ask to close out the day. Logs what finished, drafts Jira updates for my approval, and sets tomorrow's first action. If I skip it, the next ritual closes the day instead.
---

# End of day (optional)

Follow the rules in this folder's CLAUDE.md. This is the early version of "Close out open
days": if I skip it, the next ritual catches up, so never treat a skipped `/eod` as a lapse.

1. **Read** `ledger.md` and today's daily log. If an earlier day is also still open, close
   it in the same pass (CLAUDE.md, "Close out open days"). Run "Sync from sessions".
2. **Ask** what finished or moved today, if I haven't said and the task files don't
   already show it. Count partial progress too.
3. **Update the ledger:** checklists, next actions, last real activity, and
   ledger-status changes (e.g. → `waiting` once a PR is out for review).
4. **Draft Jira updates** for tickets that moved: short status comments and any obvious
   transitions. Show them all together, then apply only the ones I approve. Skip this
   step if nothing moved or Jira isn't reachable.
5. **Tomorrow's first action:** propose one specific, small first step (ideally startable
   in 10 minutes on any capacity level) and confirm it with me.
6. **Log** today's entry: finished items, Jira updates applied, tomorrow's first action,
   and `closed: <date time>, by /eod`.
   If a pattern shows up across recent days (same ticket stalled three days running,
   capacity mostly foggy), mention it in one line.

Close briefly. Acknowledge what got done; don't dwell on what didn't.
