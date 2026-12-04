#!/usr/bin/env bash
# SessionStart hook for WSL Claude Code sessions.
# Puts the current work plan (open task files, in-progress ledger tickets) into the
# session's context and asks the session to place itself before doing any work.
# Installed from ~/.claude/settings.json in WSL. Source of truth: the work folder.
# Rules for sessions: ledger-protocol.md. Must never fail a session: exits 0 on any problem.

WORK=/mnt/c/Users/derny/work

input=$(cat 2>/dev/null || true)
src=$(printf '%s' "$input" | jq -r '.source // "startup"' 2>/dev/null) || src=startup
cwd=$(printf '%s' "$input" | jq -r '.cwd // ""' 2>/dev/null) || cwd=""

# The hub (the work folder itself) follows its own CLAUDE.md.
case "$cwd" in "$WORK" | "$WORK"/*) exit 0 ;; esac
[ -r "$WORK/ledger.md" ] || exit 0

field() { # field <name> <file>: first "name: value" line, value only
  awk -v k="$1" 'index($0, k ": ") == 1 { print substr($0, length(k) + 3); exit }' "$2" | tr -d '\r'
}

tasks=""
for f in "$WORK"/tasks/*.md; do
  [ -e "$f" ] || continue
  state=$(field state "$f")
  case "$state" in done*) continue ;; esac
  tasks+="- tasks/$(basename "$f") [${state:-?}] $(field ticket "$f"): $(field goal "$f") (updated $(field updated "$f"))"$'\n'
done
[ -n "$tasks" ] || tasks="- (none)"$'\n'

tickets=$(tr -d '\r' < "$WORK/ledger.md" | awk '
  function flush() { if (h != "") print "- " h (st != "" ? " [" st "]" : "") (na != "" ? " | next: " na : "") }
  /^## / { if (insec) flush(); insec = ($0 ~ /^## In progress/); h = ""; next }
  !insec { next }
  /^### / { flush(); h = substr($0, 5); st = ""; na = ""; next }
  /^- ledger-status:/ { st = $0; sub(/^- ledger-status: */, "", st); st = substr(st, 1, 60) }
  /^- next action:/ { na = $0; sub(/^- next action: */, "", na); if (length(na) > 160) na = substr(na, 1, 157) "..." }
  END { if (insec) flush() }
')
[ -n "$tickets" ] || tickets="- (none)"

case "$src" in
  compact) lead="Context was just compacted. If this session has an open task, re-read its task file now, before continuing. If it has none yet, place it first:" ;;
  resume) lead="Session resumed. If this session has an open task, re-read its task file before continuing. If it has none yet, place it first:" ;;
  *) lead="Before doing any work in this session, place it in one line:" ;;
esac

ctx="WORK PLAN (injected by a SessionStart hook from $WORK; rules in $WORK/ledger-protocol.md)

$lead
- it continues an open task listed below (name the file), or
- it starts a new task: state the goal, the deliverable and the ticket, confirm them with me, then create the task file, or
- it is a sub-session for one item of an open task (your brief names the task file and the item): no task file of your own, report back to the parent session, or
- it is a side question with no deliverable (say so; no task file).
In a task, work self-contained Must do items in sub-sessions (see \"Sub-sessions\" in the protocol).

Open and parked tasks:
${tasks}
In-progress tickets (ledger.md, read-only for you):
${tickets}"

jq -n --arg ctx "$ctx" '{hookSpecificOutput: {hookEventName: "SessionStart", additionalContext: $ctx}}' 2>/dev/null || printf '%s\n' "$ctx"
exit 0
