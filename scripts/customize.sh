#!/usr/bin/env bash
# 应用 template.config.yaml — skills、agents rules、PyPI 依赖
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root

log_header "Apply Template Config"

if [[ ! -f "${ROOT}/template.config.yaml" ]]; then
  log_fail "Missing template.config.yaml"
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  log_fail "python3 required"
  exit 1
fi

# 确保 PyYAML 可用（首次可从 base requirements 安装）
if ! python3 -c "import yaml" 2>/dev/null; then
  log_step "Installing PyYAML for customize..."
  pip install -q pyyaml
fi

python3 "${ROOT}/scripts/customize.py"
