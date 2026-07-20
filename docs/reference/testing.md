# Testing

Cómo se valida este repositorio. **No hay tests unitarios ni de integración**
porque no hay código ejecutable — las validaciones son de **estructura,
formato y consistencia de manifests**.

## Validaciones manuales (pre-PR)

### 1. JSON válido

Todos los manifests deben parsear como JSON:

```bash
for f in .agents/plugins/marketplace.json \
         .claude-plugin/marketplace.json \
         plugins/workia/.claude-plugin/plugin.json \
         plugins/workia/.codex-plugin/plugin.json; do
  python3 -m json.tool "$f" > /dev/null && echo "OK: $f"
done
```

### 2. Versiones consistentes

`version.rax` debe coincidir con el campo `version` en cada manifest JSON:

```bash
v=$(cat version.rax | tr -d '[:space:]')
for f in .claude-plugin/marketplace.json \
         .agents/plugins/marketplace.json \
         plugins/workia/.claude-plugin/plugin.json \
         plugins/workia/.codex-plugin/plugin.json; do
  declared=$(python3 -c "import json,sys; print(json.load(open('$f'))['metadata' if 'metadata' in json.load(open('$f')) else 'plugins'][0]['version'])" 2>/dev/null)
  [[ "$v" == "$declared" ]] && echo "OK: $f -> $declared" || echo "MISMATCH: $f -> $declared (esperado $v)"
done
```

<!-- TODO: verificar este script con la estructura real de cada JSON.
Los manifests .claude-plugin/marketplace.json tienen la versión en `metadata.version`,
mientras que los plugin.json la tienen en `version` raíz. -->

### 3. Frontmatter de SKILL.md

`plugins/workia/skills/north/SKILL.md` debe tener frontmatter YAML válido:

```bash
head -1 plugins/workia/skills/north/SKILL.md | grep -q '^---$' && echo "OK: frontmatter presente"
```

### 4. Hooks ejecutables

Los scripts en `assets/` deben ser ejecutables:

```bash
for f in plugins/workia/skills/north/assets/hooks/*.sh \
         plugins/workia/skills/north/assets/git-hooks/*; do
  [[ -x "$f" ]] && echo "OK: $f ejecutable" || echo "FIX: chmod +x $f"
done
```

### 5. Bash syntax check en hooks

```bash
bash -n plugins/workia/skills/north/assets/hooks/pretooluse-trim.sh && echo "OK: pretooluse-trim.sh syntax"
bash -n plugins/workia/skills/north/assets/git-hooks/pre-push && echo "OK: pre-push syntax"
```

### 6. Enlaces internos rotos

Verificar que los links relativos en los Markdown apunten a archivos existentes:

```bash
# Pseudo-check: requiere una herramienta como markdown-link-check.
# Si no está instalada: grep manual para los enlaces más críticos.
grep -rn '\.\./\.\./' plugins/workia/skills/north/README.md
```

<!-- TODO: instalar `markdown-link-check` en CI. -->

### 7. Diátaxis — sin carpetas vacías

```bash
find docs/ -type d -empty
# No debe devolver nada. Si devuelve,违反了 regla #8.
```

## Validaciones automáticas (futuro, N5)

Cuando se active GitHub Actions (todavía no hay `.github/workflows/`), se pueden
agregar:

- `docs-validate.yml` — corre los 7 checks anteriores en cada PR.
- `marketplace-schema.yml` — valida los manifests contra un JSON Schema.
- `hook-syntax.yml` — `bash -n` en todos los scripts de `assets/`.

## Smoke test manual (post-instalación)

Si quieres verificar el plugin end-to-end después de un cambio:

```bash
# En un proyecto de prueba:
mkdir /tmp/north-smoke && cd /tmp/north-smoke
git init
claude plugin install workia@north
# En sesión de Claude Code:
# /north init
# /north status
# /north heal
```

Verifica que `CLAUDE.md` y `NORTH/CONTEXT.md` se crean, y que `/north heal`
reporta "All clear".

---

*Ver [`observability.md`](observability.md) para las señales observables en uso.*