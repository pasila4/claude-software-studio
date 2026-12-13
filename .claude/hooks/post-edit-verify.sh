#!/usr/bin/env bash
# PostToolUse hook: auto-detects project ecosystem (Node/TS, Python, Flutter/Dart)
# and runs configured typecheck and lint checks after code edits.

set -euo pipefail

INPUT="$(cat || true)"
PROJECT_ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"

extract_file_path() {
  local payload="$1"
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$payload" | jq -r '.tool_input.file_path // .tool_input.path // empty' 2>/dev/null || true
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
print(ti.get("file_path") or ti.get("path") or "")
' 2>/dev/null || true
    return
  fi

  printf '%s' "$payload" | sed -nE 's/.*"file_path"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' | head -n 1
}

FILE_PATH="$(extract_file_path "$INPUT")"
[[ -n "$FILE_PATH" ]] || exit 0

# Normalize relative path for quick skips
REL_PATH="$FILE_PATH"
CLEAN_ROOT="${PROJECT_ROOT%/}"
if [[ "$FILE_PATH" == "$CLEAN_ROOT/"* ]]; then
  REL_PATH="${FILE_PATH#"$CLEAN_ROOT/"}"
fi

# Skip non-application files (docs, studio metadata, markdown)
case "$REL_PATH" in
  docs/*|.claude/*|*.md|*.mdx|*.txt|LICENSE)
    exit 0
    ;;
esac

# Resolve absolute path for directory walk
ABS_FILE="$FILE_PATH"
if [[ "$ABS_FILE" != /* ]]; then
  ABS_FILE="${CLEAN_ROOT}/${ABS_FILE}"
fi

# Locate nearest package manifest walking up to PROJECT_ROOT
find_manifest_dir() {
  local filename="$1"
  local dir
  dir="$(dirname "$ABS_FILE")"
  while [[ "$dir" == "$CLEAN_ROOT"* ]]; do
    if [[ -f "${dir}/${filename}" ]]; then
      printf '%s\n' "$dir"
      return 0
    fi
    [[ "$dir" == "$CLEAN_ROOT" ]] && break
    dir="$(dirname "$dir")"
  done
  if [[ -f "${CLEAN_ROOT}/${filename}" ]]; then
    printf '%s\n' "$CLEAN_ROOT"
    return 0
  fi
  return 1
}

detect_pm() {
  local pkg_dir="$1"
  local root_dir="$2"
  for d in "$pkg_dir" "$root_dir"; do
    if [[ -f "${d}/pnpm-lock.yaml" ]] && command -v pnpm >/dev/null 2>&1; then
      echo "pnpm"
      return
    elif [[ -f "${d}/yarn.lock" ]] && command -v yarn >/dev/null 2>&1; then
      echo "yarn"
      return
    elif [[ -f "${d}/bun.lockb" || -f "${d}/bun.lock" ]] && command -v bun >/dev/null 2>&1; then
      echo "bun"
      return
    fi
  done
  echo "npm"
}

has_pkg_script() {
  local pkg_json="$1"
  local script_name="$2"
  if command -v node >/dev/null 2>&1; then
    node -e '
const fs = require("fs");
try {
  const pkg = JSON.parse(fs.readFileSync(process.argv[1], "utf8"));
  process.exit(pkg.scripts && Object.prototype.hasOwnProperty.call(pkg.scripts, process.argv[2]) ? 0 : 1);
} catch { process.exit(1); }
' "$pkg_json" "$script_name" 2>/dev/null
    return $?
  elif command -v python3 >/dev/null 2>&1; then
    python3 -c '
import json, sys
try:
    pkg = json.load(open(sys.argv[1], encoding="utf-8"))
    sys.exit(0 if sys.argv[2] in (pkg.get("scripts") or {}) else 1)
except Exception:
    sys.exit(1)
' "$pkg_json" "$script_name" 2>/dev/null
    return $?
  elif command -v jq >/dev/null 2>&1; then
    jq -e --arg s "$script_name" '.scripts[$s] != null' "$pkg_json" >/dev/null 2>&1
    return $?
  fi
  return 1
}

FAILURES=0
REPORT=""

run_check() {
  local label="$1"
  local workdir="$2"
  shift 2
  local output=""
  local status=0
  output="$(cd "$workdir" && "$@" 2>&1)" || status=$?
  if [[ "$status" -ne 0 ]]; then
    FAILURES=$((FAILURES + 1))
    REPORT="${REPORT}\n[${label} FAILED in ${workdir}]\n${output}\n"
  fi
}

# 1. Node / TypeScript (package.json)
if PKG_DIR="$(find_manifest_dir "package.json")"; then
  # Only run JS/TS checks once dependencies are installed
  if [[ -d "${PKG_DIR}/node_modules" || -d "${CLEAN_ROOT}/node_modules" ]]; then
    PM="$(detect_pm "$PKG_DIR" "$CLEAN_ROOT")"
    PKG_JSON="${PKG_DIR}/package.json"

    if has_pkg_script "$PKG_JSON" "typecheck"; then
      run_check "typecheck" "$PKG_DIR" "$PM" run typecheck
    elif has_pkg_script "$PKG_JSON" "check-types"; then
      run_check "check-types" "$PKG_DIR" "$PM" run check-types
    elif has_pkg_script "$PKG_JSON" "type-check"; then
      run_check "type-check" "$PKG_DIR" "$PM" run type-check
    elif [[ -f "${PKG_DIR}/tsconfig.json" ]]; then
      if [[ -x "${PKG_DIR}/node_modules/.bin/tsc" ]]; then
        run_check "tsc" "$PKG_DIR" "${PKG_DIR}/node_modules/.bin/tsc" --noEmit
      elif [[ -x "${CLEAN_ROOT}/node_modules/.bin/tsc" ]]; then
        run_check "tsc" "$PKG_DIR" "${CLEAN_ROOT}/node_modules/.bin/tsc" --noEmit -p "${PKG_DIR}/tsconfig.json"
      fi
    fi

    if has_pkg_script "$PKG_JSON" "lint"; then
      run_check "lint" "$PKG_DIR" "$PM" run lint
    fi
  fi
fi

# 2. Python (pyproject.toml)
if [[ "$ABS_FILE" == *.py || "$(basename "$ABS_FILE")" == "pyproject.toml" ]]; then
  if PY_DIR="$(find_manifest_dir "pyproject.toml")"; then
    VENV_BIN=""
    if [[ -d "${PY_DIR}/.venv/bin" ]]; then
      VENV_BIN="${PY_DIR}/.venv/bin"
    elif [[ -d "${CLEAN_ROOT}/.venv/bin" ]]; then
      VENV_BIN="${CLEAN_ROOT}/.venv/bin"
    fi

    RUFF_BIN="${VENV_BIN:+${VENV_BIN}/}ruff"
    if [[ -x "$RUFF_BIN" ]] || command -v ruff >/dev/null 2>&1; then
      RUFF_CMD="$([[ -x "$RUFF_BIN" ]] && echo "$RUFF_BIN" || echo "ruff")"
      if grep -q '\[tool\.ruff' "${PY_DIR}/pyproject.toml" 2>/dev/null || [[ -f "${PY_DIR}/ruff.toml" ]]; then
        run_check "ruff" "$PY_DIR" "$RUFF_CMD" check "$ABS_FILE"
      fi
    fi

    MYPY_BIN="${VENV_BIN:+${VENV_BIN}/}mypy"
    if [[ -x "$MYPY_BIN" ]] || command -v mypy >/dev/null 2>&1; then
      MYPY_CMD="$([[ -x "$MYPY_BIN" ]] && echo "$MYPY_BIN" || echo "mypy")"
      if grep -q '\[tool\.mypy' "${PY_DIR}/pyproject.toml" 2>/dev/null || [[ -f "${PY_DIR}/mypy.ini" ]]; then
        run_check "mypy" "$PY_DIR" "$MYPY_CMD" "$ABS_FILE"
      fi
    fi

    PYRIGHT_BIN="${VENV_BIN:+${VENV_BIN}/}pyright"
    if [[ -x "$PYRIGHT_BIN" ]] || command -v pyright >/dev/null 2>&1; then
      PYRIGHT_CMD="$([[ -x "$PYRIGHT_BIN" ]] && echo "$PYRIGHT_BIN" || echo "pyright")"
      if grep -q '\[tool\.pyright' "${PY_DIR}/pyproject.toml" 2>/dev/null || [[ -f "${PY_DIR}/pyrightconfig.json" ]]; then
        run_check "pyright" "$PY_DIR" "$PYRIGHT_CMD" "$ABS_FILE"
      fi
    fi
  fi
fi

# 3. Flutter / Dart (pubspec.yaml)
if [[ "$ABS_FILE" == *.dart || "$(basename "$ABS_FILE")" == "pubspec.yaml" ]]; then
  if DART_DIR="$(find_manifest_dir "pubspec.yaml")"; then
    if grep -q 'sdk:[[:space:]]*flutter' "${DART_DIR}/pubspec.yaml" 2>/dev/null && command -v flutter >/dev/null 2>&1; then
      run_check "flutter analyze" "$DART_DIR" flutter analyze --no-pub
    elif command -v dart >/dev/null 2>&1; then
      run_check "dart analyze" "$DART_DIR" dart analyze
    fi
  fi
fi

if [[ "$FAILURES" -gt 0 ]]; then
  printf "Post-edit verification detected %d issue(s):%b\n" "$FAILURES" "$REPORT" >&2
  exit 2
fi

exit 0
