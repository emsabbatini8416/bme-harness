# Scaffold — stack materialization

**Input = closed interview answers only.** The harness never chooses a default framework.

After the modular **skeleton** is copied, the agent **materializes** the user’s stack into that layout. Recipes below are **playbooks** (how to place a family), not “BME uses X.”

## Placement rules (always)

| Concern | Where |
|---------|--------|
| Framework / app shell / routes | `apps/<surface>/` (monorepo) or `app/` / `src/` (single-app variant) |
| Feature compositions / screens | `features/<domain>/` or `apps/<surface>/features/<domain>/` |
| Atomic UI + project styling | `packages/ui` or `modules/ui` / `components/ui` only |
| Shared contracts (Zod/DTOs) | `packages/shared` (monorepo) or `shared/` |
| Domain / backend modules | `packages/<domain>` or `features/<domain>/server` |
| Product context | `AGENTS.md` + `docs/` |

**Never** put domain screens inside shared UI. **Never** leave the Stack table blank.

## Minimal scripts (after materialize)

Root and/or each deployable must expose what the chosen tooling supports:

| Script | Role |
|--------|------|
| `dev` | Local develop |
| `build` | Production build |
| `lint` | Lint |
| `typecheck` | `tsc --noEmit` (or equivalent) |
| `test` | Unit / integration runner from interview |

If a script does not apply yet, document why in `AGENTS.md` — do not fake green CI.

## Package manager

Use the **interview** choice. If `pnpm` + monorepo: fill `pnpm-workspace.yaml` from the skeleton template. If another manager: remove unused templates and write the equivalent workspace config.

## Recipe: Next.js (App Router)

*Only when the user chose Next.*

1. Init the app under `apps/<surface>/` (or single-app root `app/` routes) via official create flow or equivalent.
2. Point imports: features from `features/*` or `apps/<surface>/features/*`; atoms from `packages/ui`.
3. Wire styling (Tailwind, etc.) **into** `packages/ui` / shared UI entry — features import atoms.
4. Keep route files thin: compose features; no domain authority in `packages/ui`.
5. Ensure `dev` / `build` / `lint` / `typecheck` / `test` scripts exist.

## Recipe: Vite + React

*Only when the user chose Vite+React.*

1. Place Vite app in `apps/<surface>/` or single-app `src/` + Vite config at that package root.
2. Same modular import rules as Next.
3. Shared UI owns styling tokens / atoms; features own pages/views.
4. Scripts as above (`vite`, `tsc`, test runner from interview).

## Recipe: Expo (mobile)

*Only when the user chose Expo.*

1. App shell / navigation in `apps/<surface>/` or single-app `app/` / `src/`.
2. `features/<domain>/` for screens and domain UI compositions.
3. Shared atoms in `packages/ui` (or `modules/ui`) with the chosen UI kit (NativeWind, etc.) wired there.
4. Scripts: Expo `start` / `build` equivalents + `typecheck` / `test`.

## Recipe: Node API / BFF

*Only when the user chose a Node/TS API surface.*

1. Deployable under `apps/<api-name>/` or `packages/<api>/` with thin HTTP ingress.
2. Domain logic in `packages/<domain>` — handlers validate → domain → DTO (`docs/backend-architecture.md`, `api-conventions.md`).
3. No privileged secrets in client apps; adapters at edges.
4. Scripts: `dev` / `build` / `typecheck` / `test` (+ `lint`).

## Recipe: Other (user-named stack)

1. Use the stack’s **official** init / docs.
2. **Relocate** output into the modular map above.
3. Document exact versions and paths in product `AGENTS.md`.
4. Meet minimal scripts; wire styling only in shared UI.

## Anti-patterns

- Assuming Next (or any framework) without interview answers
- Leaving a skeleton with no runnable stack after scaffold
- Screens inside `packages/ui`
- Copying harness stack recipes into product as “standards” that override `AGENTS.md`

## Related

- `./agent-contract.md`
- `./profiles/modular-architecture.md`
- `./repo-structure.md`
- Skill: `scaffold-repo`
