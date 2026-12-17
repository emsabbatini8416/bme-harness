# SOLID principles (BME harness)

Mandatory design bar for modules, features, and shared UI under the **modular** profile. Apply proportionally — do not invent ceremony for a three-file change.

## S — Single Responsibility

- One module / class / function has **one reason to change**.
- Features own a domain; shared UI owns atoms; handlers stay thin (validate → call → return).
- Split “god” services that mix persistence, provider I/O, and UI shaping.

## O — Open / Closed

- Extend behavior via new modules, composition, or clear extension points — not by editing unrelated features.
- Prefer adding a tool / adapter / feature folder over forking core loops.

## L — Liskov Substitution

- Implementations of an interface/port must honor the contract (no surprise side effects, weaker preconditions broken, or stronger postconditions ignored).
- Repository / port swaps (e.g. fake in tests) must be safe drop-ins.

## I — Interface Segregation

- Prefer small, purpose-specific APIs over fat “kitchen sink” modules.
- Features import only the shared UI / contracts they need — avoid mega-barrels that force unused deps.
- Tools and ports: narrow schemas; do not require callers to pass unrelated fields.

## D — Dependency Inversion

- High-level domain depends on **abstractions** (ports/interfaces), not on concrete DB/SDK details.
- Apps/features depend inward on domain APIs; adapters (db, HTTP, providers) implement those ports at the edges.
- UI atoms never depend on infrastructure; features depend on shared UI abstractions, not the reverse.

## Mapping to our layout

| SOLID | In practice here |
|-------|------------------|
| S | `features/<domain>` vs `packages/ui` vs thin handlers vs domain backend modules |
| O | New feature/adapter instead of patching unrelated domains |
| L | Ports/repositories interchangeable in tests |
| I | Thin public exports; no god packages |
| D | Domain → ports ← adapters; no UI → db |

Backend code is **TypeScript** and **modular by domain** — see `./backend-architecture.md`.

## Related

- `docs/profiles/modular-architecture.md`
- `./repo-structure.md`
- `./coding-standards.md`
