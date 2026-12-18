# AI Fluency (BME harness)

How humans and agents collaborate when building software. Based on the **AI Fluency Framework** (4Ds): Delegation, Description, Discernment, Diligence.

This is **how we use AI while coding**. Product AI runtimes (sales agents, tools, queues) stay in the product repo.

## Modes of work

| Mode | Meaning | Typical Cursor use |
|------|---------|-------------------|
| **Automation** | AI executes a bounded task from clear instructions | “Implement this skill / fix this test” |
| **Augmentation** | Human + AI iterate as partners | Design a module, refine an API |
| **Agency** | AI works with tools under standing rules | Agent mode with repo skills + harness docs |

## The 4Ds

### Delegation — what AI should (and should not) do

- Prefer AI for boilerplate, refactors within a clear plan, tests for known behavior, doc sync.
- Keep human ownership for product vision, irreversible ops (prod deploy, secret rotation), and ambiguous scope.
- Prefer **surgical diffs**; no drive-by refactors (`./coding-standards.md`).
- Ask before expanding scope beyond the request.
- Follow `./agent-contract.md` and `./working-style.md`: ask product *what* + working style once; do not renegotiate modular *how* on routine tasks; obey stored Working style to accelerate.

### Description — communicate clearly with the agent

- Load the minimum useful context: product `AGENTS.md`, `docs/context-loading.md`, `{harness_path}/docs` modular docs + `agent-contract.md`.
- State goal, constraints, acceptance criteria, and which apps/packages are in scope.
- Point at skills when the task matches (`implement-code`, `test-code`, `review-code`, `debug-issue`).
- Prefer concrete file paths and expected behavior over vague “make it better.”

### Discernment — evaluate AI output critically

- Check dependency direction, thin handlers, no privileged clients in UI.
- Run tests / typecheck for the touched surface before calling the work done.
- Reject invented APIs, secrets in examples, or docs that contradict the harness pointer.
- Use product governance agents (when the product defines them) for domain PASS/FAIL reviews.

### Diligence — responsible use and accountability

- The human remains accountable for merged code and shipped behavior.
- Never commit live secrets; keep env examples as placeholders.
- Update product docs in the same change when behavior or boundaries move.
- Be transparent when AI authored substantial changes; verify before push.

## Harness skills (classic playbooks)

| Skill | Use when |
|-------|----------|
| `scaffold-repo` | Create a new modular repo (closed tech interview + materialize) |
| `sync-standards` | Link product → local harness |
| `implement-code` | Feature or fix implementation |
| `test-code` | Add or harden tests |
| `review-code` | Review a diff for modular + fluency bar |
| `debug-issue` | Reproduce and fix a failing behavior |

Harness-only agent template: `agents/harness-docs-reviewer.md` (pointer / no-mirror). Domain governors live in the **product** `agents/` when needed.

## Related

- `./agent-contract.md`
- `./working-style.md`
- `./scaffold-stack-materialization.md`
- `./coding-standards.md`
- `./profiles/modular-architecture.md`
- `./harness-sync-discipline.md`
- `./getting-started.md`
- `./harness-excellence-checklist.md`
