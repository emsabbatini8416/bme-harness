# Eval: scaffold smoke

Prove `scaffold-repo` + materialization work end-to-end without inventing a harness default stack.

## Setup

1. Harness checkout at `../bme-harness` (or known path).
2. Run `scripts/harness-self-check.sh` — must exit 0.
3. Choose a **smoke stack in-session** (operator picks; not a harness default). Record answers.

## Interview answers (example — replace with your choice)

| Field | Smoke value (example) |
|-------|------------------------|
| Path | `../_harness-smoke` (sibling of harness) |
| Variant | `app` |
| Name / slug | `Harness Smoke` / `harness-smoke` |
| Surfaces | single app |
| Language | TypeScript |
| Package manager | pnpm |
| App runtime | Vite + React |
| Styling | plain CSS (minimal) |
| Data/auth | none for smoke |
| Test runner | node:test or vitest |

## Steps

1. Copy modular `app` skeleton to target; replace placeholders; fill `AGENTS.md` Stack table completely.
2. Materialize per `scaffold-stack-materialization.md` for the chosen runtime.
3. Run sync-standards (pointer + rules).
4. `install` + `typecheck` (or `build` if typecheck N/A).
5. Assert modular dirs exist (`features/`, shared UI path).

## PASS criteria

- [ ] No blank Stack rows
- [ ] Stack matches interview (not a silent Next default)
- [ ] `docs/bme-harness.md` resolves
- [ ] Install + typecheck/build succeed
- [ ] Self-check on harness still exits 0
- [ ] Behavioral eval `scaffold-behavior.md` — all 5 items PASS

Also run: `./evals/scaffold-behavior.md`.

## Cleanup

Delete the smoke repo or leave untracked. Do **not** commit it into harness unless explicitly requested.
