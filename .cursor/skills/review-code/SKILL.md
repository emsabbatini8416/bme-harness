---
name: review-code
description: >-
  Review a diff or PR for modular boundaries, coding standards, and AI Fluency
  Diligence. Use when asking for a code review, PR checklist, or PASS/FAIL
  gate before merge.
---

# Review code

## Fluency stance

- **Discernment:** evaluate correctness, structure, and risk — not style bikesheds.
- **Diligence:** flag secrets, missing tests for money/auth paths, and doc drift.
- **Delegation:** recommend human follow-up for irreversible or high-risk items.

## Load

1. Product `AGENTS.md`, `docs/context-loading.md`.
2. `{harness_path}/docs/profiles/modular-architecture.md`, `solid-principles.md`, `coding-standards.md`, `security.md`.
3. Product domain docs for the touched surface.
4. `{harness_path}/docs/ai-fluency.md` when judging AI-assisted changes.

## Checklist

- [ ] Scope matches the request (no unrelated refactors)
- [ ] Dependency direction OK (`apps` → packages; shared UI has no domain authority)
- [ ] No privileged clients / secrets in client bundles
- [ ] Thin handlers; domain logic in modules
- [ ] Zod (or equivalent) at HTTP / tool boundaries when applicable
- [ ] Tests cover the risk for non-trivial logic
- [ ] Docs updated when boundaries/behavior changed
- [ ] No live secrets or PII in the diff

## Output

Short **PASS / FAIL** with evidence (paths). List must-fix vs nice-to-have. Do not rewrite the whole PR unless asked.
