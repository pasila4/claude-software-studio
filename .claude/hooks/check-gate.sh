#!/usr/bin/env bash
# PreToolUse hook: enforces studio planning gate before application code writes.
# Allows writes inside docs/ (except docs/prds/ and docs/tickets/) prior to sign-off.
# Blocks writes outside docs/ (and PRDs/tickets) until SIGNED_OFF: true in docs/STUDIO_STATE.md.

set -euo pipefail

INPUT="$(cat || true)"
PROJECT_ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
STATE_FILE="${PROJECT_ROOT}/docs/STUDIO_STATE.md"

extract_target_path() {
  local payload="$1"
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$payload" | jq -r '.tool_input.file_path // .tool_input.notebook_path // .tool_input.path // empty' 2>/dev/null || true
    return
  fi

  if command -v python3 >/dev/null 2>&1; then
    printf '%s' "$payload" | python3 -c '
import json, sys
try:
    data = json.load(sys.stdin)
except Exception:
    sys.exit(0)
ti = data.get("tool_input") or {}
print(ti.get("file_path") or ti.get("notebook_path") or ti.get("path") or "")
' 2>/dev/null || true
    return
  fi

  # POSIX fallback if neither jq nor python3 is installed
  printf '%s' "$payload" | sed -nE 's/.*"file_path"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' | head -n 1
}

normalize_rel_path() {
  local target="$1"
  local root="$2"
  if command -v python3 >/dev/null 2>&1; then
    python3 -c '
import os, sys
root = os.path.realpath(sys.argv[1])
raw = sys.argv[2]
target = os.path.realpath(raw if os.path.isabs(raw) else os.path.join(root, raw))
try:
    rel = os.path.relpath(target, root)
except ValueError:
    rel = target
print(rel.replace(os.sep, "/"))
' "$root" "$target" 2>/dev/null && return
  fi

  # Bash fallback normalization
  local clean_root="${root%/}"
  if [[ "$target" == "$clean_root/"* ]]; then
    printf '%s\n' "${target#"$clean_root/"}"
  elif [[ "$target" == "./"* ]]; then
    printf '%s\n' "${target#./}"
  else
    printf '%s\n' "$target"
  fi
}

is_signed_off() {
  local state_file="$1"
  [[ -f "$state_file" ]] || return 1
  grep -Eq '^[[:space:]]*([-*][[:space:]]+)?\*{0,2}SIGNED_OFF\*{0,2}:\*{0,2}[[:space:]]*`?true`?[[:space:]]*$' "$state_file"
}

TARGET_PATH="$(extract_target_path "$INPUT")"

# Fail closed if payload had no parseable target path
if [[ -z "${TARGET_PATH}" ]]; then
  if is_signed_off "$STATE_FILE"; then
    exit 0
  fi
  echo "Studio Gate Blocked: could not verify target file_path while SIGNED_OFF is not true in docs/STUDIO_STATE.md." >&2
  exit 2
fi

REL_PATH="$(normalize_rel_path "$TARGET_PATH" "$PROJECT_ROOT")"

# If studio sign-off is approved, allow all writes
if is_signed_off "$STATE_FILE"; then
  exit 0
fi

# Before SIGNED_OFF: true, lock docs/prds/ and docs/tickets/ (Phases 5 and 6)
if [[ "$REL_PATH" == docs/prds/* || "$REL_PATH" == docs/tickets/* ]]; then
  echo "Studio Gate Blocked: cannot write '${REL_PATH}' before studio sign-off. Complete Phases 1-4 and run /studio-signoff so vp-engineering sets SIGNED_OFF: true in docs/STUDIO_STATE.md." >&2
  exit 2
fi

# Allow planning artifacts inside docs/ during Phases 1-4
if [[ "$REL_PATH" == docs/* ]]; then
  exit 0
fi

# Block all other writes (application code, configs, etc.) until SIGNED_OFF: true
echo "Studio Gate Blocked: writes outside docs/ (attempted: '${REL_PATH}') are locked until SIGNED_OFF: true in docs/STUDIO_STATE.md. Run /next-step to review current phase and complete /studio-signoff first." >&2
exit 2
