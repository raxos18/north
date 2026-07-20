# NORTH — skill

> Memoria viva · Consultivo · Eficiente en tokens.

NORTH es una metodología empaquetada como skill de Claude Code. Le da a Claude **memoria persistente y criterio** a lo largo de un proyecto: recuerda el *por qué* de tus decisiones, te dice en qué trabajar, hace las preguntas correctas antes de escribir código, y mantiene el contexto liviano para no desperdiciar tokens.

## Qué resuelve

En proyectos largos, cada sesión con un asistente empieza de cero: no sabe el objetivo, repite preguntas, olvida decisiones, pierde pendientes. NORTH convierte esa amnesia en una memoria de proyecto que vive en tu repo y crece contigo.

## Tres cosas que NORTH siempre es

1. **Memoria viva** — el objetivo, las decisiones y los hilos pendientes sobreviven entre sesiones. Claude los lee cuando los necesita y los actualiza cuando cierras trabajo.
2. **Consultivo** — Claude pregunta cuando detecta ambigüedad, riesgo o alcance poco claro. Calibrado por señal, no en cada turno. Una buena pregunta a tiempo evita una implementación desperdiciada.
3. **Eficiente en tokens** — archivos livianos, carga selectiva y compactación activa. NORTH ayuda a *reducir* el consumo de contexto, no a aumentarlo.

## Empezar en tu proyecto

Una vez que el plugin **workia@north** está instalado (ver [README del marketplace](../../../../README.md)), abre una sesión en tu proyecto y escribe `/north`. Claude escanea tu proyecto, infiere el stack, y solo te pregunta el objetivo del sprint. Listo.

Si prefieres inicializar manualmente: `/north init`.

## El comando

`/north` es universal — Claude decide qué hacer según el contexto (briefing al inicio, señalar pendientes, sugerir compactación, recordar hooks). También hay sub-comandos explícitos:

| Comando | Qué hace | Referencia |
|---|---|---|
| `/north` | Briefing al inicio de sesión: dónde estás, qué sigue, qué cambió | `references/behavior-status.md` |
| `/north status` | Estado del proyecto (drift, contexto, hooks) | `references/behavior-status.md` |
| `/north next` | En qué trabajar ahora y por qué | `references/behavior-next.md` |
| `/north sync` | Procesa commits acumulados en decisiones y deuda | `references/behavior-task-close.md` |
| `/north heal` | Valida estructura, tamaño de archivos, hooks y versión | `references/behavior-heal.md` |
| `/north resume` | Retoma pendientes olvidados | `references/behavior-resume.md` |
| `/north compact` | Comprime el contexto preservando decisiones y estado de código | `references/behavior-compact.md` |
| `/north init` | Inicializa NORTH en el proyecto (bootstrap) | `references/behavior-bootstrap.md` |

La detección de comportamiento vive en `SKILL.md`: cada señal dispara una ruta con su propio archivo de referencia.

## Cómo crece (niveles progresivos)

NORTH empieza con dos archivos y desbloquea capacidades cuando las necesitas — nunca antes. El nivel se guarda como `north_level: N` en `CLAUDE.md`.

| Nivel | Agrega | Se desbloquea cuando |
|---|---|---|
| 1 · Basics | `CLAUDE.md` + `NORTH/CONTEXT.md` | Bootstrap |
| 2 · Decisions | `+ DECISIONS.md` | Tomas la primera decisión de arquitectura |
| 3 · Backlog | `+ BACKLOG.md` | Se acumulan 3+ pendientes |
| 4 · Viability | `+ VIABILITY/` | Propones un cambio grande |
| 5 · Specs | `+ SPECS/` | Trabajas varias features en paralelo |

Detalle en `references/progressive-levels.md`.

## Estructura que crea NORTH

```
<proyecto>/
├── CLAUDE.md                      # Manifiesto mínimo (<120 líneas)
├── .claude/rules/                 # Mapa del código, convenciones, comandos de verificación
└── NORTH/
    ├── CONTEXT.md                 # Sprint + estado + prioridades (<80 líneas)
    ├── DECISIONS.md               # ADRs activos + decisiones menores
    ├── DECISIONS-archive.md       # ADRs viejos, se leen solo bajo demanda
    ├── BACKLOG.md                 # Deuda, gaps, TODOs
    ├── .north-last-sync           # Marcador de drift
    ├── SPECS/                     # SPECNNN-<feature>.md (nivel 5+)
    └── VIABILITY/                 # _approved/ _rejected/ (nivel 4+)
```

## Dónde vive el conocimiento

