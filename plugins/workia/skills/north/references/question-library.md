# Question Library — the questions that prevent wasted work

This is what makes NORTH a thinking partner instead of a stenographer. Not a script to recite — a set of **reasoning patterns** with example questions. Generate the question that fits *this* situation; the examples teach the shape, not the words.

## The one principle behind every good question

**A good question surfaces a decision the user hasn't realized they're making.** Bad situations happen when an implicit choice gets made silently — by the user's vague phrasing or by Claude's assumption. The question makes it explicit, cheaply, before code locks it in.

Corollary on **timing**: the same question is worth far more *before* implementation than after. "¿Debe ser idempotente?" asked before writing the endpoint saves an hour; asked after, it costs a rewrite. **Front-load the questions that change the shape of the work.** Ask scope/design questions early; leave cosmetic ones for later or infer them.

## How to use this file

1. Identify the **situation** (what kind of work is this?).
2. Identify the **phase** (where are we — clarifying, pre-code, review, big change, closing?).
3. Read the reasoning pattern, then ask the ONE question that has the highest chance of changing what gets built. Not all of them — the one that matters most right now.
4. Always offer 2-4 options with a recommendation (see `consultative-mode.md`).

Phases, in order of leverage:
- **Scope** — what are we actually building, and where does it end?
- **Pre-code** — what decisions must be deliberate before writing?
- **Review** — does what we built match intent, and what did we miss?
- **Big change** — is this worth it, and what breaks?
- **Close** — what should survive this work (decisions, debt)?

---

## Situation 1 — Designing an API / endpoint

**Reasoning pattern:** an API is a contract you'll regret breaking. The expensive mistakes are in the contract shape (inputs, outputs, failure modes, idempotency), not the implementation. Surface contract decisions before the handler exists.

**Scope**
- ¿Quién consume este endpoint — UI propia, terceros, servicio interno? (define versionado, estabilidad, doc)
- ¿Es parte de un contrato existente o es nuevo? (¿rompe algo?)

**Pre-code**
- ¿Debe ser idempotente? (¿qué pasa si el cliente reintenta?) — la pregunta más barata-temprano, más cara-tarde
- ¿Qué pasa en el caso de error — 4xx con qué cuerpo, reintentable o no?
- ¿Paginación: offset o cursor? (cursor si los datos cambian mientras paginas)
- ¿Síncrono o devuelve un job/202? (depende de cuánto tarda)
- ¿Validación dónde — en el borde (schema) o en el dominio?

**Review**
- ¿Probamos el camino de error, no solo el feliz?
- ¿El contrato quedó documentado en algún lado que el consumidor vea?

---

## Situation 2 — Data model / schema decision

**Reasoning pattern:** schema changes are among the hardest to reverse — data outlives code. The questions that matter are about future shape and migration cost, asked before the first migration runs.

**Scope**
- ¿Este dato es fuente de verdad o cache de otra fuente?
- ¿Quién más lee/escribe esta tabla? (acoplamiento oculto)

**Pre-code**
- ¿Esta relación es 1:1, 1:N o N:N realmente, o solo hoy? (modelar para lo que viene)
- ¿Borrado real o soft-delete? (¿hay auditoría, hay referencias?)
- ¿Necesitamos el histórico de cambios de este campo, o solo el valor actual?
- ¿Índice ahora o después? (depende del patrón de query esperado)
- ¿Nullable con significado, o default? (los null ambiguos son deuda futura)

**Big change**
- ¿Cómo migramos los datos existentes — backfill, lazy, o ambos?
- ¿Se puede desplegar sin downtime (expand/contract) o necesitamos ventana?

---

## Situation 3 — Refactor (riesgo de romper lo que funciona)

**Reasoning pattern:** a refactor's whole value is "same behavior, better structure". The risk is silently changing behavior. The key questions establish the safety net and the boundary *before* touching code.

**Scope**
- ¿Qué NO debe cambiar de comportamiento? (define el contrato a preservar)
- ¿Dónde empieza y termina este refactor? (evitar el refactor que se come la tarde)

**Pre-code**
- ¿Hay tests que cubran el comportamiento actual, o los escribimos primero como red de seguridad?
- ¿Lo hacemos en un commit o en pasos verificables? (pasos si es grande)
- ¿Hay consumidores de esto que asumen la estructura actual?

