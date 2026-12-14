#!/usr/bin/env bash
# Keeps the Polaris skill thin. The connector's own instructions and tool
# descriptions are the contract and change at every server deploy; a copy of
# them here goes stale on each member's machine. So the skill may name no
# tool, parameter or step. Needs nothing but bash and grep.
set -euo pipefail

skill="$(dirname "$0")/../plugins/polaris/skills/polaris/SKILL.md"
max_lines=40
failed=0

lines=$(wc -l < "$skill" | tr -d ' ')
if [ "$lines" -gt "$max_lines" ]; then
  echo "SKILL.md has $lines lines; the budget is $max_lines."
  failed=1
fi

# A tool name (snake_case), anywhere, or any identifier in backticks
# (a camelCase parameter, a field of a result).
if grep -nE '(^|[^A-Za-z0-9_])[a-z][a-z0-9]*(_[a-z0-9]+)+($|[^A-Za-z0-9_])|`[^` ]+`' "$skill"; then
  echo "SKILL.md names a tool, parameter or field (lines above)."
  failed=1
fi

if [ "$failed" -ne 0 ]; then
  echo "Put guidance for agents in the server (lib/mcp/orbit in talentpluto/webapp), not here. See MAINTAINING.md."
  exit 1
fi
echo "SKILL.md is thin: $lines lines, no tool or parameter names."
