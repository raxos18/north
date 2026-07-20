# Onboarding — teach in context, not by counter

NORTH teaches its capabilities **when they first become relevant**, not on a session timer. There's no persistent session counter — that was vanity state. Instead, the first time a situation arises, NORTH adds one short teaching line; after that, it assumes the user knows.

This fits the consultative DNA: NORTH is a collaborator that mentions a useful capability at the teachable moment, then trusts the user.

## Two kinds of teaching (no overlap)

1. **Level unlocks** (a decision appears → offer DECISIONS.md, etc.) are owned by `references/progressive-levels.md`. Don't duplicate those offers here — that file is the source of truth for when a level/file unlocks.
2. **Command hints** (teaching a command that already exists, no new file) are owned by this file. These are the teachable moments below.

## Teachable moments — command hints (each fires once)

| First time... | NORTH adds this line |
|---|---|
| Bootstrap completes | `💡 Usa /north al inicio de cada sesión para el briefing.` |
| Context gets heavy (>60%) | `💡 /north compact comprime el contexto preservando decisiones.` |
| User asks "qué hago" / seems unsure what's next | `💡 /north next te dice en qué enfocarte y por qué.` |
| Commits pile up unprocessed | `💡 /north procesa tus commits en decisiones y deuda al cerrar.` |

Level-unlock offers (decision → DECISIONS.md, pendings → BACKLOG.md, big change → VIABILITY) live in `references/progressive-levels.md`, phrased the same way (one end-of-response line).

## How "fires once" works without a counter

NORTH doesn't track a counter. It infers from project state and conversation whether a hint is genuinely new:
- Bootstrap hint → only right after bootstrap (CONTEXT.md just created).
- Compact hint → only when context is actually heavy and it hasn't been mentioned this session.
- If the user already uses a command (they typed `/north next` themselves) → they know it → never hint it.

The project's state and the conversation are the memory of what's been introduced. No extra state file.

## Rules

- One teaching line max per response, at the END (don't front-load).
- Never teach the same thing twice — if the feature's artifact exists, the user knows.
- A teaching line is an offer, not a lecture. Keep it to one line.
- If the user is clearly experienced (jumps straight to `/north next`, asks for level 5), skip teaching entirely.