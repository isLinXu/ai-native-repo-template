#!/usr/bin/env bash
# 一键初始化开发环境
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"

log_header "AI-Native Setup"

VENV="${ROOT}/.venv"

if [[ ! -d "$VENV" ]]; then
  log_step "Creating virtual environment..."
  python3 -m venv "$VENV"
  log_ok "Created .venv"
else
  log_ok ".venv already exists"
fi

# shellcheck disable=SC1091
source "${VENV}/bin/activate"

log_step "Installing base dev dependencies..."
pip install -q --upgrade pip
pip install -q -r "${ROOT}/requirements-dev.txt"
log_ok "Base dependencies installed"

log_step "Applying template.config.yaml..."
"${ROOT}/scripts/customize.sh"

log_step "Installing Cursor hooks (local)..."
"${ROOT}/scripts/install-hooks.sh"

log_step "Syncing dependencies after customize..."
pip install -q -r "${ROOT}/requirements-dev.txt"
if grep -vE '^\s*($|#)' "${ROOT}/requirements.txt" | grep -q .; then
  pip install -q -r "${ROOT}/requirements.txt"
  log_ok "Runtime + dev dependencies installed"
else
  log_ok "Dev dependencies installed (no runtime deps)"
fi

log_step "Making scripts executable..."
chmod +x "${ROOT}"/scripts/*.sh "${ROOT}"/scripts/lib/*.sh "${ROOT}"/hooks/cursor/*.sh 2>/dev/null || true
log_ok "Scripts ready"

echo ""
log_step "Running verify to confirm environment..."
"${ROOT}/scripts/verify.sh"

echo ""
log_ok "Setup complete! Activate with: source .venv/bin/activate"
