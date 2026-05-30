---
name: project-conventions
description: >-
  Apply this project's coding conventions from docs/conventions.md when writing
  or reviewing Python code. Use when implementing features, fixing bugs, or
  reviewing changes in src/ or tests/.
---
# Project Conventions Skill

Follow the project conventions documented in [`docs/conventions.md`](../../docs/conventions.md).

## When to Apply

- Writing or modifying Python in `src/` or `tests/`
- Reviewing PRs for style and error-handling consistency

## Key Rules

1. **Naming**: snake_case for functions/modules, PascalCase for classes
2. **Errors**: explicit exceptions; never `except: pass`
3. **Tests**: pytest, one behavior per test, descriptive names
4. **Scope**: minimal diff — no unrelated refactors

## Verification

After code changes, run:

```bash
./scripts/verify.sh
```

## References

- [`docs/conventions.md`](../../docs/conventions.md)
- [`docs/architecture.md`](../../docs/architecture.md)
- [`AGENTS.md`](../../AGENTS.md)
