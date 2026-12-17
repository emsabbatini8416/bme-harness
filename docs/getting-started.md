# Getting started — orchestrator

**Active profile today: `modular` only.** The harness teaches how to **structure the repo and components** for that profile. Other profiles are future options — ignore them unless you add them later.

Goal: once linked, on a **feature** or **fix**, the agent applies modular layout + SOLID + shared UI without re-explaining structure.

## Mental model

1. **Harness** = how to structure (repo, features, shared UI, backend modules) under **modular**.
2. **Product repo** = stack and domain once in `AGENTS.md` (Tailwind, Next, etc.).
3. **Day-to-day** = alwaysApply rules + `context-loading` defaults → code in the right folders.

## How to structure (modular)

| Piece | Where |
|-------|--------|
| Deployable surface(s) | `apps/*` or single `app/` |
| Features / domains | `features/<domain>/` or `apps/<app>/features/<domain>/` |
| Shared atomic UI | `packages/ui` or `modules/ui` / `components/ui` — Button, Input, … only |
| Domain / backend | packages or `features/<domain>/server` — TypeScript |
| Product context | `AGENTS.md` + local `docs/` |

Detail: `docs/profiles/modular-architecture.md` + `docs/repo-structure.md`.

## From scratch

1. Repo name: `docs/repo-naming.md` (when applicable).
2. Skill **`scaffold-repo`** → profile **`modular`** + variant `monorepo` or `app`.
3. Fill product `AGENTS.md` (vision, stack, surfaces).
4. **`sync-standards`** → writes `docs/bme-harness.md` (pointer to the local checkout). **Does not** copy the harness docs tree into the product.

## Later: feature or fix

Use skill **`implement-code`** (or `test-code` / `debug-issue` as needed). Load modular + SOLID + `ai-fluency.md` (+ repo-structure if adding folders/components). Put **compositions** in features; **atoms** only in shared UI.

## Canonical reading

| Order | Doc |
|-------|-----|
| 1 | This file |
| 2 | `docs/ai-fluency.md` |
| 3 | `docs/profiles/modular-architecture.md` |
| 4 | `docs/repo-structure.md` |
| 5 | `docs/solid-principles.md` |
| 6 | `docs/coding-standards.md` |
| 7 | `docs/repo-naming.md` |
| 8 | `docs/context-contract.md` |

Reference (FE quality, BE, …) only when the task needs them. Classic skills: `implement-code`, `test-code`, `review-code`, `debug-issue`.
