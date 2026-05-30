#!/usr/bin/env bash
# PostToolUse: 代码变更后注入提醒
set -euo pipefail

input=$(cat)

file_path=""
if command -v python3 >/dev/null 2>&1; then
  file_path=$(echo "$input" | python3 -c "
import sys, json
data = json.load(sys.stdin)
print(data.get('file_path', data.get('path', '')))
" 2>/dev/null || echo "")
fi

# 仅对 src/ 和 tests/ 下的代码文件提醒
if echo "$file_path" | grep -qE '^(src/|tests/).+\.(py|ts|tsx|js|jsx|go|rs)$' 2>/dev/null; then
  cat <<EOF
{
  "additional_context": "文件 ${file_path} 已修改。请检查：1) 是否需要更新对应测试；2) 任务完成前运行 ./scripts/verify.sh。"
}
EOF
  exit 0
fi

exit 0
