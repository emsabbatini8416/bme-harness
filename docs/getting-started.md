# Getting started — orchestrator

**Active profile today: `modular` only.** The harness teaches how to **structure the repo and components** for that profile. Other profiles are future options — ignore them unless you add them later.

Goal: once linked, on a **feature** or **fix**, the agent applies modular layout + SOLID + shared UI without re-explaining structure.

## Mental model

1. **Harness** = how to structure (repo, features, shared UI, backend modules) under **modular**.
2. **Product repo** = stack and domain once in `AGENTS.md` (chosen in scaffold interview — **no harness default**).
3. **Day-to-day** = alwaysApply rules + `context-loading` defaults → code in the right folders.
4. **Agent contract** = ask product *what* (incl. tech) + **working style** once (HARD STOP if blank); apply *how* always; obey Working style every task (`./agent-contract.md`, `./working-style.md`).

## How to structure (modular)

| Piece | Where |
|-------|--------|
| Deployable surface(s) | `apps/*` or single `app/` / `src/` |
| Features / domains | `features/<domain>/` or `apps/<app>/features/<domain>/` |
| Shared atomic UI | `packages/ui` or `modules/ui` / `components/ui` — Button, Input, … only |
| Domain / backend | packages or `features/<domain>/server` — TypeScript |
| Product context | `AGENTS.md` + local `docs/` |

Detail: `docs/profiles/modular-architecture.md` + `docs/repo-structure.md`.

## From scratch

1. Repo name: `docs/repo-naming.md` (when applicable).
2. Skill **`scaffold-repo`** → fail-closed interview (path, variant, name, vision, surfaces, **open tech**, **working style**) → profile **`modular`**. No framework menu; no inventing stack.
3. Copy skeleton → fill `AGENTS.md` (Stack + Working style) → **materialize** stack (`docs/scaffold-stack-materialization.md`).
4. **`sync-standards`** → writes `docs/bme-harness.md` (pointer to the local checkout). **Does not** copy the harness docs tree into the product.
5. Run behavioral eval `docs/evals/scaffold-behavior.md` (5 checks) after scaffold.
6. Run `scripts/harness-self-check.sh` on the harness checkout when changing harness itself.

Do **not** ask features vs shared UI at scaffold — that is the modular default. Do **not** invent a framework.

## Later: feature or fix

Use skill **`implement-code`** (or `test-code` / `debug-issue` as needed). Load modular + SOLID + `ai-fluency.md` + `agent-contract.md` (+ repo-structure if adding folders/components). Put **compositions** in features; **atoms** only in shared UI. Do **not** re-interview stack or layout unless the human changes them. Do **not** load materialization playbooks for routine work.

## Canonical reading

| Order | Doc |
|-------|-----|
| 1 | This file |
| 2 | `docs/agent-contract.md` |
| 3 | `docs/working-style.md` |
| 4 | `docs/scaffold-stack-materialization.md` (scaffold only) |
| 5 | `docs/ai-fluency.md` |
| 6 | `docs/profiles/modular-architecture.md` |
| 7 | `docs/repo-structure.md` |
| 8 | `docs/solid-principles.md` |
| 9 | `docs/coding-standards.md` |
| 10 | `docs/repo-naming.md` |
| 11 | `docs/context-contract.md` |
| 12 | `docs/harness-excellence-checklist.md` |

Reference (FE quality, BE, …) only when the task needs them. Classic skills: `implement-code`, `test-code`, `review-code`, `debug-issue`.
