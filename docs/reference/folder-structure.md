# Folder structure

Forma del árbol de carpetas, qué vive dónde, y por qué.

## Vista de árbol

```
.
├── .agents/                                    # Marketplace para Codex/agents
│   └── plugins/
│       └── marketplace.json
├── .claude-plugin/                             # Marketplace para Claude Code
│   └── marketplace.json
├── plugins/
│   └── workia/                                 # Plugin entregable
│       ├── .claude-plugin/
│       │   └── plugin.json
│       ├── .codex-plugin/
│       │   └── plugin.json
│       └── skills/
│           └── north/                          # Skill NORTH (entregable final)
│               ├── SKILL.md                    # Router de comportamiento
│               ├── README.md                   # Guía del skill (idioma del usuario)
│               ├── references/                 # 18 archivos de detalle por comportamiento
│               ├── templates/                  # Plantillas (CLAUDE.md, CONTEXT, …)
│               └── assets/
│                   ├── hooks/                  # PreToolUse trim
│                   └── git-hooks/              # pre-push
├── docs/                                       # Documentación técnica (Diátaxis)
│   ├── README.md                               # Índice navegable
│   ├── reference/
│   │   ├── tech-stack.md
│   │   ├── folder-structure.md                 # Este archivo
│   │   ├── observability.md
│   │   ├── testing.md
│   │   └── architecture/
│   │       ├── README.md
│   │       └── sequence/
│   │           └── install-flow.md
│   ├── explanation/
│   │   └── how-it-was-built.md
│   └── decisions/
│       ├── README.md
│       └── 0001-plugin-layout.md
├── README.md                                   # Portada del marketplace
├── CONTRIBUTING.md                             # Cómo contribuir
├── CHANGELOG.md                                # Historial de cambios
├── SECURITY.md                                 # Política de seguridad
├── CODEOWNERS                                  # Quién revisa qué paths
└── version.rax                                 # Versión semántica (X.Y.Z)
```

## Convenciones de nombrado

| Cosa | Convención | Ejemplo |
|---|---|---|
| Marketplace | kebab-case | `north` |
| Plugin | kebab-case | `workia` |
| Skill | kebab-case | `north` |
| Archivos Markdown | `kebab-case.md` | `behavior-status.md` |
| Templates | `<nombre>.md.template` | `CLAUDE.md.template` |
| ADRs | `NNNN-titulo-en-kebab-case.md` | `0001-plugin-layout.md` |
| Hook scripts | `kebab-case.sh` o sin extensión si es git hook | `pretooluse-trim.sh`, `pre-push` |

## ¿Por qué `plugins/workia/` y no `plugins/north/`?

El **plugin** se llama `workia` y el **marketplace** se llama `north`. La
instalación se hace como `workia@north` (plugin@marketplace). El nombre del
directorio sigue el del plugin para que sea trivial mapear
`plugins/<plugin>/` ↔ `claude plugin install <plugin>@<marketplace>`.

Esta decisión está documentada en
[`docs/decisions/0001-plugin-layout.md`](../decisions/0001-plugin-layout.md).

## Reglas

1. **Nada de carpetas vacías.** Si una categoría no tiene contenido real, no se
   crea (regla #8 de docti). Cuando nazca su primer archivo real, nace la
   carpeta.
2. **Los manifests JSON son la fuente de verdad de versiones.** `version.rax`
   debe coincidir con el campo `version` de todos los manifests JSON.
3. **Los hooks ejecutan Bash.** Cualquier cambio bajo `assets/` requiere revisión
   cuidadosa (CODEOWNERS).
4. **Las plantillas usan placeholders `{{ }}`.** El skill los reemplaza con
   valores inferidos en el bootstrap.

---

*Para el stack tecnológico, ver [`tech-stack.md`](tech-stack.md).*