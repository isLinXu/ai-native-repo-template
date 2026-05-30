#!/usr/bin/env bash
# PreToolUse: 拦截危险 shell 命令
set -euo pipefail

input=$(cat)

# 优先用 python 解析 JSON（macOS 默认无 jq）
if command -v python3 >/dev/null 2>&1; then
  command_str=$(echo "$input" | python3 -c "import sys,json; print(json.load(sys.stdin).get('command',''))" 2>/dev/null || echo "")
else
  command_str=""
fi

# 危险模式列表
block_patterns=(
  'git push.*--force'
  'git push.*-f'
  'git reset --hard'
  'rm -rf /'
  'rm -rf \~'
  'rm -rf \.\.'
)

for pattern in "${block_patterns[@]}"; do
  if echo "$command_str" | grep -qE "$pattern" 2>/dev/null; then
    cat <<EOF
{
  "permission": "ask",
  "user_message": "此命令被仓库 hook 标记为高风险，请确认后再执行。",
  "agent_message": "命令匹配危险模式: ${pattern}。如非必要请改用更安全的方式。"
}
EOF
    exit 0
  fi
done

# 敏感文件直接写入
if echo "$command_str" | grep -qE '\.(env|credentials|secrets)' 2>/dev/null; then
  if echo "$command_str" | grep -qE '(>|tee|sed -i|echo.*>)' 2>/dev/null; then
    cat <<EOF
{
  "permission": "ask",
  "user_message": "检测到可能修改敏感配置文件，请确认。",
  "agent_message": "不要擅自修改 .env 或 credentials 文件，除非用户明确要求。"
}
EOF
    exit 0
  fi
fi

echo '{ "permission": "allow" }'
exit 0
