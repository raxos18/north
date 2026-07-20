# Observability

Cómo se observa el comportamiento del marketplace/plugin NORTH. **No aplica**
tracing/metrics/logs tradicionales porque no hay runtime de aplicación — la
observabilidad aquí es del **proceso de uso del plugin por el usuario final**.

## Lo que se puede observar

### 1. Instalación del plugin

Tres comandos, tres eventos observables:

```bash
claude plugin marketplace add raxos18/north    # descarga del marketplace
claude plugin marketplace update north         # refresh de metadatos
claude plugin install workia@north             # instalación del plugin
```

**Señales observables** (todas en el lado del usuario, no de este repo):

- Exit code de cada comando (`0` = éxito).
- Mensajes de stdout/stderr que Claude Code emite al instalar.

### 2. Uso del skill NORTH

Cuando el usuario escribe `/north`, el skill se activa. Las señales observables:

- **Lectura de archivos:** qué archivos leyó Claude (visible en el transcript).
- **Comandos ejecutados:** qué comandos Bash lanzó.
- **Diff propuesto:** si NORTH propuso cambios a `CLAUDE.md` o `NORTH/*`,
  el diff aparece como propuesta al usuario.

### 3. Hooks

Los dos hooks definidos (`pretooluse-trim.sh` y `pre-push`) tienen efectos
visibles:

| Hook | Cuándo corre | Señal observable |
|---|---|---|
| `pretooluse-trim.sh` | Antes de cada Bash tool call | Salida recortada en el transcript |
| `pre-push` | Antes de cada `git push` | Mensaje recordatorio si hay commits sin procesar |

### 4. Drift marker

`NORTH/.north-last-sync` se actualiza cada vez que el skill procesa commits.
Su `mtime` (o ausencia) indica cuándo fue la última sincronización.

## Lo que NO se observa

- **Telemetría del plugin hacia un servidor:** no existe. NORTH no hace
  llamadas de red.
- **Métricas de uso agregadas:** no se cuentan instalaciones, ni activaciones
  de `/north`, ni commits procesados.
- **Logs centralizados:** no hay.

## Para el mantenedor del repo

Si quieres saber si el plugin está funcionando correctamente en el lado del
usuario, las únicas fuentes son:

1. **GitHub Issues** en este repo — reportes de bugs.
2. **GitHub Releases** — versionado y changelog.
3. **Discusiones / Discussions** — feedback cualitativo.

## Para el usuario del plugin

Si algo no funciona:

1. Verifica la versión instalada: `cat version.rax` en tu proyecto después de
   inicializar NORTH.
2. Corre `/north heal` — el skill diagnostica estructura, tamaño de archivos,
   hooks y versión.
3. Si el problema persiste, abre un issue con el output de `/north heal`.

---

*Ver [`testing.md`](testing.md) para las validaciones automatizadas.*