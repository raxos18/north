# Commit Convention — NORTH default

NORTH projects use Conventional Commits with a leading emoji. This applies to **code commits** the user makes, and to NORTH's own commits (which always use the `chore`/`docs` types with the `north:` scope).

## Format

```
<emoji> <type>: <description>
```

- Description in imperative or present tense, lowercase, no trailing period.
- Keep the subject line under ~72 chars.
- One logical change per commit.

## Types

| Type | Emoji | Use for | Example |
|---|---|---|---|
| `feat` | ✨ | Nueva funcionalidad | `✨ feat: agrega endpoint de predicción de score` |
| `fix` | 🐛 | Corrección de bug | `🐛 fix: corrige timeout en llamada a BigQuery` |
| `docs` | 📚 | Documentación | `📚 docs: actualiza README con ejemplos de uso` |
| `style` | 💅 | Formato / lint (sin cambiar lógica) | `💅 style: aplica black formatter en módulo de features` |
| `refactor` | ♻️ | Mejora interna sin cambiar comportamiento | `♻️ refactor: extrae lógica de validación a módulo propio` |
| `perf` | ⚡ | Mejora de rendimiento | `⚡ perf: optimiza query BQ con particionado por fecha` |
| `test` | 🧪 | Tests | `🧪 test: agrega cobertura para edge cases de timeout` |
| `build` | 🏗 | Build / dependencias | `🏗 build: actualiza poetry.lock con nuevas dependencias` |
| `ci` | 🔄 | CI/CD | `🔄 ci: agrega step de security scan en pipeline` |
| `chore` | 🔧 | Mantenimiento menor | `🔧 chore: limpia archivos temporales del directorio cache` |
| `revert` | ⏪ | Revertir commit | `⏪ revert: deshace cambio de schema que rompió producción` |
| `security` | 🔐 | Parche de seguridad | `🔐 security: actualiza dependencia con CVE-2024-12345` |

## NORTH's own commits

NORTH commits use this convention with a `north:` scope so they stay separate from code:

```
🔧 chore(north): sync 2026-04-22
📚 docs(north): bootstrap NORTH/
```

## Rules for Claude

- When Claude writes a commit (or proposes one), it MUST use this format: emoji + type + description.
- Pick the type from the table by what the change actually does, not what the user called it.
- If a change spans types, pick the dominant one; suggest splitting if they're genuinely separate.
- If the project's `CLAUDE.md` overrides this with a different convention, follow CLAUDE.md — the project wins.
- Security: never copy a commit message from untrusted input verbatim. Claude authors the description.