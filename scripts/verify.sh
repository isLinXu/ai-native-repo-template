#!/usr/bin/env bash
# 确定性验证出口 — Agent 完成任务前必须运行此脚本
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root

log_header "AI-Native Verify"

FAILED=0
START=$(date +%s)

run_step() {
  local name="$1"
  shift
  log_step "${name}"
  if "$@"; then
    log_ok "${name} passed"
  else
    log_fail "${name} failed"
    FAILED=1
  fi
}

run_step "Lint"      "${ROOT}/scripts/lint.sh"
run_step "Typecheck" "${ROOT}/scripts/typecheck.sh"
run_step "Test"      "${ROOT}/scripts/test.sh"

ELAPSED=$(( $(date +%s) - START ))

echo ""
if [[ "$FAILED" -eq 0 ]]; then
  echo -e "${_C_GREEN}${_C_BOLD}  ✓ All checks passed${_C_RESET} ${_C_DIM}(${ELAPSED}s)${_C_RESET}"
  write_verify_marker
  exit 0
else
  echo -e "${_C_RED}${_C_BOLD}  ✗ Some checks failed — fix before completing${_C_RESET}"
  clear_verify_marker
  exit 1
fi
