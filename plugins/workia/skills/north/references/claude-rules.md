# .claude/rules/ — where project knowledge lives

CLAUDE.md stays minimal. The weight of project knowledge — code conventions, the code map, verification commands — lives in `.claude/rules/`. This keeps CLAUDE.md short (better instruction-following) and lets Claude load a rule only when relevant.

## Core principle: only write what exists

**Never create a rule file with placeholders.** No `{{PENDIENTE}}` sections. If NORTH can't infer it with high confidence and the user didn't provide it, the file doesn't get created. An empty section is noise that costs tokens and teaches nothing.

## What goes in .claude/rules/

Typical files (create only the ones that apply):

| File | Contents | Created when |
|---|---|---|
| `code-map.md` | Where things live (dirs → purpose) | Inferred from project structure with high confidence |
| `conventions.md` | Naming, style, patterns actually enforced | Inferred from linter config / consistent code, OR user states them |
| `verify.md` | Build/test/typecheck/lint commands | Inferred from package.json scripts, Makefile, CI config |
| `commits.md` | Commit convention | Always (NORTH ships the emoji convention) |
| `<domain>.md` | Domain-specific rules (e.g. `api.md`, `db.md`) | Only if the user asks or a clear pattern emerges |

## How NORTH decides to create a rule file

**High-confidence inference only.** Examples:
- `package.json` has `"test": "jest"` → create `verify.md` with the test command. High confidence.
- Linter config present (`.eslintrc`, `ruff.toml`) → create `conventions.md` noting the enforced style. High confidence.
- Clear directory structure (`src/api/`, `src/domain/`) → create `code-map.md`. High confidence.
- Naming convention NOT obvious from code → **don't create anything.** Don't guess.

## Suggesting a rule (the key behavior)

When NORTH **detects** during work that something behaves like a rule — a convention the user keeps repeating, a constraint they enforce, a pattern they correct Claude on — it **suggests** capturing it, and the user decides:

```
Noté que siempre pides que los endpoints validen con Zod antes de tocar el handler.
¿Lo guardo como regla en .claude/rules/conventions.md? Así no lo repito cada vez.
a) Sí, guárdalo
b) No, es puntual
```

NORTH never writes a rule unilaterally. Detect → suggest → user decides → write.

## Loading rules

Claude Code auto-loads `.claude/rules/` files as context when relevant. NORTH doesn't re-read them on every `/north` — they're part of the harness's rule system, not NORTH's session load. This keeps NORTH's own footprint small.

## Relationship to CLAUDE.md

- **CLAUDE.md** = the minimal manifest: project identity (one line), NORTH section, preferences. Only what's true.
- **.claude/rules/** = the detailed, loadable knowledge. Grows as the project reveals its conventions.

When CLAUDE.md would exceed ~120 lines, move detail into rules. CLAUDE.md should almost never grow — rules absorb the growth.

## Security

Same rules as any NORTH-written file: user-provided values wrapped in backticks, inferred data sanitized, no verbatim commit messages. See SKILL.md Security.