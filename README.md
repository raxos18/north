# NORTH

> Marketplace de plugins para Claude Code. Skill: NORTH — metodología para proyectos de larga duración.

Este repositorio aloja el marketplace **`raxos18/north`** y su plugin **`workia`**, que entrega el skill **NORTH**: una metodología que le da a Claude **memoria persistente y criterio** a lo largo de un proyecto de software. Recuerda el *por qué* de tus decisiones, te dice en qué trabajar, hace las preguntas correctas antes de escribir código, y mantiene el contexto liviano.

## Instalación

### Claude Code

```bash
# Agrega el marketplace (una sola vez)
claude plugin marketplace add raxos18/north

# Actualiza cuando haya una nueva versión
claude plugin marketplace update north

# Instala el plugin workia@north
claude plugin install workia@north
```

### Codex

```bash
# Agrega el marketplace desde el repo (una sola vez)
codex plugin marketplace add git@github.com:raxos18/north.git

# Instala el plugin workia@north
codex plugin add workia@north
```

Después de instalar, abre una sesión en tu proyecto y escribe `/north`. Claude escanea el proyecto, infiere el stack y te pregunta el objetivo del sprint.

## Qué contiene este repositorio

```
.
├── .agents/plugins/marketplace.json     # Marketplace para Codex/agents
├── .claude-plugin/marketplace.json      # Marketplace para Claude Code
├── plugins/workia/                      # Plugin workia (entregable)
│   ├── .claude-plugin/plugin.json
│   ├── .codex-plugin/plugin.json
│   └── skills/north/                    # Skill NORTH
│       ├── SKILL.md                     # Router de comportamiento
│       ├── README.md                    # Guía de uso del skill
│       ├── references/                  # 18 archivos de detalle por comportamiento
│       ├── templates/                   # Plantillas (CLAUDE.md, CONTEXT, DECISIONS, …)
│       └── assets/                      # Hooks listos para instalar
└── README.md                            # Este archivo
```

## Marketplace y plugin

- **Marketplace:** `north` — publicado desde este repo (`raxos18/north`).
- **Plugin:** `workia@north` — versión actual `4.0.0`.
- **Skills incluidos:** `north`.

Los manifests (`.agents/plugins/marketplace.json`, `.claude-plugin/marketplace.json`, `plugins/workia/.claude-plugin/plugin.json`, `plugins/workia/.codex-plugin/plugin.json`) describen el plugin con nombre, versión, autor y metadatos consistentes.

## Cómo usar NORTH

Una vez instalado el plugin, dentro de cualquier proyecto:

1. Escribe `/north init` para inicializar NORTH en ese proyecto (crea `CLAUDE.md` y `NORTH/`).
2. En sesiones futuras, escribe `/north` para un briefing: dónde estás, qué sigue, qué cambió.
3. Usa los sub-comandos (`next`, `sync`, `heal`, `resume`, `compact`, `init`) según la necesidad.

La guía completa de uso —comandos, niveles progresivos, contexto, hooks, plantillas, principios— vive en el README del skill:

→ [`plugins/workia/skills/north/README.md`](plugins/workia/skills/north/README.md)

---

## Licencia

NORTH está licenciado bajo [Creative Commons Attribution 4.0 International (CC BY 4.0)](LICENSE.md). Puedes compartir, modificar y usar comercialmente, siempre con atribución.

---

*NORTH · marketplace + skill para ejecutar proyectos con Claude Code.*