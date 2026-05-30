#!/usr/bin/env bash
# 本地开发：运行示例应用
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root
ensure_pythonpath

log_step "Running example app..."
python3 src/main.py