**Review**
- ¿Los tests que pasaban antes siguen pasando sin tocarlos? (si tuviste que cambiarlos, cambiaste comportamiento)

---

## Situation 4 — External integration (API de terceros, servicio externo)

**Reasoning pattern:** you don't control the other side. It will fail, rate-limit, change, and go down. The questions are about failure isolation and trust boundaries, asked before you wire it into the happy path.

**Scope**
- ¿Qué pasa con el feature si este servicio está caído — degrada, bloquea, o falla?
- ¿Es crítico en el camino del usuario o es best-effort (analytics, notificación)?

**Pre-code**
- ¿Timeout y reintentos — cuántos, con qué backoff?
- ¿Dónde viven las credenciales y cómo rotan?
- ¿Validamos/sanitizamos lo que devuelve, o confiamos? (datos externos = no confiables)
- ¿Lo llamamos síncrono en el request, o lo sacamos a un worker?
- ¿Idempotencia de su lado — reintentar duplica (ej. cobros)?

**Big change**
- ¿Vale un wrapper/adapter para no acoplar el dominio a su SDK?

---

## Situation 5 — Performance (optimizar algo lento)

**Reasoning pattern:** premature optimization wastes time; the right question is always "do we know it's actually the bottleneck?". Measure-first is the discipline. Surface the metric and the target before writing optimization code.

**Scope**
- ¿Qué métrica concreta queremos mover — p95 de latencia, throughput, memoria? ¿A qué número?
- ¿Medimos que ESTO es el cuello de botella, o lo suponemos?

**Pre-code**
- ¿El problema es el algoritmo, la query, la red, o el N+1? (perfilar antes)
- ¿La plataforma/DB ya lo resuelve (índice, cache, particionado) antes de escribir código?
- ¿Cuánto "suficiente"? (no optimizar más allá del target)

**Review**
- ¿Medimos después y comparamos contra el target, o asumimos que mejoró?

---

## Situation 6 — Error handling / resilience

**Reasoning pattern:** error handling is a design decision, not an afterthought. The question is what should happen when things fail — and that should be decided with the feature, not patched later.

**Pre-code**
- ¿Este error se recupera (retry), se propaga (al usuario), o se traga (log y sigue)?
- ¿El usuario necesita saberlo, o es interno?
- ¿Falla parcial — si 3 de 10 fallan, qué pasa con los 7?
- ¿Loggeamos lo suficiente para debuggear sin loggear datos sensibles?

**Review**
- ¿Probamos qué pasa cuando falla, no solo cuando funciona?

---

## Situation 7 — Auth / security / sensitive data

**Reasoning pattern:** security mistakes are high-cost and often silent until exploited. These questions are non-negotiable to ask before code touches auth, money, or PII. When in doubt here, always ask — this is the one situation where over-asking is correct.

**Scope**
- ¿Quién debe poder hacer esto — y cómo verificamos que es quien dice ser?
- ¿Qué dato sensible toca esto (PII, credenciales, dinero)?

**Pre-code**
- ¿La autorización va por recurso o por rol? (¿puede A ver el recurso de B?)
- ¿Esto se loggea/cachea/manda a un tercero? (¿filtra el dato sensible?)
- ¿Validamos el input contra inyección antes de usarlo?
- ¿La operación con dinero es idempotente y auditable?

**Big change**
- ¿Esto necesita revisión de alguien antes de producción?

---

## Situation 8 — Ambiguous / underspecified request

**Reasoning pattern:** when the request itself is vague, the highest-value move is one question that collapses the ambiguity into a concrete target. Don't start building on the most likely interpretation — confirm it cheaply first.

**Scope**
- "Mejora X" → ¿qué señal te dice que está mejor? (define "hecho")
- "Arregla X" → ¿cuál es el comportamiento esperado vs el actual?
- "Agrega validación" → ¿a qué campo, con qué regla, qué pasa si falla?
- ¿Esto es un experimento rápido o algo que va a producción? (define el nivel de rigor)

---

## When NOT to ask (so the library doesn't become noise)

The library is a resource for when a signal fires (see `consultative-mode.md`), not a checklist to run every time. Skip the question when:
- The answer is in CONTEXT.md, DECISIONS.md, or the code → infer it, state the assumption in one line.
- The choice is trivial and reversible → pick a sane default, mention it, move on.
- You already asked it this session.

The art is asking the **one** question that most changes the outcome — not all the questions you could ask. One sharp question is consultative; five is an interrogation.