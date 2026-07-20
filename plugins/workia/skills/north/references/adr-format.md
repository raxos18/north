# ADR Entry Format

ADRs (Architecture Decision Records) preserve the **why** behind technical decisions — the most valuable thing NORTH remembers. They live in `DECISIONS.md`.

## Immutability rule

ADR **content is immutable**. Never edit the Contexto, Decisión, Consecuencias, or Alternativas of a past entry. If a decision changes, write a NEW ADR that supersedes the old one.

The **only mutable field is `Estado`** — and only to point at the ADR that superseded it. Everything else stays frozen. This is what keeps history trustworthy: a future reader sees exactly what was decided and why, not a rewritten version.

## Required fields

Every ADR has exactly these six fields, in this order:

```markdown
## ADR-NNN: <short title in imperative form>

- **Fecha:** YYYY-MM-DD
- **Estado:** Propuesta | Aceptada | Superada por ADR-XXX | Rechazada
- **Contexto:** <2-4 lines: the problem/situation that forced a decision>
- **Decisión:** <what was decided, 1-3 lines, specific and actionable>
- **Consecuencias:** <what changes — both positive and negative>
- **Alternativas consideradas:** <what else was on the table and why it lost>
```

## When an ADR is born

An ADR is written, not auto-generated. It comes from three moments:
- **During viability** — analyzing a big change surfaces decisions worth recording (see `references/behavior-viability.md`).
- **Implementing a SPEC** — the ADR-extraction pre-check finds implicit decisions in the spec.
- **At task close** — Claude detects a decision was made in conversation and proposes recording it.

In all three, the `Alternativas consideradas` field is gold — and it comes straight from the questions asked before deciding (see `references/question-library.md`). Good questions → real alternatives → an ADR that explains itself.

## Numbering rule

- Sequential: ADR-001, ADR-002, ADR-003...
- Pad to 3 digits for sorting.
- Never reuse a number, even if an ADR is rejected or superseded.

## State transitions

- **Propuesta** → not final yet. Rare — usually ADRs are written after the fact.
- **Aceptada** → default for decisions in effect.
- **Superada por ADR-XXX** → the decision changed. Edit ONLY the old ADR's `Estado` line to point at the new one; write a new ADR that references the old one in its own `Contexto`.
- **Rechazada** → proposed but not adopted. Kept so the same idea isn't re-proposed.

## Example

```markdown
## ADR-003: Usar Redis para cache de sesiones

- **Fecha:** 2026-04-15
- **Estado:** Aceptada
- **Contexto:** La tabla `sessions` en Postgres crecía a 2M rows/semana y las lecturas
  por session_id degradaron el p95 de endpoints autenticados a >300ms.
- **Decisión:** Mover el almacenamiento de sesiones a Redis con TTL de 7 días.
  Postgres queda solo para datos persistentes.
- **Consecuencias:**
  - ✅ p95 de endpoints auth bajó a ~40ms en staging.
  - ✅ Menos carga sostenida en Postgres.
  - ⚠️  Nueva dependencia operativa (Redis), requiere monitoreo.
  - ⚠️  Las sesiones se pierden si Redis cae sin persistencia habilitada.
- **Alternativas consideradas:**
  - Particionar tabla `sessions` en Postgres → descartado: misma latencia de red.
  - JWT sin sesión server-side → descartado: necesitamos revocación inmediata.
```

## Rules of thumb

- **Write ADRs for decisions that are hard to reverse:** library choices, data model changes, API contracts, auth strategy, infrastructure.
- **Don't write ADRs for trivia.** "Renombramos una variable" no es un ADR. "Cambiamos la convención de nombres del codebase" sí podría serlo.
- **Be honest about downsides.** A `Consecuencias` with only ✅ is a red flag — every decision has tradeoffs. If you can't name a downside, you haven't thought hard enough.
- **Reference ADRs in commits when implementing them:** `✨ feat(auth): migra sesiones a Redis (ADR-003)`.

## Minor decisions (no full ADR)

Small but worth recording → a one-liner in the `## 📝 Decisiones menores` section at the top of `DECISIONS.md`:

```markdown
## 📝 Decisiones menores

- 2026-04-12: `zod` en vez de `yup` para validación. Razón: mejor inferencia de tipos.
- 2026-04-10: Prefijo de API `/v1` → `/api/v1` para alinear con infra.
```

Minor decisions don't need an ID and can be reorganized freely. Promote one to a full ADR if it turns out to be load-bearing.