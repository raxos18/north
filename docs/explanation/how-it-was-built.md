# How it was built

Decisiones de diseño del marketplace/plugin `raxos18/north`. Cubre el **por qué**,
no el **cómo** — para el cómo, ver la documentación en `reference/`.

## El modelo: marketplace + plugin + skill

NORTH se entrega en tres capas:

1. **Marketplace** (`north` en `raxos18/north`) — punto de descubrimiento.
   Vive en `.claude-plugin/marketplace.json` (Claude Code) y
   `.agents/plugins/marketplace.json` (Codex/agents).
2. **Plugin** (`workia`) — unidad instalable. Vive en `plugins/workia/` con
   manifests `.claude-plugin/plugin.json` y `.codex-plugin/plugin.json`.
3. **Skill** (`north`) — el contenido que Claude Code ejecuta cuando el
   usuario escribe `/north`. Vive en `plugins/workia/skills/north/`.

La instalación se hace como `workia@north` (plugin@marketplace). Esta
separación permite que un mismo marketplace aloje múltiples plugins en el
futuro sin tener que versionar el marketplace completo cada vez.

## Por qué Markdown y no JSON/YAML para la lógica del skill

NORTH es un skill de Claude Code — su lógica es **comportamiento de IA**, no
transformación de datos. Markdown con frontmatter YAML es el formato natural:

- El frontmatter YAML describe metadata (`name`, `description`) que Claude
  Code usa para decidir cuándo activar el skill.
- El body en Markdown es legible por humanos y directamente ejecutable por
  Claude como instrucciones.
- El versionado del skill (`v4.0`) es semántico y se mantiene en el header
  del body.

Alternativas consideradas y descartadas:

- **JSON único** — ilegible, frágil ante cambios, difícil de mantener.
- **YAML** — viable para config pero verboso para prosa.
- **Código Python/Node** — sobre-ingeniería: NORTH no transforma datos, solo
  guía comportamiento.

## Por qué `docs/` y no la estructura NORTH

NORTH (la metodología) define `CLAUDE.md + NORTH/` en el proyecto del usuario
final. Pero este repo **es** el código fuente de NORTH — no es un proyecto
gestionado con NORTH.

Por eso la documentación del repo usa **Diátaxis** (`docs/`), que es el
estándar para repositorios de software (GitHub, Stripe, Kubernetes, Django,
AWS). Es la elección correcta para documentar un repo; NORTH es la elección
correcta para ejecutar un proyecto de usuario.

Las dos metodologías no compiten — una describe el repo, la otra ejecuta el
proyecto. Esta separación está implícita en el árbol de carpetas y se hace
explícita en este documento.

## Por qué Conventional Commits con emoji

El estándar `feat:`, `fix:`, etc. es legible y machine-parseable. Añadir
emoji (`✨ feat:`, `🐛 fix:`) lo hace escaneable visualmente en el `git log`
— el emoji aparece en la primera columna y permite encontrar tipos de
cambio sin leer el texto.

NORTH (la metodología) **adopta** esta convención y la promueve a los
proyectos del usuario. Si un proyecto define otra convención en su
`CLAUDE.md`, esa gana. Detalle en
`plugins/workia/skills/north/references/commit-convention.md`.

## Por qué un solo `version.rax` y no uno por capa

`version.rax` es la **versión del marketplace NORTH**. Como el marketplace
tiene un solo plugin (`workia`) con un solo skill (`north`), versionar
separadamente sería over-engineering.

Si en el futuro el marketplace crece a múltiples plugins con ciclos de
release independientes, se evaluará mover la versión a `plugins/<plugin>/version.rax`.

## Por qué `4.0.0` como versión inicial

El número de versión es arbitrario en el lanzamiento inicial. Se eligió
`4.0.0` para alinearse con el versionado del skill NORTH interno
(`plugins/workia/skills/north/SKILL.md` declara `v4.0`). Esto evita
confusión al usuario, que ve una sola versión consistente.

## Por qué CC BY 4.0

NORTH es una **obra intelectual empaquetada como software** — la metodología
vale más que el código que la entrega. Elegir una licencia alineada con el
tipo de obra es importante:

- **MIT/Apache** son licencias de software genéricas, no reconocen el valor
  de la metodología como obra autoral.
- **CC BY 4.0** está diseñada para contenido: permite uso comercial,
  derivados y redistribución, pidiendo solo atribución al autor. Es el
  equivalente moderno de "compartir de la misma forma en que te compartieron".

La consecuencia práctica:

- Forks, traducciones, cursos, libros, wrappers — todos permitidos.
- El nombre "North" y la marca del autor quedan reservados (ver
  [`LICENSE.md`](../../LICENSE.md)) — un fork comercial puede vender su
  versión modificada, pero no puede afirmar que el autor original la
  respalda.

Esta decisión refuerza el principio de NORTH: **propagar criterio, no
amnesia**. La licencia es coherente con eso.

---

*Para la estructura de carpetas, ver
[`folder-structure.md`](../reference/folder-structure.md).*