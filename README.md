# bme-harness

**Orchestrator** for how BME builds repos: so when you say “scaffold a web app” or “add a module” the agent **already knows** what to do, without re-explaining structure every time.

## What it solves

| Request | Skill / doc |
|---------|-------------|
| Project from scratch | `scaffold-repo` + `docs/getting-started.md` |
| Feature or fix | `implement-code` + modular docs + `docs/ai-fluency.md` |
| Tests | `test-code` |
| Review / PR gate | `review-code` |
| Bug / CI failure | `debug-issue` |
| Align standards | `sync-standards` |
| Code shape | `modular` profile + SOLID |

## Repo naming

See [`docs/repo-naming.md`](docs/repo-naming.md): `bme-svc-…`, `bme-consumer-…`, `bme-producer-…`, `bme-worker-…`.

## What the harness does not decide

Specific stack (Tailwind, Next version, mobile kit), brand, domain, apps vs MFE, runtime matrices (BFF vs Edge), data-product recipes, AI product runtimes → **product repo** (`AGENTS.md` + local docs).

## Model

```txt
bme-harness (local checkout)  →  how (always available in BME)
product repo                  →  what + docs/bme-harness.md (pointer)
                                →  NO copy of harness docs/ tree
```

## Get started

1. [`docs/getting-started.md`](docs/getting-started.md)
2. [`docs/ai-fluency.md`](docs/ai-fluency.md)
3. [`docs/profiles/modular-architecture.md`](docs/profiles/modular-architecture.md)

Canonical vs reference: [`docs/README.md`](docs/README.md).

## Skills

- **scaffold-repo** — create a repo with BME shape
- **sync-standards** — pointer `docs/bme-harness.md` + thin Cursor rules (no doc mirror)
- **implement-code** / **test-code** / **review-code** / **debug-issue** — classic engineering playbooks (AI Fluency)

Product AI runtime audits: product-owned skill/agent (not synced from harness).
