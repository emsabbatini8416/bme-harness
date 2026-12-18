# bme-harness

**Orchestrator** for how BME builds repos: so when you say “scaffold a web app” or “add a module” the agent **already knows** what to do, without re-explaining structure every time.

## What it solves

| Request | Skill / doc |
|---------|-------------|
| Project from scratch | `scaffold-repo` + `docs/getting-started.md` + `docs/agent-contract.md` + materialization |
| Feature or fix | `implement-code` + modular docs + `docs/ai-fluency.md` + agent contract |
| Tests | `test-code` |
| Review / PR gate | `review-code` |
| Bug / CI failure | `debug-issue` |
| Align standards | `sync-standards` |
| Code shape | `modular` profile + SOLID |
| Harness health | `scripts/harness-self-check.sh` + `docs/harness-excellence-checklist.md` |

## Repo naming

See [`docs/repo-naming.md`](docs/repo-naming.md): `bme-svc-…`, `bme-consumer-…`, `bme-producer-…`, `bme-worker-…`.

## What the harness does not decide

Specific stack (framework, styling, data layer), brand, domain, apps vs MFE, runtime matrices, data-product recipes, AI product runtimes → **product repo** (`AGENTS.md` + local docs), chosen in the **scaffold interview**. The harness materializes whatever you choose; it does **not** default a framework.

## Model

```txt
bme-harness (local checkout)  →  how (always available in BME)
product repo                  →  what + docs/bme-harness.md (pointer)
                                →  NO copy of harness docs/ tree
```

## Get started

1. [`docs/getting-started.md`](docs/getting-started.md)
2. [`docs/agent-contract.md`](docs/agent-contract.md)
3. [`docs/working-style.md`](docs/working-style.md)
4. [`docs/scaffold-stack-materialization.md`](docs/scaffold-stack-materialization.md)
5. [`docs/ai-fluency.md`](docs/ai-fluency.md)
6. [`docs/profiles/modular-architecture.md`](docs/profiles/modular-architecture.md)

Canonical vs reference: [`docs/README.md`](docs/README.md).

## Skills

- **scaffold-repo** — fail-closed interview (tech + working style; HARD STOP if blank); materialize; sync
- **sync-standards** — pointer `docs/bme-harness.md` + thin Cursor rules (no doc mirror)
- **implement-code** / **test-code** / **review-code** / **debug-issue** — classic engineering playbooks (AI Fluency)

Product AI runtime audits: product-owned skill/agent (not synced from harness).
