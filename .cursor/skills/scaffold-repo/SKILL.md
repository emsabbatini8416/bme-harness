---
name: scaffold-repo
description: >-
  Scaffold a new BME product repo from modular templates (features + shared UI).
  Use when creating a repository, "arma un app", bootstrap from harness, monorepo
  or single-app under the modular profile. Fail-closed closed interview: tech and
  working style must be answered by the human — never invent stack. Then
  materialize and sync.
---

# Scaffold repo

**Profile today: `modular` only.** Do not scaffold unused future profiles.

Follow `{harness_path}/docs/agent-contract.md`, `{harness_path}/docs/working-style.md`, and `{harness_path}/docs/scaffold-stack-materialization.md`.

## Intent

1. Apply modular shape **without** asking for folder conventions.
2. Run a **fail-closed interview** (product + tech + working style). **HARD STOP** if required answers are missing — do not copy skeleton or invent stack.
3. Copy skeleton → write `AGENTS.md` (stack + working style) → **materialize** → **sync-standards**.

## HARD STOP (non-negotiable)

**Do not** create files, assume a framework, or “be helpful” with a default stack if any required interview field is blank.

If the human skips or says “vos elegí”:

1. Refuse to invent.
2. Re-ask only the missing fields.
3. Resume only when every required field is filled.

Forbidden: “I’ll use Vite/Next/Expo so we can continue.”

## Closed interview (ask only what’s missing)

Ask in **open questions**. Do **not** present a framework menu (no “Next vs Vite vs Expo?” as the first tech question).

| # | Ask (open) | Persist |
|---|------------|---------|
| 1 | **Target path** | filesystem |
| 2 | **Variant** — `monorepo` or `app` | template |
| 3 | **Product name** (+ slug if naming applies) | `AGENTS.md` |
| 4 | **What are we building?** (one sentence: problem / surface) | `AGENTS.md` vision |
| 5 | **Surfaces** — separate apps / single app / MFE (their words) | `AGENTS.md` |
| 6 | **Tech block** (required — see below) | Stack table |
| 7 | **Working style** (required — see below) | Working style section |

### Tech block — problem then runtime (no menu)

Order matters:

1. Language — confirm (TypeScript strongly preferred; they must say).
2. Package manager — they name it (`pnpm` may be *mentioned* as common, never forced).
3. **App runtime(s)** — open: “What runtime/framework should this use?” They name it. Do not list options unless they ask for examples.
4. Styling / UI kit — they name it (or “none yet”).
5. Data / auth / backend ingress — they name it (or “none for now”).
6. Test runner — they name it.

Blank → HARD STOP / re-ask. Recipes in `scaffold-stack-materialization.md` apply **only after** they named the runtime.

### Working style block (accelerate later chats)

Open questions; persist in `AGENTS.md`:

- Reply language (e.g. Spanish) / docs language (e.g. English)
- Commits: only when asked? Pushes?
- Scope: surgical only? Ask before expanding?
- Speed vs polish preference
- When the agent must stop and ask
- Anything else: “How do you want me to work with you in this repo?”

**Do not ask:** features vs shared UI, SOLID, modular yes/no.

Layout exception: only if they explicitly reject modular — then ADR path after scaffold.

## Structure to create (skeleton — always)

| Path | Role |
|------|------|
| `apps/*` or `app/` / `src/` | Orchestration (stack in materialize) |
| `features/<domain>/` | Feature compositions |
| `packages/ui` or `modules/ui` | Atomic shared UI |
| `packages/shared` (monorepo) | Contracts stub |
| `docs/`, `AGENTS.md` | Product + working style |
| `docs/bme-harness.md` | After sync |

## Steps

1. Interview until **complete** (HARD STOP if not).
2. Copy `templates/repo/modular/<variant>/`.
3. Replace placeholders; drop `.template` suffixes; fill Stack + Working style (no `{{…}}` left, no `…` placeholders).
4. Materialize stack per interview only (`scaffold-stack-materialization.md`).
5. **sync-standards**.
6. Point context-loading at contract + fluency + working-style doc.
7. Run behavioral eval `{harness_path}/docs/evals/scaffold-behavior.md` (all 5 checks PASS) and note evidence.
8. Verify Done when. No commit unless Working style / user says to commit.

## Done when (fail-closed)

- [ ] No HARD STOP fields blank; Stack + Working style fully written
- [ ] No leftover `{{PLACEHOLDER}}` or “Fill in” / “…” in Stack rows
- [ ] Skeleton dirs present; stack materialized; scripts wired as applicable
- [ ] `docs/bme-harness.md` present; day-to-day loads agent-contract
- [ ] Stack matches **their** answers — not an agent default
- [ ] Working style present so later chats can accelerate without re-asking process
- [ ] **`docs/evals/scaffold-behavior.md` — all 5 items PASS** (open runtime, HARD STOP, working style, no invented default, memory path)
