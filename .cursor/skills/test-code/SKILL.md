---
name: test-code
description: >-
  Add or harden automated tests for a module or bug. Use when writing unit
  tests, fixing a failing suite, or locking regression coverage. Follows AI
  Fluency Discernment and Diligence.
---

# Test code

## Fluency stance

- **Delegation:** prefer tests next to the module under test; AI drafts, human owns the risk surface.
- **Description:** name the behavior under test and the failure mode to catch.
- **Discernment:** assert real contracts (Zod, pure functions, public APIs) — not implementation trivia.
- **Diligence:** do not weaken assertions to make CI green; no secrets in fixtures.

## Before writing tests

1. Load product `AGENTS.md` and any `docs/testing.md`.
2. Load `{harness_path}/docs/coding-standards.md`.
3. Identify the public API / pure function / schema under test.
4. Prefer the repo’s existing test runner and patterns (`node:test`, vitest, etc.).

## Rules

- Cover happy path + one meaningful failure / edge case minimum.
- Prefer deterministic tests (no network/clock flakiness unless mocked).
- Keep fixtures minimal; use placeholders for credentials.
- When fixing a bug: add a failing test first when practical, then fix.

## Done when

- [ ] New or updated tests fail without the fix / pass with it
- [ ] Suite for the touched package passes
- [ ] Assertions match product invariants (not brittle internals)
