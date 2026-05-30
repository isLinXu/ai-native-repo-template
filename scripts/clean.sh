#!/usr/bin/env bash
# 清理本地临时文件与工具缓存
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root

log_header "Clean Artifacts"

log_step "Removing caches and build artifacts..."
clean_artifacts
log_ok "Clean complete"

echo ""
log_step "Removed:"
echo "      .pytest_cache, .mypy_cache, .ruff_cache"
echo "      __pycache__, .verify-passed, .coverage, dist/, build/"
