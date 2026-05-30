# Release Notes Prompt

## 适用场景

- 版本发布前撰写变更说明
- 生成 changelog 条目
- 对外沟通本次 release 的内容

## 输入材料

- 自上次 release 以来的 git log / merged PRs
- 相关 specs（`specs/archived/` 中已完成任务）
- Breaking changes 列表（如有）

## 输出格式

```markdown
# Release vX.Y.Z

## Highlights
- 最重要的 1-3 个变更

## New Features
- ...

## Bug Fixes
- ...

## Breaking Changes
- ...（如无则写 "None"）

## Migration Guide
- ...（如有 breaking changes）

## Contributors
- ...
```

## 分类规则

| 类型 | 说明 |
|------|------|
| **Features** | 新功能 |
| **Fixes** | Bug 修复 |
| **Breaking** | 不兼容变更，需迁移指南 |
| **Internal** | 仅内部/refactor，可不对外列出 |

## 禁止事项

- 不要遗漏 breaking changes
- 不要包含未合并或未验证的变更
- 不要泄露内部安全细节

## 完成标准

- 所有 user-facing 变更已覆盖
- Breaking changes 有明确迁移说明
- 版本号与 tag 一致
