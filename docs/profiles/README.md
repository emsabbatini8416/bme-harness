# Architecture profiles

| Id | Status | Doc |
|----|--------|-----|
| `modular` | **active (only profile in use today)** | [modular-architecture.md](./modular-architecture.md) |
| others (e.g. event-driven) | future | Add when needed — do not invent structure for unused profiles |

Child repos set `architecture_profile: modular` in `docs/bme-harness.md` unless you deliberately adopt another profile later.

**Today:** always structure repos and components per **`modular-architecture.md`** + **`../repo-structure.md`**.
