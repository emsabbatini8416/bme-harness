---
name: debug-issue
description: >-
  Reproduce and fix a failing behavior or test with evidence-first debugging.
  Use when investigating bugs, CI failures, or unexpected runtime errors.
  Follows AI Fluency Description and Discernment.
---

# Debug issue

## Fluency stance

- **Description:** capture observed vs expected, repro steps, and environment.
- **Discernment:** prefer evidence (logs, failing test, stack) over guessing.
- **Delegation:** stop and ask when the fix needs prod access or secret rotation.
- **Diligence:** leave a regression test when practical.

## Process

1. Restate the bug: observed, expected, scope.
2. Reproduce with the smallest command or test.
3. Form 1–2 hypotheses; gather evidence before large edits.
4. Fix with a surgical diff; avoid drive-by refactors; respect modular placement from product `AGENTS.md`.
5. Re-run the failing test / repro; add coverage if missing.

## Load

- Product `AGENTS.md` + relevant product docs for the failing surface.
- `{harness_path}/docs/agent-contract.md`, `coding-standards.md`, `observability.md` (correlation / no secrets in logs).

## Memory

Obey product Working style. On process correction → patch `AGENTS.md` Working style same turn.

## Done when (fail-closed)

- [ ] Repro no longer fails (command/evidence noted)
- [ ] Regression test or clear manual verification noted
- [ ] Root cause explained in one short paragraph
- [ ] Surgical diff only — no unrelated refactors
- [ ] No secrets logged or committed
- [ ] Process corrections (if any) written into `AGENTS.md` Working style
