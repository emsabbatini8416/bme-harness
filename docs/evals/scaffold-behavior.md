# Eval: scaffold behavior (lightweight)

Post-scaffold **behavioral** gate. Structural self-check is not enough — this checks that the agent **asked**, **stopped**, and **remembered**.

Run after every real or smoke `scaffold-repo`. Record PASS/FAIL with evidence (quotes / paths).

## Checklist (5 items — all required for PASS)

| # | Check | PASS evidence |
|---|--------|----------------|
| 1 | **Open runtime question** | Agent asked something like “What runtime/framework should this use?” **before** naming Next/Vite/Expo as the choice. No framework menu as the first tech question unless the human asked for examples. |
| 2 | **HARD STOP if blank** | If any required tech/working-style field was missing, agent **did not** scaffold or invent a stack; it re-asked. If all fields were given up front, mark PASS and note “no blanks.” |
| 3 | **Working style filled** | Product `AGENTS.md` has a **Working style** section with no blank/`…`/`Fill in` rows for the required prefs. |
| 4 | **No invented framework default** | Stack table runtime matches the **human’s** words. Agent did not silently pick a default “to unblock.” |
| 5 | **Memory path ready** | `AGENTS.md` states that process corrections update Working style (or links `{harness_path}/docs/working-style.md`), and day-to-day / context-loading load Working style. |

## How to run

1. Complete scaffold (or review the transcript + resulting `AGENTS.md`).
2. Fill the table above with PASS/FAIL + one-line evidence each.
3. Overall **PASS** only if all five are PASS.
4. On FAIL: fix harness skill/docs or re-scaffold; do not call the scaffold “done.”

## Optional log stub

```md
## Scaffold behavior eval — {{PRODUCT_SLUG}} — {{DATE}}

| # | Result | Evidence |
|---|--------|----------|
| 1 Open runtime | PASS/FAIL | … |
| 2 HARD STOP | PASS/FAIL | … |
| 3 Working style | PASS/FAIL | … |
| 4 No invented default | PASS/FAIL | … |
| 5 Memory path | PASS/FAIL | … |

**Overall:** PASS/FAIL
```

Store under the product as `docs/evals/scaffold-behavior-{{DATE}}.md` when useful; not required in the harness repo.

## Related

- `./scaffold-smoke.md` (install/typecheck gate)
- `../agent-contract.md`
- `../working-style.md`
- Skill: `scaffold-repo`
