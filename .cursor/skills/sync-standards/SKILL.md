---
name: sync-standards
description: >-
  Link a product repo to the local bme-harness checkout (pointer + Cursor rules).
  Does NOT copy the harness docs tree into the product. Use when aligning
  vendemas-platform, bme-web, or another BME repo with harness.
---

# Sync standards (link, don’t copy)

**bme-harness** is always available as a local checkout. Product repos **reference** it; they do **not** get a `docs/harness/` mirror of all files.

## Inputs

1. **Child repo path**
2. **Harness path** — default `../bme-harness` relative to the child (or absolute). Confirm it exists.
3. **Profile** — default `modular` (only profile in use today)

## Do

1. Write/update child **`docs/bme-harness.md`** with:

```yaml
architecture_profile: modular
harness_path: ../bme-harness
harness_version: <VERSION from harness>
```

2. Ensure child **`.cursor/rules/`** (short alwaysApply) tell agents to load standards from `{harness_path}/docs/...` — especially:
   - `day-to-day-modular.mdc`
   - `solid-principles.mdc`
   - `harness-docs-sync.mdc` (no-mirror / no-contradiction)
3. Ensure child **`docs/context-loading.md`** and **`AGENTS.md`** point at `{harness_path}/docs/...` for **modular** structure, SOLID, coding, FE quality, **`agent-contract.md`**, and **`ai-fluency.md`** — not stack/runtime matrices (those stay in product docs).
4. If an old **`docs/harness/`** directory exists in the child, **delete it** (obsolete mirror).
5. Remove obsolete **`docs/harness-version.md`** if replaced by `docs/bme-harness.md`.
6. Remind day-to-day rules: do **not** re-interview modular folder conventions; layout exceptions → product ADR from `templates/product/docs/layout-exception.md.template`.

## Do not

- Copy `bme-harness/docs/**` into the product repo
- Copy generic AI skills into the product
- Overwrite product `AGENTS.md`, domain docs, or product Cursor skills
- Reintroduce stack docs (Edge/Next matrices, RLS baselines, AI outbox) into harness from the product
- Soften modular defaults into “ask features vs shared UI every time”

## Optional

Link `{harness_path}/agents/harness-docs-reviewer.md` and `{harness_path}/docs/ai-fluency.md` / `agent-contract.md` from product context-loading when useful. Do **not** copy product domain governors into the harness; do not invent stack docs.
