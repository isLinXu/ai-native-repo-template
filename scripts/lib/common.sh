#!/usr/bin/env bash
# 共享脚本工具 — 被 scripts/*.sh source 使用
set -euo pipefail

# 项目根目录（scripts/lib/ 的上两级）
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

VERIFY_MARKER="${ROOT}/.verify-passed"
VERIFY_MARKER_TTL_SECONDS=1800  # 30 分钟

# 终端颜色（非 TTY 时自动禁用）
if [[ -t 1 ]]; then
  _C_RESET='\033[0m'
  _C_BOLD='\033[1m'
  _C_DIM='\033[2m'
  _C_GREEN='\033[32m'
  _C_RED='\033[31m'
  _C_YELLOW='\033[33m'
  _C_CYAN='\033[36m'
  _C_BLUE='\033[34m'
else
  _C_RESET='' _C_BOLD='' _C_DIM='' _C_GREEN='' _C_RED='' _C_YELLOW='' _C_CYAN='' _C_BLUE=''
fi

log_header() {
  echo ""
  echo -e "${_C_BOLD}${_C_CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${_C_RESET}"
  echo -e "${_C_BOLD}${_C_CYAN}  $*${_C_RESET}"
  echo -e "${_C_BOLD}${_C_CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${_C_RESET}"
}

log_step() {
  echo -e "${_C_BOLD}${_C_BLUE}▸${_C_RESET} $*"
}

log_ok() {
  echo -e "  ${_C_GREEN}✓${_C_RESET} $*"
}

log_fail() {
  echo -e "  ${_C_RED}✗${_C_RESET} $*"
}

log_warn() {
  echo -e "  ${_C_YELLOW}!${_C_RESET} $*"
}

log_skip() {
  echo -e "  ${_C_DIM}○ skipped: $*${_C_RESET}"
}

ensure_in_root() {
  cd "$ROOT"
}

ensure_pythonpath() {
  export PYTHONPATH="${ROOT}/src:${PYTHONPATH:-}"
}

require_command() {
  local cmd="$1"
  local hint="${2:-}"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    log_fail "${cmd} not found"
    [[ -n "$hint" ]] && echo "      ${hint}"
    return 1
  fi
}

# 优先使用项目 .venv 中的工具，避免系统/conda 插件干扰
tool_bin() {
  local name="$1"
  if [[ -x "${ROOT}/.venv/bin/${name}" ]]; then
    echo "${ROOT}/.venv/bin/${name}"
  else
    command -v "$name"
  fi
}

git_head() {
  if git -C "$ROOT" rev-parse HEAD >/dev/null 2>&1; then
    git -C "$ROOT" rev-parse HEAD
  else
    echo "no-git"
  fi
}

write_verify_marker() {
  local ts commit
  ts=$(date +%s)
  commit=$(git_head)
  cat > "$VERIFY_MARKER" <<EOF
timestamp=${ts}
commit=${commit}
EOF
}

clear_verify_marker() {
  rm -f "$VERIFY_MARKER"
}

verify_marker_valid() {
  local now ts marker_ts marker_commit current_commit age

  [[ -f "$VERIFY_MARKER" ]] || return 1

  ts=$(grep '^timestamp=' "$VERIFY_MARKER" 2>/dev/null | cut -d= -f2)
  marker_commit=$(grep '^commit=' "$VERIFY_MARKER" 2>/dev/null | cut -d= -f2)
  [[ -n "$ts" ]] || return 1

  now=$(date +%s)
  age=$((now - ts))
  [[ "$age" -lt "$VERIFY_MARKER_TTL_SECONDS" ]] || return 1

  current_commit=$(git_head)
  [[ "$marker_commit" == "$current_commit" ]] || return 1

  return 0
}

clean_artifacts() {
  rm -rf \
    "${ROOT}/.pytest_cache" \
    "${ROOT}/.mypy_cache" \
    "${ROOT}/.ruff_cache" \
    "${ROOT}/.coverage" \
    "${ROOT}/htmlcov" \
    "${ROOT}/dist" \
    "${ROOT}/build" \
    "${ROOT}/.verify-passed"

  find "${ROOT}/src" "${ROOT}/tests" -type d -name '__pycache__' -exec rm -rf {} + 2>/dev/null || true
  find "${ROOT}/src" "${ROOT}/tests" -type f -name '*.py[cod]' -delete 2>/dev/null || true
}
