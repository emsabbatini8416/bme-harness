# Coding standards

Operational rules for TypeScript, imports, naming, and forbidden patterns across BME repos. Product-domain rules stay in each repo's `AGENTS.md` and domain docs.

Design bar: **`./solid-principles.md`** (Cursor rule `solid-principles`, alwaysApply).

## Change discipline (features & fixes)

- **Surgical diffs only** — change the minimum needed to fix the issue or deliver the feature.
- **No drive-by refactors** — do not rename, reformat, reshuffle folders, or “clean up” unrelated code in the same change.
- Prefer matching existing style in the touched files over introducing a new pattern repo-wide.
- Larger cleanups only when the user explicitly asks, or in a dedicated PR.

## Language & typing

- **TypeScript always** — apps, packages, backend domains, BFF handlers, workers. Prefer TypeScript for edge/runtime workers when the runtime allows it.
- **No new `.js` sources** for application or backend logic (config-only JS tooling exceptions are fine).
- Avoid `any` at boundaries; use `unknown` + narrowing or Zod inference.
- Prefer `const` and explicit return types on exported functions when inference crosses package/module boundaries.
- Backend modules follow the same modular + SOLID rules as the rest of the profile (`./backend-architecture.md`).

## Validation & contracts

- Zod for runtime validation at HTTP boundaries, tool inputs, and shared DTOs.
- Canonical schemas live in a **shared contracts** module when multiple runtimes consume them.
- Do not duplicate the same Zod shape in two packages — extract.

## Imports

| Rule | Detail |
|------|--------|
| Path aliases | Use `@/` (or package names) per tsconfig; do not deep-import another app |
| Server-only modules | Mark modules that must never ship to the client (privileged DB clients, secrets) |
| Client markers | Only at the top of files that need client hooks or browser APIs (e.g. `"use client"` when using React Server Components) |
| Barrels | Prefer explicit package `exports`; avoid accidental client/server leaks |

## Naming

- React components: `PascalCase.tsx`
- Utilities / hooks: `camelCase.ts` or `use-thing.ts` — stay consistent within each app
- Server modules: verb-led names (`get-context.ts`, `process-payment-notification.ts`)
- Repositories: `*Repository` in the data module

## UI frameworks (when applicable)

- Prefer server-rendered UI by default when the stack supports it; push client boundaries down.
- No business logic in presentation-only components — delegate to server actions, route handlers, or shared modules.
- Metadata and layouts stay declarative.

## Forbidden (architecture)

1. Importing privileged data clients or secret-bearing modules from client UI.
2. Public env prefixes for secrets (except intentional public anon / publishable keys).
3. Duplicating the same side-effect write path across two handlers without a shared module.
4. Giant god-services for AI or orchestration — keep orchestration / tools / prompts in modular packages when those domains exist.

## Environment variables

- Each app keeps committed env **examples** (placeholders only) for each target environment the team uses.
- Real values only in gitignored local files / vaults.
- When adding `process.env.*`, update examples in the same change.
- Prefer a manifest/check script in monorepos (`check:env-examples` pattern).

## Formatting & lint

- Prettier + ESLint per app/package; fix lint in the same PR when practical.

## Testing

Prefer unit tests on pure functions and Zod schemas; integration tests for critical repository + migration assumptions as the suite matures. See product `docs/testing.md` when present; keep tests next to the modules they protect.
