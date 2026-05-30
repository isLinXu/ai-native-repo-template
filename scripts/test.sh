#!/usr/bin/env bash
# 运行单元测试
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root
ensure_pythonpath

PYTEST="$(tool_bin pytest)" || {
  log_fail "pytest not found"
  echo "      pip install -r requirements-dev.txt  or  ./scripts/setup.sh"
  exit 1
}

"$PYTEST" tests/ -v --tb=short
