# Tech stack

Tecnologías y formatos que componen este repositorio.

## No es un proyecto ejecutable

Este repositorio **no contiene código de aplicación** (no hay `package.json`,
`pyproject.toml`, `go.mod`, `Cargo.toml`, etc.). Es un **paquete de contenido**
para Claude Code: manifests, un skill (Markdown), assets (Bash) y
documentación.

La "ejecución" de este repo ocurre cuando un usuario instala el plugin con:

```bash
claude plugin install workia@north
```

…y luego escribe `/north` en una sesión de Claude Code. A partir de ahí, el
skill modifica el filesystem del proyecto del usuario (crea `CLAUDE.md`,
`NORTH/CONTEXT.md`, etc.).

## Stack por categoría

### Contenido

| Tipo | Formato | Ubicación |
|---|---|---|
| Skill router | Markdown con frontmatter YAML | `plugins/workia/skills/north/SKILL.md` |
| Skill references | Markdown | `plugins/workia/skills/north/references/*.md` |
| Templates | Markdown con placeholders `{{ }}` | `plugins/workia/skills/north/templates/*.template` |
| Hook scripts | Bash | `plugins/workia/skills/north/assets/hooks/*.sh` |
| Git hooks | Bash | `plugins/workia/skills/north/assets/git-hooks/*` |

### Configuración / manifests

| Archivo | Formato | Propósito |
|---|---|---|
| `.claude-plugin/marketplace.json` | JSON | Marketplace para Claude Code |
| `.agents/plugins/marketplace.json` | JSON | Marketplace para Codex/agents |
| `plugins/workia/.claude-plugin/plugin.json` | JSON | Plugin manifest (Claude Code) |
| `plugins/workia/.codex-plugin/plugin.json` | JSON | Plugin manifest (Codex) |
| `version.rax` | Texto plano | Versión semántica (`X.Y.Z`) |
| `CODEOWNERS` | Texto plano | Quién revisa qué paths |

### Documentación

| Formato | Uso |
|---|---|
| Markdown (Diátaxis) | `docs/` — reference, explanation, decisions |
| Mermaid embebido | Diagramas de secuencia (N3) |
| Keep a Changelog | `CHANGELOG.md` |

## Versiones runtime

| Componente | Versión |
|---|---|
| Plugin | `4.0.0` (en `version.rax` y manifests) |
| Skill | `4.0` (en `plugins/workia/skills/north/SKILL.md`) |
| Claude Code | Compatible con la familia actual (carga vía `claude plugin install`) |

## Dependencias externas

**Ninguna.** El plugin no instala paquetes del sistema, no requiere binarios
externos y no hace llamadas de red. Los hooks son scripts Bash puros con
utilidades estándar (`git`, `wc`, `tr`, `sed`, `awk`).

## Compatibilidad

| Plataforma | Estado |
|---|---|
| Claude Code (CLI) | ✅ Soporte principal |
| Codex / agents | ✅ Vía `.agents/plugins/marketplace.json` |
| Otros runtimes | El formato `marketplace.json` es específico de Claude Code. La presencia del manifest paralelo para Codex/agents cubre ese caso. |

## Licencia

Toda la obra del repositorio — metodología, skill, documentación, templates, manifests, hooks — está licenciada bajo [Creative Commons Attribution 4.0 International (CC BY 4.0)](../../LICENSE.md).

---

*Ver [`folder-structure.md`](folder-structure.md) para el árbol de carpetas.*