#!/usr/bin/env bash
# 代码风格检查
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root

RUFF="$(tool_bin ruff || true)"
if [[ -n "$RUFF" ]]; then
  "$RUFF" check src/ tests/
else
  log_skip "ruff not installed (pip install -r requirements-dev.txt)"
fi

exit 0
