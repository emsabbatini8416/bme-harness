# Working style — remember how this human builds

**Goal:** accelerate delivery by loading standing preferences once, then executing without re-learning them every chat.

Working style is **product (or operator) context**, not a harness default. Capture it at scaffold (or when the human corrects the agent) and keep it in the repo.

## Where it lives

| Location | Role |
|----------|------|
| Product `AGENTS.md` → **Working style** section | Always-on memory for agents in this repo |
| Optional `docs/working-style.md` | Longer notes if the section grows |
| Harness `docs/ai-fluency.md` + `agent-contract.md` | How to collaborate; not personal taste |

## What to capture (interview / corrections)

Ask in **open form** (no multiple-choice menus). Persist verbatim enough to act:

- Communication language (e.g. Spanish replies, English docs)
- Commit / PR policy (e.g. commit only when asked; never push unless asked)
- Scope discipline (surgical diffs; ask before expanding)
- Speed vs depth (ship thin vertical slice vs full polish)
- When to stop and ask (secrets, prod, ambiguous product calls)
- Preferred skills for routine work (`implement-code`, etc.)
- Review bar (strict PASS/FAIL vs soft suggestions)

## Memory discipline (fail-closed) — point 2

Working style is **durable memory**. Ignoring a process correction is a **contract failure**.

### Triggers (any of these → must update)

- “De ahora en más…”, “siempre…”, “nunca…”, “preferí…”, “no vuelvas a…”
- Explicit policy on commits, push, language, scope, asking, review bar
- Human rejects how the agent worked (process), not just the code diff

### Procedure (same turn)

1. **Acknowledge** the preference in one short line.
2. **Patch** product `AGENTS.md` → **Working style** table (create the section if missing).
3. **Obey** it for the rest of the task and future tasks.
4. If the change is long-form, also add/update product `docs/working-style.md` and link it from `AGENTS.md`.

Do **not** only say “ok” in chat. **Chat-only acknowledgment without editing `AGENTS.md` is a FAIL.** If `AGENTS.md` was not updated, the task is **not done**.

### Anti-patterns

- Remembering only in the current chat thread (chat-only memory)
- Waiting for “update the docs” — updating Working style **is** the work when process changes
- Inventing preferences the human did not state
- Skipping the same-turn patch after a clear process correction

## Agent rules

1. **Load** Working style on every feature/fix (with `AGENTS.md`).
2. **Obey** it over generic helpfulness (e.g. do not commit if policy says “only when asked”).
3. **Update** on every process correction (procedure above).
4. **Do not** invent working-style preferences. If missing at scaffold → ask; if missing mid-task and it blocks → ask once, then write it down.

## Acceleration loop

```txt
Human states preference → write AGENTS.md Working style
     → later tasks load it → fewer questions → faster delivery
     → correction → update Working style again (same turn)
```

## Related

- `./agent-contract.md`
- `./ai-fluency.md`
- `./evals/scaffold-behavior.md`
- Skill: `scaffold-repo` (captures at bootstrap)
- Skill: `implement-code` (obeys + updates day-to-day)
