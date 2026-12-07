#!/usr/bin/env bash
# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

#!/usr/bin/env bash
# scripts/smoke-commands.sh
# Run before merging changes to .claude/commands/
# Requires: claude CLI, ANTHROPIC_API_KEY, INFRACOST_API_KEY

set -euo pipefail

FIXTURE="tests/fixtures/sample-module"
PASS=0
FAIL=0

run_smoke() {
  local cmd="$1"
  local expected_pattern="$2"
  local description="$3"

  echo "Testing: $description"

  output=$(cd "$FIXTURE" && \
    echo "/$cmd" | claude --print 2>&1 || true)

  if echo "$output" | grep -q "$expected_pattern"; then
    echo "  ✓ PASS: found '$expected_pattern'"
    ((PASS++))
  else
    echo "  ✗ FAIL: expected '$expected_pattern' in output"
    echo "  Output preview: $(echo "$output" | head -5)"
    ((FAIL++))
  fi
}

# Verify cost-check produces a cost table
run_smoke "cost-check" "| Resource" "cost-check produces table headers"

# Verify module-review produces a findings table
run_smoke "module-review" "| Issue" "module-review produces findings table"

# Verify drift-check requires an argument (should reference \$1)
if grep -q '\$1' .claude/commands/drift-check.md; then
  echo "  ✓ PASS: drift-check uses positional argument"
  ((PASS++))
else
  echo "  ✗ FAIL: drift-check missing \$1 argument reference"
  ((FAIL++))
fi

echo ""
echo "Results: $PASS passed, $FAIL failed"
[[ $FAIL -eq 0 ]] || exit 1
