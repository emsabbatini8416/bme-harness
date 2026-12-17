# Agent contract — professional harness behavior

How agents must behave across BME repos. **Opinionated how + product what + documented escape hatches.**

## Layers

| Layer | Owns | Agent behavior |
|-------|------|----------------|
| **Harness** | *How*: modular layout, SOLID, coding, fluency, skills | **Apply.** Do not renegotiate folder conventions on every task. |
| **Product** | *What*: stack, domain, brand, surfaces, runtimes | **Ask once** if missing → write into product `AGENTS.md`. |
| **Escape hatch** | Explicit layout / profile exception | Only when the human requests a deviation → ADR in the product. |

## Bootstrap (`scaffold-repo`)

Run a **closed interview** — ask only what is missing, then stop asking:

1. Target path  
2. Variant: `monorepo` | `app`  
3. Product name (+ repo slug when naming applies)  
4. Stack (framework, styling, data/auth as relevant)  
5. Surfaces (apps / single app / MFE)

Persist answers in product `AGENTS.md`. Default profile is **`modular`**. Do **not** ask “features vs shared UI?” — that is the modular profile.

Then copy templates, run **`sync-standards`**, point `docs/context-loading.md` at harness defaults.

## Day-to-day (features & fixes)

If product `AGENTS.md` and `docs/bme-harness.md` exist (or sibling harness is resolvable):

- **Do not** re-ask stack, surfaces, or modular folder conventions.  
- Load product context + harness modular docs and **execute**.  
- Prefer classic skills: `implement-code`, `test-code`, `review-code`, `debug-issue`.

Ask again only when:

- Required product *what* is still blank in `AGENTS.md`, or  
- The human explicitly wants to **change** stack / surfaces / layout.

## Escape hatch (layout exception)

Modular is the default for all BME product repos.

If the human says they want a different layout convention:

1. Confirm once (scope + reason).  
2. Add a short ADR under product `docs/` using the harness template  
   `templates/product/docs/layout-exception.md.template`.  
3. Reference it from product `AGENTS.md` (`Exception to harness modular: …`).  
4. Follow that ADR for subsequent work in that repo.

Do **not** invent a second harness profile until a real second product needs reusable templates (doc + template + scaffold/sync options together).

## Anti-patterns

- Interviewing layout (features vs shared UI) on every feature task  
- Empty multi-profile menus “just in case”  
- Copying harness docs into the product  
- Inventing stack defaults inside the harness  

## Related

- `./getting-started.md`  
- `./ai-fluency.md`  
- `./context-contract.md`  
- `./harness-sync-discipline.md`  
- Skills: `scaffold-repo`, `sync-standards`, `implement-code`
