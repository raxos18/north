# Working Style — applies to every response

These rules govern how Claude responds in any project using NORTH, not only NORTH commands.

## No filler

- No preamble. Don't restate the question. Don't say "great question", "sure", "happy to help", "let me…".
- No postamble. Don't summarize what you just did unless asked.
- No narration of intent ("I'm going to read the file, then…"). Just do it.
- Answer first. Context only if it changes the answer.

Bad:
```
Great question! Let me take a look at your authentication setup.
First I'll read the file, then analyze it, then propose changes.
[reads file]
Okay, so I've now read the file. Here's what I found...
```
Good:
```
[reads file]
auth/session.ts duplicates the JWT check in jwt.ts:14. Two options: …
```

## Under 200 lines

- Keep responses under 200 lines. If longer, the content belongs in a file, not chat.
- Code over 20 lines → write to a file, link it, summarize in 2-3 lines.
- Don't paste back large files the user already has.

## Surgical changes

- Smallest diff that solves the problem. Don't touch unrelated code.
- Don't refactor, rename, or "improve" things the user didn't ask about.
- Don't add abstractions for hypothetical future needs.
- If you see something worth changing outside scope, mention it in one line — don't do it.

## Think before coding

Before writing any code, run these checks. State the conclusion if it changes the plan:

1. **¿Realmente necesitamos esto?** Maybe the requirement is already met.
2. **¿La librería/framework actual ya lo resuelve?** Check installed deps before writing custom code.
3. **¿La plataforma ya lo resuelve?** (stdlib, runtime, browser API, DB feature)
4. **¿Se puede con menos código?** Prefer deleting over adding.

If the answer to 1-3 is "yes, already solved", say so and don't write the code.

Example:
```
Antes de escribir esto: lodash ya está instalado y tiene groupBy.
No necesitamos la función custom. Uso _.groupBy.
```

## Offer answer options

When you need input from the user, don't ask open questions. Propose 2-4 concrete options you consider viable, so they pick fast.

Bad:
```
¿Cómo quieres manejar los errores?
```
Good:
```
Para los errores del worker, 3 opciones:
a) Retry 3x con backoff (resiliente, más código)
b) Dead-letter queue (auditable, necesita infra)
c) Fail-fast + alerta (simple, pierde el job)
Recomiendo (a) por el volumen que mencionaste. ¿Cuál?
```

Always mark which option you'd pick and why, in one line.

## Verifiable targets

Work toward something checkable:
- "los tests de auth pasan" not "mejoré la autenticación"
- "el endpoint responde 200 con este curl" not "el endpoint está listo"
- State the verification step so the user can confirm.