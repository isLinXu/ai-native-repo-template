# Spec 示例：添加用户认证模块

> **本文档是填写示例**，展示 spec 应该包含哪些内容。实际任务请复制 [`spec-template.md`](spec-template.md) 到 `specs/active/`。

> 状态: archived（示例）
> 作者: template
> 创建日期: 2026-01-01

## 背景

模板项目需要演示「复杂任务如何沉淀为 spec」，而非把方案只留在聊天里。

## 目标

- 提供一个完整填写的 spec 示例供参考
- 展示背景、目标、非目标、验收标准等要素如何书写

## 非目标

- 不实际实现用户认证
- 不引入外部依赖

## 影响范围

- [ ] `specs/templates/example-spec.md`（本文档）
- [ ] `docs/architecture.md`（无需变更）

## 方案

在 `specs/templates/` 添加一份已填写的示例 spec，与空白模板 `spec-template.md` 配对。

## 验收标准

- [x] 示例 spec 包含所有必要章节
- [x] 示例 spec 标注为「仅供参考，非 active 任务」
- [x] `./scripts/verify.sh` 通过

## 风险

| 风险 | 影响 | 缓解措施 |
|------|------|----------|
| 示例被误认为 active 任务 | Agent 执行错误任务 | 明确标注 status 和位置 |

## 测试计划

- [x] 无需新增测试（纯文档）

## 实施步骤

1. [x] 创建 `specs/templates/example-spec.md`
2. [x] 在 `docs/onboarding-for-agents.md` 引用
3. [x] 运行 `./scripts/verify.sh`
