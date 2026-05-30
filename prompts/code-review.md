# 代码审查 Prompt

## 适用场景

- PR 提交前的自检
- 审查他人或 Agent 生成的代码变更
- 重大功能合并前的质量把关

## 输入材料

- 变更 diff 或 PR 链接
- 相关 spec（如有，位于 `specs/active/` 或 `specs/archived/`）
- `docs/conventions.md` 中的编码约定

## 审查重点

1. **正确性** — 逻辑是否正确，边界条件是否处理
2. **范围** — 是否只改了任务相关的文件，有无无关重构
3. **约定** — 命名、错误处理、测试风格是否符合 `docs/conventions.md`
4. **测试** — 是否有充分测试，是否运行了 `./scripts/verify.sh`
5. **安全** — 有无密钥泄露、注入风险、敏感数据日志
6. **文档** — 架构变更是否更新了 `docs/`，复杂任务是否有 spec

## 输出格式

```markdown
## 审查摘要
<一句话总结>

## 发现
### 必须修复 (blocking)
- [ ] ...

### 建议改进 (non-blocking)
- [ ] ...

## 验证状态
- [ ] `./scripts/verify.sh` 已通过
```

## 禁止事项

- 不要只关注风格而忽略逻辑错误
- 不要建议大规模重构（除非 spec 中有规划）
- 不要批准未运行验证的变更

## 完成标准

- 所有 blocking 问题已列出
- 明确给出 approve / request changes 建议
