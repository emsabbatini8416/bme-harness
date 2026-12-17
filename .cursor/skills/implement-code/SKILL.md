---
name: implement-code
description: >-
  Implement a feature or bugfix with surgical diffs under the modular
  profile. Use when writing application code, adding a module, or applying a
  clear product change. Follows AI Fluency Delegation and Description.
---

# Implement code

## Fluency stance

- **Delegation:** implement the requested change only; do not expand scope.
- **Description:** confirm goal, acceptance criteria, and in-scope paths before editing.
- **Discernment:** verify the change against modular + coding standards.
- **Diligence:** no secrets; update product docs when behavior/boundaries change.

## Before coding

1. Load product `AGENTS.md`, `docs/context-loading.md`, `docs/bme-harness.md`.
2. From `{harness_path}/docs/`: `profiles/modular-architecture.md`, `solid-principles.md`, `coding-standards.md`.
3. Load `repo-structure.md` / FE or BE reference docs only if the task needs them.
4. Restate a short plan (files + approach) when the change is non-trivial.

## Rules

- **Surgical diffs** — minimum change that delivers the request.
- Compositions → feature folders; atoms → shared UI; domain logic → domain modules.
- Thin HTTP handlers: validate → domain → DTO.
- TypeScript; Zod at boundaries; no privileged clients in UI.
- Match local style; no drive-by renames or format-only churn.

## Done when

- [ ] Acceptance criteria met
- [ ] Types/lint clean for touched packages when practical
- [ ] Product docs updated if boundaries/behavior changed
- [ ] No invented APIs or unchecked speculative files
