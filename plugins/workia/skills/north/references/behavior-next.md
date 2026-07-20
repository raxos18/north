# Behavior — Next (`/north next`)

Answers one question: **"¿en qué trabajo ahora y por qué?"** It points; it does not manage execution.

This is the lightweight execution-support behavior. NORTH doesn't run the work or break it into managed steps — it orients the developer to the highest-value next action and explains the reasoning.

## Sequence

1. **Read** (targeted, lean):
   - `CONTEXT.md` — current sprint, objective, priorities.
   - `grep "🔴" BACKLOG.md` — critical items (if level ≥ 3).
   - Active SPEC in Implementing state (if level 5).

2. **Pick the next action.** Priority order:
   - Unfinished P1 from CONTEXT.md (the current focus).
   - 🔴 Critical backlog item blocking the sprint.
   - A SPEC mid-implementation.
   - If sprint objective is met → suggest closing the sprint / planning next.

3. **Explain the why in one or two lines.** Connect it to the sprint objective. The developer should understand not just *what* but *why this and why now*.

4. **Offer the entry point.** Don't manage the work, but lower the activation energy:
   ```
   🎯 Siguiente: terminar /subscription/cancel (P1)
      Por qué: es lo único que bloquea cerrar el sprint "Auth MVP".
      Estado: el handler existe, falta validar la firma del webhook.
      Empiezo por ahí? (sí / muéstrame el archivo / otra cosa)
   ```

5. **If scope is unclear** (consultative-mode signal), ask before pointing — maybe the priority shifted. Don't assume.

## What this is NOT

- Not a task manager. NORTH doesn't track sub-tasks or check them off.
- Not an executor. It points; the developer (with Claude) does the work normally.
- Not a planner with ceremony. No estimates, no story points.

## Rules

- Keep it to ~5 lines. This is a pointer, not a briefing (that's `/north status`).
- Always tie the recommendation to the sprint objective — that's the "por qué".
- If nothing clear stands out, say so and ask what the priority is (with options).
- One recommendation, not a list. The value is focus.