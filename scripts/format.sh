#!/usr/bin/env bash
# 代码格式化（ruff format）
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root

if command -v ruff >/dev/null 2>&1; then
  log_step "Running ruff format..."
  ruff format src/ tests/
  log_ok "Format complete"
else
  log_skip "ruff not installed (pip install -r requirements-dev.txt)"
  exit 0
fi
