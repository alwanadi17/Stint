#!/bin/sh
# HADP SessionStart hook: remind the main session that it is the Orchestrator,
# and show where the plan stands. Its output becomes session context.
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
[ -f PLAN.md ] || exit 0

echo "HADP: you are the Orchestrator — see .agents/roles/orchestrator.md. PLAN.md checklist:"
tasks=$(awk '
  /<!--/ { c = 1 }
  c      { if (/-->/) c = 0; next }
  /^## Checklist/ { f = 1; next }
  /^## /          { f = 0 }
  f && /^- \[/
' PLAN.md)
if [ -n "$tasks" ]; then
  echo "$tasks"
  sprint=$(grep -m1 '^Sprint:' PLAN.md)
  [ -n "$sprint" ] && echo "$sprint"
else
  echo "(no tasks yet)"
fi
exit 0
