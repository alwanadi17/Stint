#!/bin/sh
# Stint SessionStart hook: remind the main session that it is the Orchestrator,
# and show where the plan stands. Its output becomes session context.
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
[ -f PLAN.md ] || exit 0

echo "Stint: you are the Orchestrator — see .agents/roles/orchestrator.md. Pick a scale (Talk/Small/Bulk/Large) before each job."
if grep -q '\[PROJECT NAME\]' .agents/PROJECT.md 2>/dev/null; then
  echo "First run: .agents/PROJECT.md is still a template. Set it up with the human first (\"First run\" in orchestrator.md), unless this is the Stint template repo itself."
fi

tasks=$(awk '
  /<!--/ { c = 1 }
  c      { if (/-->/) c = 0; next }
  /^## Checklist/ { f = 1; next }
  /^## /          { f = 0 }
  f && /^- \[/
' PLAN.md)
if [ -n "$tasks" ]; then
  echo "PLAN.md checklist:"
  echo "$tasks"
  sprint=$(grep -m1 '^Sprint:' PLAN.md)
  [ -n "$sprint" ] && echo "$sprint"
fi
exit 0
