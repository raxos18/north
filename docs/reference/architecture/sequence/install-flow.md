# Install flow

Flujo end-to-end desde que un usuario decide instalar NORTH hasta que el skill
está activo en una sesión de Claude Code sobre su proyecto.

## Vista general

```mermaid
sequenceDiagram
    autonumber
    actor User as Usuario
    participant CLI as Claude Code CLI
    participant GH as GitHub (raxos18/north)
    participant FS as Filesystem local
    participant CC as Claude Code runtime
    participant Skill as Skill NORTH

    User->>CLI: claude plugin marketplace add raxos18/north
    CLI->>GH: GET /repos/raxos18/north/contents/.claude-plugin/marketplace.json
    GH-->>CLI: marketplace.json
    CLI->>FS: cache del marketplace en ~/.claude/plugins/

    User->>CLI: claude plugin marketplace update north
    CLI->>GH: GET /repos/raxos18/north/contents/.claude-plugin/marketplace.json
    GH-->>CLI: marketplace.json (versión nueva)
    CLI->>FS: actualiza cache

    User->>CLI: claude plugin install workia@north
    CLI->>GH: GET /repos/raxos18/north/contents/plugins/workia/
    GH-->>CLI: plugin.json, skill/, assets/
    CLI->>FS: instala plugin en ~/.claude/plugins/cache/

    User->>CC: abre sesión en <proyecto>
    User->>CC: escribe /north
    CC->>FS: lee CLAUDE.md, NORTH/, plugins/workia/skills/north/
    CC->>Skill: activa router de NORTH
    Skill->>FS: lee SKILL.md + references/behavior-status.md
    Skill-->>CC: briefing (estado, drift, hooks, próximos pasos)
    CC-->>User: muestra briefing
```

## Pasos en detalle

### 1. Agregar el marketplace

```bash
claude plugin marketplace add raxos18/north
```

Claude Code descarga `.claude-plugin/marketplace.json` desde GitHub y cachea
los metadatos localmente. A partir de aquí, `north` es un marketplace conocido.

### 2. Actualizar el marketplace

```bash
claude plugin marketplace update north
```

Re-fetchea el `marketplace.json` y detecta nueva versión del plugin
`workia`. Sin este paso, las nuevas versiones no se ven.

### 3. Instalar el plugin

```bash
claude plugin install workia@north
```

Claude Code:

1. Lee `marketplace.json` para resolver `workia@north`.
2. Encuentra `plugins/workia/` en este repo (source local).
3. Lee `plugins/workia/.claude-plugin/plugin.json` y `.codex-plugin/plugin.json`.
4. Copia el árbol de `plugins/workia/skills/` al cache de plugins local.
5. Registra el plugin en la configuración del usuario.

### 4. Activar en una sesión

```bash
# Dentro de <proyecto> del usuario
/north
```

El runtime de Claude Code:

1. Detecta que `workia` está instalado y `north` es un skill dentro.
2. Lee `SKILL.md` (frontmatter + body) como router.
3. Identifica la señal (`/north` sin args → `behavior-status`).
4. Carga `references/behavior-status.md` bajo demanda.
5. Ejecuta el briefing: lee `CLAUDE.md` (si existe), `NORTH/CONTEXT.md`,
   cuenta commits desde el último sync, detecta hooks instalados, propone
   siguientes acciones.

### 5. Bootstrap inicial (primera vez)

Si `CLAUDE.md` o `NORTH/` no existen, el status briefing ofrece correr
`/north init`:

```mermaid
sequenceDiagram
    autonumber
    actor User as Usuario
    participant Skill as Skill NORTH
    participant FS as Filesystem del proyecto

    User->>Skill: /north init
    Skill->>FS: lee archivos existentes (stack, manifests)
    Note over Skill: infiere lenguaje, framework,<br/>CI/CD, dependencias
    Skill->>FS: propone CLAUDE.md (draft)
    Skill->>FS: propone NORTH/CONTEXT.md (sprint actual)
    User->>Skill: aprueba con diff
    Skill->>FS: escribe archivos aprobados
    Skill-->>User: norte inicializado, nivel 1
```

## Estados de error y recuperación

| Falla | Síntoma | Recuperación |
|---|---|---|
| Sin red al `marketplace add` | Error de fetch | Verificar conexión, retry |
| `version.rax` y manifest no coinciden | Warning al instalar | Sincronizar versiones (ver `docs/reference/testing.md`) |
| `SKILL.md` corrupto | `/north` no responde | Re-instalar el plugin |
| Hook instalado pero no ejecutable | `/north heal` lo detecta | `chmod +x` sobre el script |

---

*Ver [`testing.md`](../../reference/testing.md) para validar la instalación
localmente antes de publicar.*