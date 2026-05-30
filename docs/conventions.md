# 编码约定

## 通用原则

- 代码应自解释；只在非显而易见处写注释
- 最小改动原则：不顺手重构无关代码
- 每个公共函数都应有对应测试

## 命名

| 类型 | 风格 | 示例 |
|------|------|------|
| 模块/包 | snake_case | `greet.py` |
| 函数/变量 | snake_case | `greet_user()` |
| 常量 | UPPER_SNAKE_CASE | `MAX_RETRIES` |
| 类 | PascalCase | `UserService` |
| 测试文件 | `test_<module>.py` | `test_greet.py` |
| 测试函数 | `test_<behavior>` | `test_greet_returns_message` |

## 错误处理

- 对可预期的错误使用明确的异常类型或返回值
- 不要静默吞掉异常（`except: pass` 禁止）
- 错误信息应包含足够上下文供排查

```python
# 推荐
def greet(name: str) -> str:
    if not name or not name.strip():
        raise ValueError("name must be a non-empty string")
    return f"Hello, {name.strip()}!"
```

## 日志

- 本模板示例不涉及日志；真实项目应使用结构化日志
- 不在日志中输出密钥、token、PII

## 测试风格

- 使用 `pytest`
- 测试文件放在 `tests/`，镜像 `src/` 结构
- 每个测试只验证一个行为
- 测试名描述期望行为，而非实现细节

```python
def test_greet_returns_personalized_message():
    assert greet("Alice") == "Hello, Alice!"
```

## 文档

- Agent 入口：`AGENTS.md`
- 架构变更：更新 `docs/architecture.md` + ADR
- 复杂任务：在 `specs/active/` 写 spec 后再实现

## Git 提交

- 提交信息用完整句子，说明「为什么」
- 格式建议：`<type>: <summary>`（如 `feat:`、`fix:`、`docs:`）
- 提交前运行 `./scripts/verify.sh`
