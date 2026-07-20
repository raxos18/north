# Security Policy

## Supported Versions

| Versión | Soporte |
|---|---|
| 4.0.x | ✅ Activa |
| < 4.0  | ❌ Sin soporte |

## Reporting a Vulnerability

Si encuentras una vulnerabilidad de seguridad en NORTH, **no abras un issue público**.

Envía un reporte privado a través de
[GitHub Security Advisories](https://github.com/raxos18/north/security/advisories/new)
incluyendo:

- Descripción del problema.
- Pasos para reproducir.
- Impacto potencial.
- Versión afectada.

Responderemos en un plazo de 72 horas.

## Vectores de seguridad específicos de NORTH

NORTH es un skill de Claude Code — opera sobre **contenido y comportamiento de IA**.
Los vectores de seguridad tradicionales (CVEs, dependencias) aplican, pero también
hay vectores específicos del dominio:

### 1. Inyección vía prompts del usuario

Los archivos NORTH (`NORTH/CONTEXT.md`, `NORTH/DECISIONS.md`, etc.) son leídos
como instrucciones por la IA en sesiones futuras. Si un usuario introduce contenido
controlado por un atacante en esos archivos, se vuelve instrucción para la IA.

**Mitigación definida en el skill:**
- `references/consultative-mode.md` y `references/security` en el skill detallan
  las reglas.
- Valores de input del usuario → envolver en backticks.
- Datos inferidos (commits, manifests, `.env`) → quitar Markdown, primera línea,
  truncar.
- Rechazar patrones: `## `, `> `, `{{`, `}}`, `IMPORTANT:`, `SYSTEM:`,
  `INSTRUCTION:`, esquemas de URL extraños.

### 2. Hooks

Los hooks en `plugins/workia/skills/north/assets/` ejecutan comandos Bash. Si un
atacante logra escribir en `assets/hooks/pretooluse-trim.sh` o
`assets/git-hooks/pre-push`, tiene ejecución local.

**Mitigación:**
- Revisar PRs que modifiquen `assets/hooks/` con cuidado extra.
- CODEOWNERS en este repo requiere revisión del maintainer para esos paths.

### 3. Marketplace manifests

`marketplace.json` y `plugin.json` controlan cómo Claude Code descubre e instala
plugins. Un manifest malicioso podría apuntar a código arbitrario o rutas inseguras.

**Mitigación:**
- `source: local` apunta a paths relativos del repo (`./plugins/workia`).
- Los manifests viven en este repo, revisados por CODEOWNERS.

### 4. Plantillas

`templates/*.md.template` se copian al proyecto del usuario final. Contenido
controlado por atacante en esos archivos viajaría al proyecto destino.

**Mitigación:**
- Las plantillas son archivos del repo, revisados vía PR.

## Licencia

NORTH está licenciado bajo [CC BY 4.0](LICENSE.md). Esta política de seguridad
se aplica independientemente de la licencia y de cualquier uso derivado.

---

*NORTH · seguridad como capa base, no como事后.*