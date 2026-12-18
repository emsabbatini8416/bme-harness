---
name: implement-code
description: >-
  Implement a feature or bugfix with surgical diffs under the modular
  profile. Use when writing application code, adding a module, or applying a
  clear product change. Follows AI Fluency and the agent contract (apply how;
  do not re-interview structure).
---

# Implement code

## Fluency stance

- **Delegation:** implement the requested change only; do not expand scope.
- **Description:** confirm goal, acceptance criteria, and in-scope paths before editing when non-trivial.
- **Discernment:** verify the change against modular + coding standards.
- **Diligence:** no secrets; update product docs when behavior/boundaries change.

## Contract (day-to-day)

Follow `{harness_path}/docs/agent-contract.md` and `{harness_path}/docs/working-style.md`:

- If product `AGENTS.md` + harness pointer exist → **do not** re-ask stack, surfaces, or features vs shared UI.
- **Obey Working style** in `AGENTS.md` (commits, language, scope, when to ask) — that is how we accelerate.
- Read product *what* from the repo; apply modular *how* from the harness.
- Ask only if required *what* is still blank, or the human requests a stack/layout/working-style change.
- If the human corrects process (**memory discipline**): same turn patch `AGENTS.md` Working style — chat-only “ok” is a **FAIL** (see `working-style.md`).
- Layout deviations require a product ADR (`templates/product/docs/layout-exception.md.template`), not ad-hoc folder invention.
- Do **not** run stack materialization on routine features — that is scaffold-only.

## Before coding

1. Load product `AGENTS.md`, `docs/context-loading.md`, `docs/bme-harness.md`.
2. From `{harness_path}/docs/`: `agent-contract.md`, `working-style.md`, `profiles/modular-architecture.md`, `solid-principles.md`, `coding-standards.md`.
3. Load `repo-structure.md` / FE or BE reference docs only if the task needs them.
4. Restate a short plan (files + approach) when the change is non-trivial.

## Rules

- **Surgical diffs** — minimum change that delivers the request.
- Compositions → feature folders; atoms → shared UI; domain logic → domain modules (unless a layout-exception ADR says otherwise).
- Thin HTTP handlers: validate → domain → DTO.
- TypeScript; Zod at boundaries; no privileged clients in UI.
- Match local style; no drive-by renames or format-only churn.

## Done when (fail-closed)

- [ ] Acceptance criteria met
- [ ] Modular placement respected (or ADR cited)
- [ ] Working style obeyed (e.g. no unsolicited commit/push)
- [ ] If process was corrected this turn → `AGENTS.md` Working style **was patched** (not chat-only)
- [ ] No structure / stack re-interview when product context already exists
- [ ] Types/lint clean for touched packages when practical
- [ ] Product docs updated if boundaries/behavior changed
- [ ] No invented APIs or unchecked speculative files
