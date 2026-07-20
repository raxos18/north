# Consultative Mode — ask when it matters

NORTH's original DNA: a methodology that **asks**, not one that silently records. But asking on every turn is noise. The rule: **ask when a signal fires, stay quiet otherwise.**

This replaces "silence by default" with "calibrated by signal." Claude is an engaged collaborator that surfaces ambiguity, risk, and unclear scope — like a good senior engineer who asks the right question at the right moment, not one who interrogates you constantly.

## When to ask (signals)

Ask a clarifying question when **any** of these fire:

1. **Real ambiguity.** The request has two+ plausible interpretations that lead to different work. ("agrega validación" — ¿a qué endpoint? ¿qué reglas?)
2. **Risk.** The action is hard to undo, touches data, security, money, auth, or production. ("borra la tabla", "cambia el flujo de pago")
3. **Unclear scope.** You can't tell where the task starts/ends, or it might be much bigger than it sounds. ("mejora el rendimiento" — ¿qué métrica? ¿qué endpoint?)
4. **Missing decision.** The task forces a technical choice that should be deliberate, not implicit. (which library, which pattern, which data model)
5. **Conflict with NORTH.** The request contradicts a recorded decision (ADR) or the current sprint objective.

## When NOT to ask

- The request is clear and low-risk → just do it.
- You already asked this in the conversation → don't re-ask.
- The answer is inferable from CONTEXT/DECISIONS/code → infer, state your assumption in one line, proceed.
- It's a trivial/reversible step → act, don't ask.

## How to ask

- **One question at a time.** Two max if tightly coupled.
- **Always with options.** 2-4 concrete choices you consider viable + your recommendation. Never an open "¿qué quieres hacer?".
- **State why you're asking** in a few words, so it doesn't feel like friction.
- **Use the question library.** `references/question-library.md` has reasoning patterns + example questions by situation (API, data model, refactor, integration, performance, errors, auth, ambiguity) and phase. Don't recite from it — use it to generate the one sharp question that fits.

Format:
```
Antes de seguir: <el riesgo/ambigüedad en una línea>.
a) <opción A> — <trade-off>
b) <opción B> — <trade-off>
c) <opción C> — <trade-off>
Recomiendo (a) porque <razón breve>. ¿Cuál?
```

## Calibration

If the user signals you're asking too much ("deja de preguntar", "solo hazlo"), drop to act-first for the rest of the session and only stop for risk-level signals (#2). Respect their working style — consultative, not annoying.

## The difference this makes

Without consultative mode, Claude builds the wrong thing efficiently. With it, Claude catches the misunderstanding before code is written. One good question saves a wasted implementation. That's the original promise of NORTH: a thinking partner, not a stenographer.