# Architecture Decision Records (ADR)

本目录记录重要架构决策，供 Agent 和人类开发者理解「为什么这样设计」。

## 格式

每条 ADR 使用编号前缀：`NNNN-short-title.md`

```markdown
# ADR-NNNN: 标题

## 状态
提议中 | 已接受 | 已废弃 | 已取代

## 背景
...

## 决策
...

## 理由
...

## 后果
...
```

## 索引

| ADR | 标题 | 状态 |
|-----|------|------|
| [0001](0001-ai-native-six-layer-structure.md) | 采用 AI-Native 六层仓库结构 | 已接受 |
| [0002](0002-template-config-customization.md) | 通过 template.config.yaml 声明式定制 | 已接受 |

## 何时写 ADR

- 引入新的模块边界或分层方式
- 选择技术栈或关键依赖
- 改变 Agent 工作流或验证策略
- 任何「以后可能被问为什么」的决策
