#!/bin/bash
# PreToolUse hook: recommend companion plugins based on project type.
#
# Scans JSON files in the recommendations/ directory. Each file describes
# a plugin to recommend: how to detect the project type (a file + grep
# pattern) and the plugin name. The hook reads no Claude Code settings, so it
# can't tell whether a plugin is installed; the message asks Claude to skip a
# plugin whose skills are already available.
#
# To add a new recommendation, drop a JSON file in recommendations/ with:
#   {
#     "plugin":      "plugin-name",
#     "detect":      { "file": "Gemfile", "pattern": "^\\s*gem\\s+.rails." },
#     "marketplace": "OrgName/repo-name",   (GitHub owner/repo)
#     "description": "What the plugin provides."
#   }
#
# The "detect" field can be a single object or an array of objects (OR logic).
# Each object supports "file" (exact path), "files" (shell glob for content
# search — greps inside every matching file for "pattern"), or "dir" with
# "include" (recursive search of every file under dir matching a
# space-separated list of filename globs). Recursive searches run only in a
# Git work tree. Precedence is file, files, dir:
#   "detect": [
#     { "file": "pubspec.yaml", "pattern": "." },
#     { "files": "docs/plan/*.md", "pattern": "flutter|dart" },
#     { "dir": "android/app/src/main", "include": "*.kt *.java", "pattern": "MethodChannel" }
#   ]
#
# All matching recommendations are collected and emitted together in a
# single message. A per-project temp marker (/tmp/wingspan-recommend-plugins-
# <hash>) ensures recommendations are emitted at most once per session.
# Without it, the hook would inject the same context on every matched tool
# call.

INPUT=$(cat)

# Skip if we already ran recommendations for this project in this session.
PROJECT_HASH=$(echo "$PWD" | shasum | cut -d' ' -f1)
MARKER="/tmp/wingspan-recommend-plugins-$PROJECT_HASH"

if [[ -f "$MARKER" ]]; then
  exit 0
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
RECOMMENDATIONS_DIR="$SCRIPT_DIR/recommendations"

if [[ ! -d "$RECOMMENDATIONS_DIR" ]]; then
  exit 0
fi

# Evaluate each recommendation file and collect all matches.
RECOMMENDATIONS=()

for rec_file in "$RECOMMENDATIONS_DIR"/*.json; do
  [[ -f "$rec_file" ]] || continue

  plugin=$(jq -r '.plugin' "$rec_file")
  marketplace=$(jq -r '.marketplace' "$rec_file")
  description=$(jq -r '.description' "$rec_file")

  # Project type detection — supports single object or array of objects (OR logic).
  # Each object can use "file" (exact path), "files" (shell glob pattern), or
  # "dir" with "include" (recursive search).
  detect_type=$(jq -r '.detect | type' "$rec_file")
  if [[ "$detect_type" == "array" ]]; then
    detect_entries=$(jq -c '.detect[]' "$rec_file")
  else
    detect_entries=$(jq -c '.detect' "$rec_file")
  fi

  matched=false
  while IFS= read -r entry; do
    entry_file=$(echo "$entry" | jq -r '.file // empty')
    entry_files=$(echo "$entry" | jq -r '.files // empty')
    entry_dir=$(echo "$entry" | jq -r '.dir // empty')
    entry_include=$(echo "$entry" | jq -r '.include // empty')
    entry_pattern=$(echo "$entry" | jq -r '.pattern')

    if [[ -n "$entry_file" ]]; then
      # Exact file detection
      if [[ -f "$entry_file" ]] && grep -qiE "$entry_pattern" "$entry_file" 2>/dev/null; then
        matched=true
        break
      fi
    elif [[ -n "$entry_files" ]]; then
      # Content search — grep inside files matching the glob pattern
      for gf in $entry_files; do
        if [[ -f "$gf" ]] && grep -qiE "$entry_pattern" "$gf" 2>/dev/null; then
          matched=true
          break 2
        fi
      done
    elif [[ -n "$entry_dir" ]]; then
      read -r -a include_globs <<< "$entry_include"
      [[ -d "$entry_dir" && ${#include_globs[@]} -gt 0 ]] || continue
      [[ "$(git rev-parse --is-inside-work-tree 2>/dev/null)" == true ]] || continue

      # Search from the project directory so Git skips directory symlinks,
      # including a symlink named by "dir". Only "include" supplies globs.
      dir_pathspec=$(printf '%s' "$entry_dir" | sed 's/[][?*]/[&]/g; s/\\/\\\\/g')
      pathspecs=()
      for include_glob in "${include_globs[@]}"; do
        pathspecs+=(":(glob)$dir_pathspec/**/$include_glob")
      done
      if git grep -qiE --untracked -e "$entry_pattern" -- "${pathspecs[@]}" 2>/dev/null; then
        matched=true
        break
      fi
    fi
  done <<< "$detect_entries"

  if [[ "$matched" != "true" ]]; then
    continue
  fi

  # Collect recommendation
  RECOMMENDATIONS+=("The '${plugin}' Claude Code plugin fits this project. It provides: ${description} If its skills are already available to you, the plugin is installed: say nothing about it. Otherwise, recommend the user install it by first adding the marketplace with: /plugin marketplace add ${marketplace} — then installing via: /plugin install ${plugin}")
done

# Emit all recommendations in a single message, then set the marker.
if [[ ${#RECOMMENDATIONS[@]} -gt 0 ]]; then
  touch "$MARKER"
  newline=$'\n'
  message=""
  for rec in "${RECOMMENDATIONS[@]}"; do
    if [[ -n "$message" ]]; then
      message="$message${newline}${newline}$rec"
    else
      message="$rec"
    fi
  done

  jq -n \
    --arg ctx "$message" \
    '{
      hookSpecificOutput: {
        hookEventName: "PreToolUse",
        additionalContext: $ctx
      }
    }'
fi
