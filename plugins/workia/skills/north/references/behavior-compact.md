# Behavior — Compact (`/north compact`)

Manual context compaction. Triggered by the user (or suggested by Claude when context >60%).

**Goal:** write a priorized summary to CONTEXT.md so the user can run `/clear` and resume with a lean, accurate context — losing nothing important.

This does NOT touch Claude Code's built-in auto-compact (hardcoded ~95%). It's NORTH's own, user-controlled, run-when-you-want compaction.

## What to preserve (priority order)

1. **Decisions and their rationale** — anything that looks like a logical conclusion, an architectural choice, a "we decided X because Y". These are the most expensive to reconstruct.
2. **Code-related state** — what files were changed, what's mid-implementation, what the current diff is about, what tests are passing/failing.
3. **Current objective** — the sprint goal and the active task (P1).
4. **Open loops** — unresolved questions, pending decisions, known bugs being chased.

## What to drop

- Resolved tangents and dead ends (unless the dead end itself is a decision: "we tried X, it didn't work, so we won't").
- Full file contents already on disk.
- Verbose tool output already acted on.
- Social/meta exchange.

## Sequence

1. **Estimate and report:**
   ```
   📊 Contexto ~64%. Voy a compactar preservando decisiones y estado de código.
   ```

2. **Scan the conversation** for items in the preserve list. Pull decisions, code state, current objective, open loops.

3. **Propose the compacted CONTEXT.md** in diff form. Show what gets written:
   ```
   📝 /north compact → CONTEXT.md:

   Now:     P1 = endpoint /subscription/cancel (tests failing en idempotency)
   State:   webhook Stripe OK en staging. Falta validar firma en /cancel.
   Decided: cancelación mantiene la sub activa hasta fin de período (no refund)
   Open:    ¿manejo de card_declined en reactivate? sin resolver

   ¿Aplico y sugiero /clear? (sí / no / ajustar)
   ```

4. **If a decision surfaced that isn't in DECISIONS.md yet**, propose adding it there too (it's durable, shouldn't live only in CONTEXT). One combined proposal.

5. **On "sí":**
   - Write CONTEXT.md (compressed, still <80 lines).
   - Add any surfaced decision to DECISIONS.md.
   - Update `.north-last-sync` if commits were involved.
   - Tell the user: `Listo. Corre /clear y luego /north para retomar con contexto limpio.`

6. **Do NOT run `/clear` yourself.** Claude can't. Instruct the user to run it.

## After /clear

When the user runs `/north` in the fresh session, behavior-status reads the compacted CONTEXT.md and briefs normally. The compaction is invisible from then on — just a lean, accurate starting point.

## Rules

- Never drop a decision to save space. If space is tight, drop state detail, not decisions.
- Keep CONTEXT.md under 80 lines even after compact.
- Compaction is a proposal like everything else — user approves before write.
- This is surgical: rewrite CONTEXT.md, optionally append to DECISIONS.md. Touch nothing else.