#!/usr/bin/env bash
# 类型检查
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root
ensure_pythonpath

MYPY="$(tool_bin mypy || true)"
if [[ -n "$MYPY" ]]; then
  "$MYPY" src/ --ignore-missing-imports
else
  log_skip "mypy not installed (pip install -r requirements-dev.txt)"
fi

exit 0
