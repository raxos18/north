# Git Hooks para NORTH

Hooks de Git opcionales que complementan el skill.

## `pre-push` — Recordatorio de `/north`

**Qué hace:** antes de que Git ejecute el push, imprime un recordatorio si hay commits desde el último `/north` registrado y realmente estás pusheando trabajo nuevo.

**Qué NO hace:**
- No bloquea el push (siempre termina con `exit 0`, incluso ante error interno — no usa `set -e`)
- No modifica archivos
- No se comunica con Claude (solo imprime texto)
- No hace nada si el repo no tiene carpeta `NORTH/`
- No molesta en deletions de rama ni cuando no se pushea nada nuevo (lee stdin de git)

**Output de ejemplo:**

```
  ┌─ 🧭 NORTH ──────────────────────────────────
  │  7 commits sin procesar desde el último /north
  │  Corre /north para procesarlos (decisiones, ADRs, deuda)
  │  antes de cerrar sesión.  ·  bypass: git push --no-verify
  └─────────────────────────────────────────────
```

## Instalación

### Opción 1 — Manual (un proyecto a la vez)

```bash
cp <ruta-al-skill>/assets/git-hooks/pre-push .git/hooks/pre-push
chmod +x .git/hooks/pre-push
```

### Opción 2 — Con Husky (si tu proyecto ya lo usa)

No sobrescribas el pre-push de Husky. Agrega la línea que invoca el hook de NORTH
dentro de `.husky/pre-push`, o pídele a Claude que lo integre.

### Opción 3 — Pídele a Claude que lo instale

```
Tú: Instala el git hook pre-push de NORTH en este repo
Claude: [valida, copia a .git/hooks/, lo hace ejecutable — sin pisar hooks de terceros]
```

## Cómo funciona internamente

Lee `NORTH/.north-last-sync` (SHA del último commit procesado). Si el HEAD actual
difiere y estás pusheando trabajo nuevo, cuenta los commits y muestra el recordatorio.
Si el marcador no existe (nunca se corrió `/north`), cuenta desde el inicio.

Git le pasa por stdin las refs que se van a pushear; el hook las lee para no
recordar en deletions ni cuando no hay nada nuevo que pushear. Cada llamada a git
está protegida para que un SHA reescrito (rebase) nunca aborte el push.

## Bypass / desinstalación

```bash
git push --no-verify        # saltar el recordatorio una vez
rm .git/hooks/pre-push      # desinstalar
```

---

*NORTH Methodology · Git hooks · opcional*