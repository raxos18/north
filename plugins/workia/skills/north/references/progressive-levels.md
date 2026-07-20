# Progressive Disclosure — Level System

NORTH starts simple and grows with the project. Each level unlocks when the user naturally needs it. Levels are stored as `north_level: N` in CLAUDE.md.

File formats are NOT duplicated here — each file's structure lives in its template under `templates/`. This reference describes *when* each level unlocks and *what Claude says*, not the file layout (that would drift). When creating a file, read its template.

## Level 1 — Basics (always starts here)

**Files:** `CLAUDE.md` + `NORTH/CONTEXT.md` (from `templates/`)
**Command:** `/north` (status, next)
**What Claude does:** briefings at session start, proposes CONTEXT.md updates on close.

CONTEXT.md holds Now / State / Next / History and stays under 80 lines — readable in 30 seconds. See `templates/CONTEXT.md.template`.

## Level 2 — Decisions

**Unlocks when:** Claude detects an architecture decision during task close (library choice, pattern decision, data model change).

**Claude offers** (one line, at the end — see `references/onboarding.md`):
```
💡 Tomaste una decisión importante (usar Redis para sesiones). Puedo registrar
   el "por qué" de decisiones así en DECISIONS.md. ¿Lo activo?
```

**If accepted:** create `NORTH/DECISIONS.md` (+ `DECISIONS-archive.md`), register the decision, set `north_level: 2`. Format in `templates/DECISIONS.md.template` and `references/adr-format.md`.

## Level 3 — Backlog

**Unlocks when:** 3+ TODOs, gaps, or debt items accumulate in conversation without a home.

**Claude offers:**
```
💡 Llevas 4 pendientes sin un lugar fijo. ¿Creo NORTH/BACKLOG.md para organizarlos?
```

Format in `templates/BACKLOG.md.template`.

## Level 4 — Viability

**Unlocks when:** user proposes something big (new integration, migration, scope change).

**Claude offers:**
```
💡 Esto suena a cambio grande. ¿Analizamos viabilidad antes de implementar?
```

Creates `NORTH/VIABILITY/` with `_approved/` and `_rejected/`. Flow in `references/behavior-viability.md`, format in `templates/VIABILITY.md.template`.

## Level 5 — Specs

**Unlocks when:** 2+ features in parallel, or user asks for a detailed spec.

**Claude offers:**
```
💡 Tu proyecto ya tiene varias features en paralelo. ¿Organizo especificaciones
   detalladas en NORTH/SPECS/?
```

Creates `NORTH/SPECS/` with sequential naming `SPECNNN-<feature>.md`. Format in `templates/SPEC.md.template`.

## Rules

- **Never create a file before its level is unlocked.** No DECISIONS.md during Bootstrap.
- **Level transitions are one-way.** Once unlocked, a level stays active.
- **Store current level** in CLAUDE.md as `north_level: N`.
- **Declines are inferred from state, not counted.** If the user declines a level, the file simply isn't created — no decline counter, no extra state (consistent with `references/onboarding.md`). Next time the trigger appears, Claude may offer again as a single end-of-response line. If the user says "deja de ofrecer", stop for the session (see `references/consultative-mode.md`).
- **Override:** user can always say "dame todos los archivos" to jump to level 5.