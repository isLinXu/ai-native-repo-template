# 文档索引

本目录是 AI-native 仓库的**长期上下文层**。Agent 和人类开发者都应在此查找「为什么」而非「是什么」。

## 快速导航

| 文档 | 用途 | 何时阅读 |
|------|------|----------|
| [architecture.md](architecture.md) | 模块边界、数据流、扩展指南 | 改动涉及多模块或新功能 |
| [conventions.md](conventions.md) | 命名、错误处理、测试风格 | 写代码或审查代码前 |
| [domain-glossary.md](domain-glossary.md) | 业务术语与易混淆概念 | 遇到不熟悉的领域词汇 |
| [onboarding-for-agents.md](onboarding-for-agents.md) | Agent 5 分钟上手指南 | 首次进入仓库 |
| [extending-the-template.md](extending-the-template.md) | 扩展与定制指南 | 从模板派生或换技术栈 |
| [template/README.md](../template/README.md) | Skills/Rules/PyPI 定制 | 配置 template.config.yaml |
| [decisions/](decisions/) | 架构决策记录（ADR） | 需要理解历史设计选择 |
| [runbooks/](runbooks/) | 操作手册 | 本地开发、部署、排障 |

## 阅读原则

1. **AGENTS.md 是路标，docs/ 是百科全书** — 不要在 AGENTS.md 重复 docs 内容
2. **保持新鲜** — 架构变更时同步更新相关文档
3. **一处真相** — 同一概念只在一处详细定义，其他地方链接引用

## 视觉参考

| 图 | 说明 |
|----|------|
| [six-layer-structure.png](images/six-layer-structure.png) | 六层结构总览 |
| [collaboration-loop.png](images/collaboration-loop.png) | 人机协作闭环 |

## 维护 checklist

- [ ] 新增模块 → 更新 `architecture.md`
- [ ] 新增业务概念 → 更新 `domain-glossary.md`
- [ ] 编码风格变更 → 更新 `conventions.md`
- [ ] 重要设计决策 → 在 `decisions/` 新增 ADR
- [ ] 新的运维流程 → 在 `runbooks/` 新增手册
