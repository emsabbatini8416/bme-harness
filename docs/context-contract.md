# Context contract — BME child repo

## Required

| Piece | Role |
|-------|------|
| `AGENTS.md` | Product: vision, stack, invariants, local map |
| `docs/context-loading.md` | What to open per task |
| `docs/bme-harness.md` | Pointer: `harness_path` + `architecture_profile` |
| Local **bme-harness** checkout | Standards (modular, SOLID, agent contract, …) — **not** copied into the product |
| `.cursor/rules/` | alwaysApply: load from `harness_path`, surgical diffs, SOLID; no layout re-interview |

## Pointer file (`docs/bme-harness.md`)

```yaml
architecture_profile: modular
harness_path: ../bme-harness
harness_version: 0.1.0
```

Agents resolve docs as `{harness_path}/docs/profiles/modular-architecture.md`, etc.

## Loading rule

1. `AGENTS.md` (product)
2. `docs/context-loading.md`
3. Standards from **`harness_path`** (local tooling), not from a product mirror — include `agent-contract.md`
4. Product domain docs as listed for the task

## Anti-patterns

- Copying all of `bme-harness/docs` into `docs/harness/` in the product
- Duplicating standards in the product until they diverge
- Contradicting the harness without an explicit exception (layout → ADR from `templates/product/docs/layout-exception.md.template`)
- Re-asking modular folder conventions when `AGENTS.md` + pointer already exist
- Inventing a default framework when scaffolding (tech comes from interview only)

See also: `./agent-contract.md`, `./scaffold-stack-materialization.md`.