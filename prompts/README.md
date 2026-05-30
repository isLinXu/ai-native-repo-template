# Prompts — 工作流复用层

高频 AI 工作流的标准化 Prompt 模板。每个 Prompt 都是可版本管理、审查和持续改进的交付资产（SPDD 思路）。

## 可用模板

| 模板 | 场景 |
|------|------|
| [code-review.md](code-review.md) | PR 审查、合并前质量把关 |
| [bug-investigation.md](bug-investigation.md) | 异常行为排查、测试失败定位 |
| [refactor-plan.md](refactor-plan.md) | 技术债务清理、模块重组 |
| [migration-plan.md](migration-plan.md) | Schema/API/依赖升级迁移 |
| [release-notes.md](release-notes.md) | 版本发布说明撰写 |

## 使用方式

1. 打开对应模板
2. 按「输入材料」准备上下文
3. 按「输出格式」生成结果
4. 按「完成标准」自检

## 添加新 Prompt

当某个工作流反复出现时：

1. 在 `prompts/` 创建新 `.md` 文件
2. 包含：适用场景、输入材料、输出格式、禁止事项、完成标准
3. 在 `AGENTS.md` 工作流复用表中添加链接
