#!/usr/bin/env bash
# Inventory the diff between a base branch and a source branch.
#
# Usage: split-inventory.sh <base-branch> <source-branch>
#
# Outputs KEY=value summary lines, then two sections.
#
# FILES — one tab-separated record per file the source branch changes:
#
#   <path>\t<added>\t<deleted>\t<generated|source>
#
# Files are classified as generated when the repository marks them
# linguist-generated, or when they match a common lockfile or codegen
# pattern. Generated lines are excluded from the meaningful totals so
# size targets reflect what a reviewer actually reads.
#
# BASE_TOUCHED — one path per line, for files the base branch changed after
# the fork point that the source branch also changes. These are the files
# where the split will need a rebase, and where building a branch from the
# wrong root would silently revert the base's work.
#
# Everything is measured from the merge base, which is what the source
# branch actually changed. Measuring from the base tip would attribute the
# base's own commits to the branch under review.

set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "ERROR: usage: split-inventory.sh <base-branch> <source-branch>" >&2
  exit 1
fi

BASE="$1"
SOURCE="$2"

for ref in "$BASE" "$SOURCE"; do
  if ! git rev-parse --verify "$ref" &>/dev/null; then
    echo "ERROR: ref not found: $ref" >&2
    exit 1
  fi
done

if ! MERGE_BASE="$(git merge-base "$BASE" "$SOURCE" 2>/dev/null)"; then
  echo "ERROR: no common ancestor between $BASE and $SOURCE" >&2
  exit 1
fi

is_generated() {
  local path="$1"

  local attr
  attr="$(git check-attr linguist-generated -- "$path" 2>/dev/null | sed 's/.*: //')"
  if [[ "$attr" == "set" || "$attr" == "true" ]]; then
    return 0
  fi

  case "$(basename "$path")" in
    package-lock.json | yarn.lock | pnpm-lock.yaml | Gemfile.lock | \
      Cargo.lock | poetry.lock | composer.lock | go.sum | pubspec.lock | \
      Package.resolved | uv.lock)
      return 0
      ;;
  esac

  # No */migrations/* here on purpose. Rails, Django and Laravel migrations
  # are hand-written and are exactly the kind of change a reviewer must read.
  # Counting a file as source when it turns out to be generated only splits
  # more finely than needed; the reverse hides real review surface.
  case "$path" in
    *.g.dart | *.freezed.dart | *.gen.dart | *.mocks.dart | *.pb.go | \
      *_pb2.py | *.generated.* | *.designer.cs | *.snap | *generated/* | \
      */__generated__/*)
      return 0
      ;;
  esac

  return 1
}

total_files=0
meaningful=0
generated=0
records=""
source_paths=$'\n'

# `git diff -z --numstat` emits "<added>\t<deleted>\t<path>\0" per file, and
# "<added>\t<deleted>\t\0<old>\0<new>\0" for a rename. The -z form is what
# makes this safe: the plain form renders a rename as "dir/{old => new}",
# which is not a path, and quotes any path with non-ASCII bytes in it.
while IFS= read -r -d '' chunk; do
  added="${chunk%%$'\t'*}"
  rest="${chunk#*$'\t'}"
  deleted="${rest%%$'\t'*}"
  path="${rest#*$'\t'}"

  # An empty third field means the next two NUL-terminated tokens are the
  # old and new paths of a rename. The new path is the one that lands.
  if [[ -z "$path" ]]; then
    IFS= read -r -d '' _old_path || break
    IFS= read -r -d '' path || break
  fi

  [[ -z "$path" ]] && continue

  # Binary files report "-" instead of a line count.
  [[ "$added" == "-" ]] && added=0
  [[ "$deleted" == "-" ]] && deleted=0

  total_files=$((total_files + 1))
  churn=$((added + deleted))
  source_paths+="${path}"$'\n'

  if is_generated "$path"; then
    generated=$((generated + churn))
    records+="${path}	${added}	${deleted}	generated"$'\n'
  else
    meaningful=$((meaningful + churn))
    records+="${path}	${added}	${deleted}	source"$'\n'
  fi
done < <(git diff -z --numstat "$MERGE_BASE" "$SOURCE")

# Files the base moved on after the fork that this branch also changes.
base_touched=""
base_touched_count=0
while IFS= read -r -d '' path; do
  [[ -z "$path" ]] && continue
  if [[ "$source_paths" == *$'\n'"$path"$'\n'* ]]; then
    base_touched+="${path}"$'\n'
    base_touched_count=$((base_touched_count + 1))
  fi
done < <(git diff -z --name-only "$MERGE_BASE" "$BASE")

commits="$(git rev-list --count "$MERGE_BASE".."$SOURCE")"
base_ahead="$(git rev-list --count "$MERGE_BASE".."$BASE")"

echo "BASE=${BASE}"
echo "SOURCE=${SOURCE}"
echo "MERGE_BASE=${MERGE_BASE}"
echo "COMMITS=${commits}"
echo "BASE_AHEAD=${base_ahead}"
echo "TOTAL_FILES=${total_files}"
echo "MEANINGFUL_LINES=${meaningful}"
echo "GENERATED_LINES=${generated}"
echo "BASE_TOUCHED_FILES=${base_touched_count}"
echo "FILES"
printf '%s' "$records"
echo "BASE_TOUCHED"
printf '%s' "$base_touched"
