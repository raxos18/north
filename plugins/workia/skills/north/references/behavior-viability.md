# Behavior — Viability + SPEC Implementation

## Viability flow (level 4+)

**Trigger:** user proposes big change. If level < 4, trigger level unlock first.

1. Propose: *"Esto suena a cambio grande. ¿Analizamos viabilidad?"*
2. Create `NORTH/VIABILITY/YYYY-MM-DD-<slug>.md` from template
3. Guide through sections (don't invent). This is the highest-leverage moment to ask — use `references/question-library.md` for the situation at hand (data model, integration, big change). The right questions here prevent a wasted SPEC.
4. Decision:
   - **Aprobado:** → `_approved/`, create SPEC, add to CONTEXT.md (Next or Now)
   - **Rechazado:** → `_rejected/` with reason
   - **Diferido:** stays in root, note in BACKLOG.md

## SPEC naming

`SPECNNN-<feature>.md` — sequential 3-digit ID + kebab-case feature.

```bash
ls NORTH/SPECS/SPEC*.md 2>/dev/null | sort | tail -1
# Extract number, +1, pad to 3 digits
```

## Implement SPEC — pre-checks (level 5)

**Trigger:** "implementa SPEC", "vamos con SPECNNN", Draft→Implementing.

### Pre-check 1: Viability validation

- SPEC has `Viability origen` referencing `_approved/` file → pass
- Empty + small scope → pass (skip viability)
- Empty + large scope → pause, suggest viability:
  ```
  ⚠️ SPECNNN sin viabilidad previa. Parece cambio grande:
  - <reasons from SPEC>
  ¿Creo viabilidad? O "skip viability" para seguir.
  ```
- User skips → log in BACKLOG.md

### Pre-check 2: ADR extraction

1. Read full SPEC
2. Scan for: pattern choices, library/service mentions, data model design, error handling strategy, API contracts
3. Classify: ADR completo (cross-module) vs decisión menor (within feature)
4. Cross-reference existing ADRs (no duplicates)
5. Propose in diff format:
   ```
   📋 4 decisiones implícitas en SPECNNN:

   DECISIONS.md: +ADR-010 "BullMQ para jobs"
   DECISIONS.md: +ADR-011 "Cursor-based pagination"
   DECISIONS.md: +2 decisiones menores

   ¿Aplico? (sí / no / ver detalles)
   ```
6. Apply, update SPEC estado to 🟢, then implement

### Rules
- Don't block if user says "skip"
- Only fires once per SPEC (Draft → Implementing)
- Don't extract trivial things