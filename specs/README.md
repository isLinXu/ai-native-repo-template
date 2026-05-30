# Specs — 任务规格层

复杂任务不应只留在聊天记录里。本目录将任务从「对话状态」变成「仓库资产」。

## 目录结构

| 目录 | 用途 |
|------|------|
| [`templates/`](templates/) | Spec 模板与填写示例 |
| [`active/`](active/) | 进行中的任务规格 |
| [`archived/`](archived/) | 已完成任务的归档 |

## 何时写 Spec

- 涉及多文件、多模块改动
- 跨越架构边界
- 需要长期维护的设计决策
- 任务完成后需要被审查和复用

小改动（单文件、逻辑清晰）无需写 spec。

## 快速开始

```bash
# 1. 复制模板
cp specs/templates/spec-template.md specs/active/my-feature.md

# 2. 参考示例填写
#    specs/templates/example-spec.md

# 3. 实现完成后移至 archived/
mv specs/active/my-feature.md specs/archived/
```

## Spec 必备要素

- 背景与目标
- 非目标（防止范围蔓延）
- 影响范围
- 方案
- 验收标准（含 `./scripts/verify.sh` 通过）
- 风险与测试计划
