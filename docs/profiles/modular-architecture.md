# Profile: modular architecture

**Status:** active (default for BME repos).  
**Id:** `modular`

## Intent

Organize product code by **features / domains** (modules) with clear ownership — not by sprawling layer-only trees that mix domains.

## How we structure repos (current)

### Web apps (monorepo → always modular)

In a **monorepo**, modularity is mandatory: features/domains + shared atomic UI + SOLID. How surfaces are packaged is a **per-project** choice:

| Surface style | Meaning | Who decides |
|---------------|---------|-------------|
| **Separate apps** | Multiple deployable apps under `apps/*` (e.g. web, admin, landing) sharing `packages/*` at build time | Product repo |
| **MFE** | Micro-frontends composed at runtime (federation / host+remotes / etc.) | Product repo, if needed |
| **Single app** | One deployable with `features/<domain>` inside | Product repo |

The harness does **not** mandate MFE. Default BME pattern today: **multi-app monorepo** (separate apps + shared packages). MFE only when the product explicitly adopts it.

Regardless of separate apps vs MFE vs single app:

1. **Modular by features / domains** — each feature owns UI composition, hooks, and domain entrypoints (`features/<domain>` or `packages/<domain>`).
2. **Shared atomic UI module** — cross-project primitives (`Button`, `Input`, `Badge`, …) in e.g. `packages/ui`.
3. **Styling framework is a project choice** (Tailwind, etc. — **not** fixed by the harness) — wired into shared UI; features import atoms, they do not re-skin primitives ad hoc.
4. **Apps / hosts / routes orchestrate** — no business authority in presentational atoms.

```txt
apps/ or app/ or hosts+remotes/   # project chooses packaging
features/<domain>/                # (or packages/<domain>/) always
packages/ui/ or modules/ui/       # atomic shared UI always
```

### Mobile

Same pattern as web:

1. **Modular by features / domains**
2. **Shared atomic UI module** — primitives reused across the app (`Button`, `Input`, `ListItem`, …)
3. **Styling / UI kit is a project choice** (e.g. NativeWind, Restyle, StyleSheet conventions) — wired into the shared UI module; features import atoms from there
4. **App shell / navigation orchestrates** features — no business authority in atoms

```txt
app/ or src/               # navigation, app shell — orchestration
features/<domain>/         # feature / domain modules
packages/ui or src/ui/     # atomic shared components
```

## Backend (modular + TypeScript always)

Same modular rules as frontend — **by domain/capability**, not a dump of routes with inline logic.

1. **TypeScript everywhere** on the backend (BFF, domain packages, workers, Edge when the runtime allows TS). No new `.js` / untyped backend sources.
2. **Domain modules** own use-cases, repositories/ports, and invariants (`packages/<domain>` or `server/<domain>` / `features/<domain>/server`).
3. **Thin HTTP** — Route handlers / server actions / ingress entrypoints only validate → call domain modules → return DTOs.
4. **Integrations isolated** — provider SDKs behind adapter modules; domain depends on ports (SOLID D).
5. **Shared contracts** — Zod/DTOs in a contracts module when multiple runtimes share shapes.

See `../backend-architecture.md` (reference, on-demand). Product repos own concrete runtime splits (BFF vs ingress vs workers).

## SOLID

Design bar: **`../solid-principles.md`**. Modular layout is how we apply SOLID in practice (S/I via feature vs shared UI / domain split; D via ports at edges).

## Principles

1. **Feature / domain = ownership unit** — bounded capability with a public API; consumers use only that API.
2. **One-way dependencies** — apps → features/domains → shared UI / contracts. No cycles. Shared UI never imports features or apps.
3. **UI atoms have no business authority** — primitives render and capture input; rules live in feature/server domain modules.
4. **Atoms in shared; compositions in features** — do not dump domain screens into the shared UI package.
5. **Backend in TypeScript + modular domains** — see section above.
6. **Shared contracts** — Zod/DTOs in a contracts module when multiple runtimes share shapes.
7. **Integrations isolated** — provider adapters live in dedicated modules; features do not embed raw provider SDKs in UI trees.
8. **Thin HTTP** — handlers validate → call domain modules → return DTOs.

## Repo variants

### Monorepo (multi-app web)

```txt
apps/                 # deployable surfaces (orchestrate features)
packages/
  ui/                 # atomic shared components + project styling
  <domain>/           # optional domain packages
  shared/             # contracts / DTOs
docs/
docs/bme-harness.md   # pointer — standards stay in local bme-harness
AGENTS.md
```

### Single app (web)

```txt
app/                  # routes (App Router)
features/<domain>/    # feature / domain modules
modules/ui/           # atomic shared components (or packages/ui)
docs/
docs/bme-harness.md
AGENTS.md
```

## Layering (inside a feature / domain)

```txt
public API (exports)
  → application / use-cases
  → domain rules
  → adapters (db, http, providers)
```

Not every feature needs all layers — keep it proportional.

## AI agents (when present)

- Models **never** talk to the DB directly.
- Side effects go through **tools** with schemas and allowlists.
- Tool implementations live in domain modules; orchestrators compose them.
- Product repos own AI runtime details (queues, channels, evals).

## Related harness docs

- `../repo-structure.md`
- `../frontend-architecture.md`
- `../backend-architecture.md`
- `../coding-standards.md`

## Components (practical)

| Kind | Put it here | Not here |
|------|-------------|----------|
| Page section / screen / domain UI | `features/<domain>/` (or `apps/<app>/features/<domain>/`, or product map e.g. `components/sections/`) | Shared UI package |
| Atom / primitive | Shared UI (`packages/ui`, `modules/ui`, `components/ui`) | Feature folders as one-off copies |
| Server use-case / repo | Domain package or `features/<domain>/server` | Client components |
| Route / layout wiring | `app/` or `apps/<app>/app` | Inside atoms |

If the product `AGENTS.md` maps harness names to local paths (e.g. sections → features), follow that map.

## Other profiles

Not in use today. Keep structuring with **this** modular doc until a new profile is explicitly adopted.
