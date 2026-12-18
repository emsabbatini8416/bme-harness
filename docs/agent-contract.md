# Agent contract — professional harness behavior

How agents must behave across BME repos. **Opinionated how + product what + remembered working style + documented escape hatches.**

## Layers

| Layer | Owns | Agent behavior |
|-------|------|----------------|
| **Harness** | *How*: modular layout, SOLID, coding, fluency, skills | **Apply.** Do not renegotiate folder conventions on every task. |
| **Product** | *What*: stack, domain, brand, surfaces, runtimes | **Ask once** if missing → write into product `AGENTS.md`. **Never invent stack.** |
| **Working style** | How this human wants the agent to operate in this repo | **Ask once** at scaffold (or on correction) → `AGENTS.md`; **obey** every task |
| **Escape hatch** | Explicit layout / profile exception | Only when the human requests a deviation → ADR in the product. |

## Bootstrap (`scaffold-repo`) — fail-closed

**HARD STOP:** if required interview fields are missing, do **not** scaffold, do **not** pick a framework “to unblock.” Re-ask only the blanks.

### Order (open questions — no framework menu)

1. **Target path**
2. **Variant** — `monorepo` | `app`
3. **Product name** (+ repo slug when naming applies)
4. **What are we building?** (one sentence)
5. **Surfaces** — their words (apps / single / MFE)
6. **Tech block** — language, package manager, then **open** “what runtime/framework?”, styling, data/auth, test runner
7. **Working style** — language, commit/push policy, scope discipline, speed vs polish, when to ask (see `./working-style.md`)

Persist **all** answers in `AGENTS.md`. No blank Stack or Working style rows. Recipes in `./scaffold-stack-materialization.md` run **only after** the human named the runtime.

Default profile is **`modular`**. Do **not** ask “features vs shared UI?”

### After interview

1. Copy modular skeleton.
2. Write `AGENTS.md` (stack + working style + surfaces).
3. Materialize chosen stack.
4. **sync-standards**.
5. Harness self-check when editing the harness itself.

## Day-to-day (features & fixes) — accelerate

If product `AGENTS.md` and harness pointer exist:

1. Load **Working style** + stack from `AGENTS.md` (do not re-interview).
2. Apply modular *how* from the harness.
3. Execute with the matching skill (`implement-code`, etc.).
4. If the human corrects *how you work* (“de ahora en más…”), **update Working style** in `AGENTS.md` **in the same turn** (chat-only “ok” = FAIL). See `./working-style.md` memory discipline.

Ask again only when required *what* is blank, or they explicitly change stack / surfaces / layout / working style.

Materialization docs = **scaffold only**.

## Escape hatch (layout exception)

Modular is the default. Deviation → confirm once → product ADR from `templates/product/docs/layout-exception.md.template` → link from `AGENTS.md`.

Do **not** invent a second harness profile until a real second product needs it.

## Anti-patterns

- Inventing stack or working style to “save time”
- Framework menus before an open runtime question
- Re-asking layout/stack/process every feature when already in `AGENTS.md`
- Copying harness docs into the product
- Ignoring Working style (e.g. committing when policy says only when asked)
- Acknowledging a process correction in chat without patching `AGENTS.md`

## Related

- `./working-style.md`
- `./getting-started.md`
- `./scaffold-stack-materialization.md`
- `./ai-fluency.md`
- `./context-contract.md`
- `./harness-sync-discipline.md`
- `./harness-excellence-checklist.md`
- `./evals/scaffold-behavior.md`
- Skills: `scaffold-repo`, `sync-standards`, `implement-code`
