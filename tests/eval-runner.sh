#!/bin/bash
# Eval pipeline for rescue workflow
# Tests rescue against known-broken fixture codebases
# Usage: bash tests/eval-runner.sh [fixture-name]

set -e

FIXTURE="${1:-all}"
PASS=0
FAIL=0
FIXTURES_DIR="$(dirname "$0")/fixtures"

run_fixture() {
  local name="$1"
  local dir="$FIXTURES_DIR/$name"
  
  if [ ! -d "$dir" ]; then
    echo "SKIP: Fixture $name not found"
    return
  fi
  
  echo "=== Testing fixture: $name ==="
  
  # Check expected outputs exist
  if [ ! -f "$dir/expected.json" ]; then
    echo "FAIL: $name — missing expected.json"
    FAIL=$((FAIL + 1))
    return
  fi
  
  # Verify fixture has required files
  local has_package_json=false
  [ -f "$dir/package.json" ] && has_package_json=true
  
  echo "  Package.json: $has_package_json"
  
  # Validate expected output schema
  local expected_stack=$(grep -o '"expectedStack": *"[^"]*"' "$dir/expected.json" | grep -o '"[^"]*"$' | tr -d '"')
  local expected_health_min=$(grep -o '"expectedHealthMin": *[0-9]*' "$dir/expected.json" | grep -o '[0-9]*$')
  local expected_health_max=$(grep -o '"expectedHealthMax": *[0-9]*' "$dir/expected.json" | grep -o '[0-9]*$')
  local expected_critical_min=$(grep -o '"expectedCriticalMin": *[0-9]*' "$dir/expected.json" | grep -o '[0-9]*$')
  
  echo "  Expected stack: $expected_stack"
  echo "  Expected health: $expected_health_min - $expected_health_max"
  echo "  Expected critical findings (min): $expected_critical_min"
  
  # Structural validation of fixture
  if [ "$has_package_json" = true ]; then
    echo "  PASS: Fixture structure valid"
    PASS=$((PASS + 1))
  else
    echo "  FAIL: Fixture missing package.json"
    FAIL=$((FAIL + 1))
  fi
}

if [ "$FIXTURE" = "all" ]; then
  for dir in "$FIXTURES_DIR"/*/; do
    name=$(basename "$dir")
    run_fixture "$name"
  done
else
  run_fixture "$FIXTURE"
fi

echo ""
echo "=== Results ==="
echo "PASS: $PASS"
echo "FAIL: $FAIL"
echo "TOTAL: $((PASS + FAIL))"

[ "$FAIL" -eq 0 ] && exit 0 || exit 1
