# Behavior — Resume (`/north resume`)

Surfaces forgotten content. Only active at level 3+ (BACKLOG.md must exist).

At levels 1-2, if user asks `/north resume`, tell them: "No tienes un backlog aún. Cuando acumules pendientes, te voy a sugerir crearlo."

## Sequence

1. Read BACKLOG.md fully. Scan VIABILITY/ root for deferred analyses.

2. Classify:
   - Context pending by topic (>30 days)
   - Deferred viabilities (>14 days)
   - Critical debt 🔴
   - Old items (>60 days)

3. Surface:
   ```
   🟡 Contenido sin retomar:

   PENDIENTE: 4 preguntas de convenciones (47 días)
   DIFERIDO: migrar-a-postgres (67 días)
   DEUDA 🔴: auth/session.ts duplicada (90 días)

   ¿Retomamos alguno? ¿O archivamos?
   ```

4. Per item: retake → answer/act, defer → keep, dismiss → move to 📦 Archived with reason.