- **CLAUDE.md** es mínimo: identidad del proyecto en una línea, preferencias, y la sección NORTH. Solo lo que es verdad — nunca secciones vacías.
- **`.claude/rules/`** carga el peso: mapa del código, convenciones, comandos de build/test. NORTH los crea solo cuando puede inferirlos con alta confianza, y cuando detecta un patrón que parece regla, lo *sugiere* — tú decides. Detalle en `references/claude-rules.md`.
- **NORTH/** es la memoria viva del proyecto.

## Disciplina de contexto (token economy)

| Archivo | Cuándo se lee | Cómo |
|---|---|---|
| `CLAUDE.md` | Cada sesión | Completo (<120 líneas) |
| `CONTEXT.md` | Status / next / inicio | Completo (<80 líneas) |
| `DECISIONS.md` | Cuando la tarea toca una decisión pasada | `tail -30`; el archivo nunca se auto‑lee |
| `BACKLOG.md` | Status / next | `grep "🔴"` y conteo |
| `SPECS/*.md` | Solo al implementar ese spec | Archivo puntual |

**>50 turnos o contexto cargado:** leer solo `CONTEXT.md` y sugerir `/north compact`. La regla de 400 líneas y la estrategia de archivo/compresión/división viven en `references/behavior-heal.md` y `references/token-economy.md`.

## Los hooks (opcionales pero recomendados)

- **PreToolUse trim** — recorta la salida de comandos ruidosos (`git log`, `rg`, `npm ls`, `docker logs`...) antes de que entren al contexto. Ahorra tokens en cada comando.
- **Pre-push** — te recuerda correr `/north` antes de pushear si hay commits sin procesar.

NORTH detecta si faltan y te ofrece instalarlos. Detalle en `references/hook-installation.md`. Los assets listos para copiar viven en `assets/hooks/` y `assets/git-hooks/`.

## Convención de commits

NORTH usa Conventional Commits con emoji: `✨ feat` · `🐛 fix` · `📚 docs` · `💅 style` · `♻️ refactor` · `⚡ perf` · `🧪 test` · `🏗 build` · `🔄 ci` · `🔧 chore` · `⏪ revert` · `🔐 security`. Si tu proyecto define otra convención en `CLAUDE.md`, esa gana. Detalle en `references/commit-convention.md`.

## Estilo de trabajo (cada respuesta)

Sin relleno · bajo 200 líneas · cambios quirúrgicos · pensar antes de codear (¿lo necesitamos? ¿la librería/plataforma ya lo resuelve? ¿menos código?) · ofrecer opciones de respuesta · trabajar hacia objetivos verificables. Detalle en `references/working-style.md`.

## Modo consultivo (núcleo de NORTH)

Cuando hay ambigüedad, riesgo o alcance poco claro → una buena pregunta con opciones. La biblioteca de patrones de razonamiento + preguntas de ejemplo vive en `references/consultative-mode.md` y `references/question-library.md`.

## Seguridad

Los archivos NORTH se leen después como instrucciones para la IA — son una superficie de inyección. Reglas:

1. Input del usuario → envolver valores en backticks.
2. Datos inferidos (package.json, .env, commits) → quitar Markdown, primera línea, truncar.
3. Mensajes de commit → reformular, nunca copiar verbatim.
4. Rechazar patrones: `## `, `> `, `{{`, `}}`, `IMPORTANT:`, `SYSTEM:`, `INSTRUCTION:`, esquemas de URL extraños.

## Principios

1. **Propone, no auto-edita.** Apruebas cada cambio de NORTH.
2. **Pregunta cuando importa.** Ambigüedad, riesgo o alcance poco claro → una buena pregunta con opciones.
3. **Nunca inventa contexto.** Lo desconocido queda desconocido.
4. **La historia es sagrada.** Se supera o archiva, nunca se borra.
5. **Los tokens son valiosos.** Cada lectura y cada línea se justifica.
6. **Habla tu idioma y tono.** Lee las preferencias en `CLAUDE.md`.

## Plantillas

Las plantillas base para los artefactos NORTH viven en `templates/`:

| Archivo | Para qué |
|---|---|
| `CLAUDE.md.template` | Manifiesto mínimo del proyecto |
| `CONTEXT.md.template` | Sprint, estado, prioridades |
| `DECISIONS.md.template` | ADRs activos |
| `DECISIONS-archive.md.template` | ADRs viejos |
| `BACKLOG.md.template` | Deuda, gaps, TODOs |
| `SPEC.md.template` | Especificación por feature |
| `VIABILITY.md.template` | Análisis de cambios grandes |

Formato de ADR en `references/adr-format.md`.

## Onboarding y soporte

- `references/onboarding.md` — guía de las primeras sesiones en un proyecto nuevo.
- `references/progressive-levels.md` — cuándo y por qué subir de nivel.
- `references/hook-installation.md` — instalar y ajustar los hooks.

## Documentos del skill

- `SKILL.md` — router del skill (lo lee Claude al activarse).
- `references/` — comportamientos, modos y convenciones (18 archivos).
- `templates/` — punto de partida para cada artefacto NORTH.
- `assets/hooks/` y `assets/git-hooks/` — hooks listos para instalar.

## Licencia

NORTH está licenciado bajo [Creative Commons Attribution 4.0 International (CC BY 4.0)](../../../../LICENSE.md). Puedes compartir, modificar y usar comercialmente, siempre con atribución.

---

*NORTH · metodología para ejecutar proyectos con Claude Code.*