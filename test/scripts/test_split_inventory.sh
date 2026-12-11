#!/bin/bash
# Tests for plugin/skills/split-pr/scripts/split-inventory.sh.
#
# Usage: bash test/scripts/test_split_inventory.sh
#
# Two questions: does it measure the right range, and does it classify each
# file correctly? Every size decision the /split-pr skill makes rests on
# MEANINGFUL_LINES, so a file classified wrongly or a range measured from the
# wrong commit changes the shape of the whole split.
#
# Each test builds a throwaway repository with a real fork, so the merge-base
# behaviour is exercised rather than assumed.

set -uo pipefail

SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../plugin/skills/split-pr/scripts" && pwd)/split-inventory.sh"

PASS=0
FAIL=0
TEST_DIR=""

# ---------------------------------------------------------------------------
# Harness
# ---------------------------------------------------------------------------

pass() {
  PASS=$((PASS + 1))
  echo "  ✓ $1"
}

fail() {
  FAIL=$((FAIL + 1))
  echo "  ✗ $1"
  [[ $# -gt 1 ]] && echo "      $2"
}

assert_eq() {
  local actual="$1" expected="$2" msg="$3"
  if [[ "$actual" == "$expected" ]]; then
    pass "$msg"
  else
    fail "$msg" "expected [$expected], got [$actual]"
  fi
}

assert_contains() {
  local haystack="$1" needle="$2" msg="$3"
  if [[ "$haystack" == *"$needle"* ]]; then
    pass "$msg"
  else
    fail "$msg" "missing [$needle]"
  fi
}

assert_not_contains() {
  local haystack="$1" needle="$2" msg="$3"
  if [[ "$haystack" != *"$needle"* ]]; then
    pass "$msg"
  else
    fail "$msg" "unexpectedly present [$needle]"
  fi
}

# A KEY=value summary line.
value_of() {
  printf '%s\n' "$1" | sed -n "s/^$2=//p"
}

# The classification column for one path in the FILES section.
class_of() {
  printf '%s\n' "$1" | awk -F'\t' -v p="$2" '$1 == p { print $4 }'
}

# The BASE_TOUCHED section, one path per line.
base_touched_of() {
  printf '%s\n' "$1" | awk '/^BASE_TOUCHED$/ { seen = 1; next } seen'
}

setup() {
  TEST_DIR="$(mktemp -d)"
  cd "$TEST_DIR" || exit 1
  git init -q .
  git symbolic-ref HEAD refs/heads/main
  git config user.email test@example.com
  git config user.name "Test"
  git config commit.gpgsign false
}

teardown() {
  cd / || true
  [[ -n "$TEST_DIR" ]] && rm -rf "$TEST_DIR"
  TEST_DIR=""
}

commit_all() {
  git add -A
  git commit -qm "$1"
}

# n lines of filler, so line counts are predictable.
lines() {
  local n="$1"
  local i
  for ((i = 1; i <= n; i++)); do echo "line $i"; done
}

# ---------------------------------------------------------------------------
# Tests
# ---------------------------------------------------------------------------

test_classifies_generated_and_source() {
  echo "test: lockfiles, codegen patterns and linguist-generated are excluded from sizing"
  setup
  echo "placeholder" > README.md
  commit_all base
  git checkout -qb feature
  mkdir -p lib
  lines 10 > lib/widget.dart
  lines 20 > lib/widget.g.dart
  lines 30 > package-lock.json
  lines 40 > lib/api.pb.go
  commit_all "generated and source"

  local out
  out="$("$SCRIPT" main feature)"

  assert_eq "$(class_of "$out" "lib/widget.dart")" "source" "hand-written Dart is source"
  assert_eq "$(class_of "$out" "lib/widget.g.dart")" "generated" ".g.dart is generated"
  assert_eq "$(class_of "$out" "package-lock.json")" "generated" "package-lock.json is generated"
  assert_eq "$(class_of "$out" "lib/api.pb.go")" "generated" ".pb.go is generated"
  assert_eq "$(value_of "$out" MEANINGFUL_LINES)" "10" "only the hand-written file counts"
  assert_eq "$(value_of "$out" GENERATED_LINES)" "90" "generated lines are totalled separately"
  teardown
}

test_linguist_generated_attribute() {
  echo "test: a .gitattributes linguist-generated mark overrides the filename"
  setup
  echo "schema.sql linguist-generated=true" > .gitattributes
  echo "placeholder" > README.md
  commit_all base
  git checkout -qb feature
  lines 25 > schema.sql
  lines 5 > app.sql
  commit_all "sql"

  local out
  out="$("$SCRIPT" main feature)"
  assert_eq "$(class_of "$out" "schema.sql")" "generated" "marked file is generated"
  assert_eq "$(class_of "$out" "app.sql")" "source" "unmarked file of the same type is source"
  assert_eq "$(value_of "$out" MEANINGFUL_LINES)" "5" "marked file is kept out of the total"
  teardown
}

test_migrations_are_source() {
  echo "test: migrations are source, not generated"
  setup
  echo "placeholder" > README.md
  commit_all base
  git checkout -qb feature
  mkdir -p db/migrations
  lines 60 > db/migrations/20260101_add_users.rb
  commit_all migration

  local out
  out="$("$SCRIPT" main feature)"
  assert_eq "$(class_of "$out" "db/migrations/20260101_add_users.rb")" "source" \
    "a hand-written migration counts toward review size"
  assert_eq "$(value_of "$out" MEANINGFUL_LINES)" "60" "its lines are meaningful"
  teardown
}

test_rename_reports_the_new_path() {
  echo "test: a rename reports the new path, not git's 'old => new' rendering"
  setup
  mkdir -p src
  lines 40 > src/old_name.js
  commit_all base
  git checkout -qb feature
  git mv src/old_name.js src/new_name.js
  echo "added line" >> src/new_name.js
  commit_all rename

  local out
  out="$("$SCRIPT" main feature)"
  assert_eq "$(class_of "$out" "src/new_name.js")" "source" "the new path appears as a record"
  assert_not_contains "$out" "=>" "no rename arrow leaks into the path column"
  assert_not_contains "$out" "{" "no brace rendering leaks into the path column"
  teardown
}

test_unusual_paths() {
  echo "test: non-ASCII and spaced paths are reported raw, not quoted or escaped"
  setup
  mkdir -p src
  echo "placeholder" > README.md
  commit_all base
  git checkout -qb feature
  lines 3 > "src/café.js"
  lines 3 > "src/file with spaces.js"
  commit_all "unusual names"

  local out
  out="$("$SCRIPT" main feature)"
  assert_eq "$(class_of "$out" "src/café.js")" "source" "non-ASCII path is reported unquoted"
  assert_eq "$(class_of "$out" "src/file with spaces.js")" "source" "spaces survive the tab split"
  assert_not_contains "$out" '\303' "no octal escaping in the path column"
  teardown
}

test_binary_files() {
  echo "test: a binary file is counted as a file without breaking the line arithmetic"
  setup
  echo "placeholder" > README.md
  commit_all base
  git checkout -qb feature
  printf '\x00\x01\x02\x03binary' > logo.png
  lines 7 > app.js
  commit_all binary

  local out
  out="$("$SCRIPT" main feature)"
  assert_eq "$(value_of "$out" TOTAL_FILES)" "2" "the binary file is counted"
  assert_eq "$(value_of "$out" MEANINGFUL_LINES)" "7" "it contributes no lines"
  teardown
}

test_measures_from_the_merge_base() {
  echo "test: commits the base gained after the fork are not attributed to the branch"
  setup
  lines 5 > shared.txt
  commit_all base
  git checkout -qb feature
  lines 12 > feature.txt
  commit_all "feature work"
  git checkout -q main
  lines 500 > base_only.txt
  commit_all "large unrelated base work"

  local out
  out="$("$SCRIPT" main feature)"
  assert_eq "$(value_of "$out" MEANINGFUL_LINES)" "12" "only the branch's own lines are measured"
  assert_eq "$(value_of "$out" TOTAL_FILES)" "1" "the base's file is not in the branch's inventory"
  assert_eq "$(value_of "$out" COMMITS)" "1" "commit count is from the fork point"
  assert_eq "$(value_of "$out" BASE_AHEAD)" "1" "the base's own commit is reported separately"
  teardown
}

test_base_touched_overlap() {
  echo "test: files changed on both sides since the fork are reported as BASE_TOUCHED"
  setup
  lines 5 > shared.txt
  lines 5 > untouched.txt
  commit_all base
  git checkout -qb feature
  echo "feature change" >> shared.txt
  echo "feature change" >> untouched.txt
  commit_all "feature work"
  git checkout -q main
  echo "base hotfix" >> shared.txt
  commit_all "base hotfix"

  local out touched
  out="$("$SCRIPT" main feature)"
  touched="$(base_touched_of "$out")"
  assert_eq "$(value_of "$out" BASE_TOUCHED_FILES)" "1" "one overlapping file is reported"
  assert_contains "$touched" "shared.txt" "the contested file is named"
  assert_not_contains "$touched" "untouched.txt" "a file only the branch changed is not listed"
  teardown
}

test_base_touched_empty_when_no_overlap() {
  echo "test: a base that moved on other files reports no overlap"
  setup
  lines 5 > a.txt
  lines 5 > b.txt
  commit_all base
  git checkout -qb feature
  echo "x" >> a.txt
  commit_all "feature work"
  git checkout -q main
  echo "y" >> b.txt
  commit_all "base work elsewhere"

  local out
  out="$("$SCRIPT" main feature)"
  assert_eq "$(value_of "$out" BASE_TOUCHED_FILES)" "0" "no contested files"
  assert_eq "$(base_touched_of "$out")" "" "the BASE_TOUCHED section is empty"
  teardown
}

test_bad_arguments() {
  echo "test: bad input fails loudly instead of reporting an empty diff"
  setup
  echo "placeholder" > README.md
  commit_all base

  local out status
  out="$("$SCRIPT" main no-such-branch 2>&1)"
  status=$?
  assert_eq "$status" "1" "an unknown ref exits non-zero"
  assert_contains "$out" "ref not found" "and says which ref"

  out="$("$SCRIPT" main 2>&1)"
  status=$?
  assert_eq "$status" "1" "a missing argument exits non-zero"
  assert_contains "$out" "usage" "and prints usage"
  teardown
}

# ---------------------------------------------------------------------------
# Run
# ---------------------------------------------------------------------------

test_classifies_generated_and_source
echo ""
test_linguist_generated_attribute
echo ""
test_migrations_are_source
echo ""
test_rename_reports_the_new_path
echo ""
test_unusual_paths
echo ""
test_binary_files
echo ""
test_measures_from_the_merge_base
echo ""
test_base_touched_overlap
echo ""
test_base_touched_empty_when_no_overlap
echo ""
test_bad_arguments
echo ""

echo "=== Results: $PASS passed, $FAIL failed ==="
[[ $FAIL -gt 0 ]] && exit 1
exit 0
