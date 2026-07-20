# Contributing

NORTH es un marketplace/plugin para Claude Code. Las contribuciones pueden venir en
tres formas:

1. **Issues** — bugs, ideas, propuestas de mejora del skill `north`.
2. **Pull requests** — cambios al marketplace (`.claude-plugin/`, `.agents/`),
   al plugin (`plugins/workia/`) o al skill (`plugins/workia/skills/north/`).
3. **Discusiones** — dudas sobre la metodología, casos de uso, ejemplos.

## Antes de abrir un PR

- Lee el [README.md](README.md) para entender qué hace NORTH.
- Revisa `CHANGELOG.md` para ver el historial de cambios.
- Si tu cambio es grande o afecta el modelo del marketplace/plugin, abre primero
  un issue para discutir el enfoque.

## Convención de commits

Conventional Commits con emoji (definido por NORTH, vive en
`plugins/workia/skills/north/references/commit-convention.md`):

| Tipo | Emoji | Uso |
|---|---|---|
| `feat` | ✨ | Nueva funcionalidad |
| `fix` | 🐛 | Corrección de bug |
| `docs` | 📚 | Solo documentación |
| `style` | 💅 | Formato sin cambio de comportamiento |
| `refactor` | ♻️ | Cambio interno sin nueva funcionalidad ni fix |
| `perf` | ⚡ | Mejora de rendimiento |
| `test` | 🧪 | Tests |
| `build` | 🏗 | Build system o dependencias externas |
| `ci` | 🔄 | Integración continua |
| `chore` | 🔧 | Tareas de mantenimiento |
| `revert` | ⏪ | Revertir un cambio |
| `security` | 🔐 | Parches de seguridad |

Formato: `<emoji> <tipo>: <descripción corta>`.

## Versionado

`version.rax` sigue [Semantic Versioning](https://semver.org/):

- **PATCH** — bug fixes / correcciones menores (`4.0.0` → `4.0.1`)
- **MINOR** — nuevas funcionalidades compatibles (`4.0.0` → `4.1.0`)
- **MAJOR** — rompe compatibilidad / elimina API (`4.0.0` → `5.0.0`)

El marketplace y el plugin (`plugins/workia/.claude-plugin/plugin.json` y
`plugins/workia/.codex-plugin/plugin.json`) deben mantener la misma `version`
que `version.rax`.

## Estructura del repositorio

- `.agents/plugins/marketplace.json` — manifest para Codex/agents.
- `.claude-plugin/marketplace.json` — manifest para Claude Code.
- `plugins/workia/` — plugin entregable.
- `plugins/workia/skills/north/` — skill NORTH.
- `docs/` — documentación técnica Diátaxis.
- `CHANGELOG.md` — log de cambios.
- `version.rax` — versión actual.

## Pruebas

Este repositorio no tiene código ejecutable. Las "pruebas" son:

- **Validación de JSON**: cada `marketplace.json` y `plugin.json` debe parsear
  como JSON válido.
- **Lint de Markdown**: los enlaces internos deben resolverse.
- **Conventional commits**: el formato debe respetarse.

Antes de abrir un PR, ejecuta al menos:

```bash
# Validar JSONs
for f in .agents/plugins/marketplace.json .claude-plugin/marketplace.json \
         plugins/workia/.claude-plugin/plugin.json \
         plugins/workia/.codex-plugin/plugin.json; do
  python3 -m json.tool "$f" > /dev/null && echo "OK: $f"
done
```

## Reportar problemas de seguridad

Ver [SECURITY.md](SECURITY.md).

---

*Gracias por contribuir a NORTH.*