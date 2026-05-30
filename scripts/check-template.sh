#!/usr/bin/env bash
# 校验 AI-native 模板结构完整性（维护者与 CI 使用）
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root

log_header "Template Structure Check"

FAILED=0
WARNINGS=0

require_path() {
  local path="$1"
  local label="${2:-$path}"
  if [[ -e "$path" ]]; then
    log_ok "$label"
  else
    log_fail "Missing: $label"
    FAILED=1
  fi
}

require_executable() {
  local path="$1"
  if [[ -x "$path" ]]; then
    log_ok "executable: $(basename "$path")"
  else
    log_fail "Not executable: $path"
    FAILED=1
  fi
}

warn_if_placeholder() {
  local file="$1"
  local pattern="$2"
  if grep -q "$pattern" "$file" 2>/dev/null; then
    log_warn "Placeholder in $(basename "$file"): ${pattern}"
    WARNINGS=$((WARNINGS + 1))
  fi
}

log_step "Required files..."
require_path "AGENTS.md"
require_path "README.md"
require_path "CONTRIBUTING.md"
require_path "TEMPLATE.md"
require_path "pyproject.toml"
require_path "requirements-dev.txt"
require_path "requirements.txt"
require_path "template.config.yaml"
require_path "template.config.example.yaml"
require_path "template/README.md"
require_path "scripts/customize.py"
require_path ".gitignore"
require_path ".editorconfig"
require_path "Makefile"

log_step "Required directories..."
require_path "docs/architecture.md"
require_path "docs/conventions.md"
require_path "docs/onboarding-for-agents.md"
require_path "docs/extending-the-template.md"
require_path "docs/decisions"
require_path "docs/decisions/0002-template-config-customization.md"
require_path "docs/runbooks"
require_path "specs/templates/spec-template.md"
require_path "specs/active"
require_path "specs/archived"
require_path "prompts/code-review.md"
require_path "hooks/README.md"
require_path "hooks/cursor/hooks.json"
require_path "src"
require_path "tests"
require_path "template/skills/project-conventions/SKILL.md"
require_path "template/agents/rules/python-core.mdc"

log_step "Scripts..."
for script in setup customize install-hooks dev test lint format typecheck verify clean check-template; do
  require_executable "scripts/${script}.sh"
done
require_executable "scripts/lib/common.sh"

log_step "Cursor hooks (source)..."
for hook in session-start-reminder block-dangerous-commands after-edit-reminder stop-verify-reminder; do
  require_executable "hooks/cursor/${hook}.sh"
done

log_step "Hooks JSON validity..."
if python3 -c "import json; json.load(open('hooks/cursor/hooks.json'))" 2>/dev/null; then
  log_ok "hooks/cursor/hooks.json is valid JSON"
else
  log_fail "hooks/cursor/hooks.json is invalid"
  FAILED=1
fi

log_step "No .cursor/ tracked in git..."
if git ls-files 2>/dev/null | grep -qE '(^|/)\.cursor(/|$)'; then
  log_fail ".cursor/ must not be tracked — use hooks/cursor/ + install-hooks.sh"
  FAILED=1
else
  log_ok ".cursor/ not tracked"
fi

log_step "No tracked cache artifacts..."
TRACKED_CACHE=0
while IFS= read -r path; do
  [[ -z "$path" ]] && continue
  log_fail "Tracked cache/temp file: $path"
  TRACKED_CACHE=1
  FAILED=1
done < <(git ls-files 2>/dev/null | grep -E '(^|/)(\.pytest_cache|\.mypy_cache|\.ruff_cache|__pycache__|\.verify-passed)(/|$)' || true)
[[ "$TRACKED_CACHE" -eq 0 ]] && log_ok "No cache files tracked by git"

log_step "AGENTS.md template markers..."
for marker in project-overview project-skills extra-commands; do
  if grep -q "template:${marker}:start" AGENTS.md && grep -q "template:${marker}:end" AGENTS.md; then
    log_ok "marker: ${marker}"
  else
    log_fail "Missing AGENTS.md marker: ${marker}"
    FAILED=1
  fi
done

log_step "Placeholder warnings (non-blocking)..."
warn_if_placeholder "README.md" "YOUR_ORG"
warn_if_placeholder ".github/ISSUE_TEMPLATE/config.yml" "YOUR_ORG"

echo ""
if [[ "$FAILED" -eq 0 ]]; then
  if [[ "$WARNINGS" -gt 0 ]]; then
    echo -e "${_C_YELLOW}${_C_BOLD}  ✓ Structure OK (${WARNINGS} placeholder warning(s))${_C_RESET}"
  else
    echo -e "${_C_GREEN}${_C_BOLD}  ✓ Template structure OK${_C_RESET}"
  fi
  exit 0
else
  echo -e "${_C_RED}${_C_BOLD}  ✗ Template structure check failed${_C_RESET}"
  exit 1
fi
