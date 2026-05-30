# ADR-0001: 采用 AI-Native 六层仓库结构

## 状态

已接受

## 背景

当 AI Agent 默认参与代码理解、修改和验证时，传统「只组织代码」的仓库结构不足以减少 Agent 的猜测和误改。需要将隐性工程上下文显性化。

## 决策

采用六层结构：

1. `AGENTS.md` — 入口层
2. `docs/` — 上下文层
3. `specs/` — 规格层
4. `prompts/` — 复用层
5. `hooks/` — 约束层
6. `scripts/` + `tests/` — 验证层

## 理由

- 每层回答 Agent 的一个核心问题（我是谁、为什么、做什么、怎么复用、什么不能做、怎么证明）
- 结构克制，避免为形式而形式
- 与 [AGENTS.md 开放格式](https://agents.md) 兼容

## 后果

- 新成员（人类或 Agent）有明确的阅读路径
- 需要维护 docs 和 specs 的新鲜度
- hooks 需要与 Cursor/Claude Code 等工具的具体实现对接

## 参考

- AI-native 仓库组织方法论（微信公众号文章）
- https://github.com/agentsmd/agents.md
