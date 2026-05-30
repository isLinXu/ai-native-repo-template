# 领域词汇表

> 解释业务术语和容易混淆的概念。模板项目词汇较少；从模板创建真实项目时请持续维护本文档。

## AI-Native 相关

| 术语 | 定义 | 注意 |
|------|------|------|
| **Agent** | 参与理解、修改、验证和交付的 AI 编码助手 | 与「自动化脚本」不同，Agent 有推理能力 |
| **Spec** | 复杂任务的规格文档，存放在 `specs/` | 不是代码注释，是可版本管理的任务资产 |
| **Hook** | Agent 生命周期中的运行时约束 | 软约束（文档）vs 硬约束（hook） |
| **Verify** | 通过 `scripts/verify.sh` 运行的确定性验证 | Agent 完成任务的必要出口 |
| **SPDD** | Spec / Prompt Driven Development | 规格与 Prompt 驱动的开发方式 |
| **template.config.yaml** | 模板定制配置 | 声明 skills、agents rules、PyPI 依赖 |
| **customize.sh** | 应用模板配置 | 生成 requirements、`.cursor/skills/`、`.cursor/rules/` |

## 模板示例域

| 术语 | 定义 |
|------|------|
| **greet** | 示例函数，根据名字生成问候语 |
| **六层结构** | AGENTS.md + docs + specs + prompts + hooks + scripts/tests |

## 维护指南

新增业务概念时：

1. 在本文档添加条目（术语、定义、易混淆点）
2. 如涉及架构影响，同步更新 `docs/architecture.md`
3. 如影响 Agent 工作方式，同步更新 `AGENTS.md`
