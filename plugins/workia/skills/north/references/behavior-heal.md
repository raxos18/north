# Behavior — Heal (`/north heal`)

Reports findings. Never auto-fixes. Run periodically (e.g. every couple weeks) or when something feels off.

## Version check (first)

Compare installed skill version (the `v4.0` line in `SKILL.md`) against the project's `north_skill_version` in CLAUDE.md:
- project `<` installed → offer migration (map below)
- project `==` installed → OK
- project `>` installed → warn: skill install is behind; suggest updating the skill

Runs in heal, not every `/north` — a project's version doesn't change between sessions, so checking each session is wasted work.

### Migration offer

```
🧭 NORTH: proyecto en v3.0, skill instalado v4.0.
   Cambios: economía de tokens, /north compact, modo consultivo, .claude/rules/.
   a) Sí, migrar ahora
   b) Ver qué cambia primero
   c) Ahora no
```
Never auto-migrate. If user picks (c), don't re-offer this session.

### Migration map → 4.0 (from 3.x)

Apply only the steps between the project's version and installed:
1. **CLAUDE.md → minimal.** Strip to: one-line identity (only if real), preferences, NORTH section. Move stack/conventions/verify detail to `.claude/rules/` (create files only for what's real — no placeholders).
2. Set `north_skill_version: 4.0`.
3. Create `NORTH/DECISIONS-archive.md` (only if level ≥ 2).
4. Remove old `.north-stats` if present (v4 dropped vanity metrics).
5. Offer hooks: PreToolUse trim + pre-push reminder (`references/hook-installation.md`).
6. Check file sizes vs the 400-line rule below; propose archiving/compacting if over.
7. Commit: `🔧 chore(north): migrate to v4.0`

Migration is a proposal — show the diff, get "sí", apply. Preserve all content; never renumber or rewrite existing ADRs. Run heal again after to confirm.

## Level-aware checks

Only check files that exist for the current level. Don't warn about missing DECISIONS.md at level 1.

## Structure checks

```bash
# Always (level 1+)
ls CLAUDE.md NORTH/CONTEXT.md 2>/dev/null

# Level 2+
ls NORTH/DECISIONS.md 2>/dev/null

# Level 3+
ls NORTH/BACKLOG.md 2>/dev/null

# Level 4+
ls -d NORTH/VIABILITY NORTH/VIABILITY/_approved NORTH/VIABILITY/_rejected 2>/dev/null

# Level 5+
ls -d NORTH/SPECS 2>/dev/null
```

## Hook check (important)

Hooks are important and easy to lose (a fresh clone doesn't carry `.git/hooks/`, a teammate may not have installed them). Verify both, in depth:

```bash
# 1. PreToolUse trim hook (token saver)
[ -f .claude/hooks/pretooluse-trim.sh ] && echo "file: ok" || echo "file: MISSING"
grep -q "pretooluse-trim" .claude/settings.json 2>/dev/null && echo "registered: ok" || echo "registered: MISSING"
command -v jq >/dev/null && echo "jq: ok" || echo "jq: missing (hook passes through until installed)"

# 2. Pre-push reminder hook (drift)
if [ -f .git/hooks/pre-push ]; then
  grep -q "north" .git/hooks/pre-push 2>/dev/null && echo "pre-push: north" || echo "pre-push: third-party (don't overwrite)"
else
  echo "pre-push: MISSING"
fi
```

Report what's missing and offer to install (with options — the file is present but not registered is a different fix than fully absent):
```
🪝 Hooks:
   ❌ trim hook no instalado (pierdes ahorro de tokens en cada comando)
   ✅ pre-push OK
   ¿Instalo el trim hook? (sí / no)
```
Installation steps live in `references/hook-installation.md`. If the file exists but isn't registered in settings.json, the fix is just the registration (merge the array), not re-copying. Never overwrite a third-party pre-push hook.

## CLAUDE.md validation

CLAUDE.md is minimal by design (v4). Check:
- `north_skill_version` field present
- `north_level` field present and valid (1-5)
- Has a NORTH section
- Under 120 lines (if over → propose moving detail to `.claude/rules/`)
- NO empty/`{{PENDIENTE}}` sections (those shouldn't exist — flag if found)

Don't expect Stack/Conventions/Integrations sections inline — that detail lives in `.claude/rules/` now.

## Format checks (per level)

**CONTEXT.md:** has Now/State/Next/History sections. Now has objective. Under 80 lines.
**DECISIONS.md:** ADR entries have 6 fields. IDs sequential.
**BACKLOG.md:** has Critical/Debt/TODOs/Context pending sections.
**SPEC files:** naming follows SPECNNN-<feature>.md. IDs sequential.

## Cross-reference checks (level 2+)

- ADR "Superseded by ADR-XXX" → ADR-XXX exists
- SPEC references viability → file exists
- SPEC in 🟢/✅ + large scope → viability should exist
- SPEC in 🟢/✅ → ADRs extracted should not be empty

## Size/age + the 400-line rule (token health)

Every NORTH file Claude reads often must stay lean. Check line counts:

```bash
wc -l CLAUDE.md NORTH/CONTEXT.md NORTH/DECISIONS.md NORTH/BACKLOG.md 2>/dev/null
```

Limits and the fix proposed per file (the strategy is hybrid — depends on file type):

| File | Soft limit | Hard limit | Over-limit fix |
|---|---|---|---|
| `CLAUDE.md` | 120 | 150 | **Split** — move detail to `.claude/rules/` or `@imports`. Keep only universal instructions. |
| `CONTEXT.md` | 60 | 80 | **Compress** — run `/north compact`. Rewrite tighter, drop stale state. |
| `DECISIONS.md` | 300 | 400 | **Archive** — move oldest ADRs to `DECISIONS-archive.md`, leave a one-line index entry each. |
| `BACKLOG.md` | 200 | 300 | **Archive** — move done/dismissed items to the 📦 Archived section or out to `BACKLOG-archive.md`. |
| `SPEC files` | 400 | 500 | **Split** — break into sub-specs (SPEC003a, SPEC003b) or move detail to a design doc. |

Also:
- Context pending > 30 days → info
- Backlog items > 90 days → warn
- Active viability > 14 days → info

### Archive strategy (DECISIONS.md)

When DECISIONS.md exceeds 400 lines:
1. Identify ADRs older than the most recent ~15, OR any marked "Superseded".
2. Propose moving them to `NORTH/DECISIONS-archive.md`.
3. In DECISIONS.md, replace each archived ADR with a one-line index entry:
   ```
   - ADR-003: Usar Redis para sesiones (2026-01) → archive
   ```
4. `DECISIONS-archive.md` is NEVER auto-read. Claude reads it only when the user asks about an archived decision.

This keeps the file Claude reads each session small, while preserving full history.

### Compress strategy (CONTEXT.md)

When CONTEXT.md exceeds 80 lines → it's accumulating stale state. Trigger `/north compact` (see `references/behavior-compact.md`): rewrite preserving decisions + current state, drop resolved tangents.

## Report (diff-style)

```
🔍 NORTH health check

✅ Estructura: OK
🪝 Hooks: trim hook sin instalar (pre-push OK)
📏 Tamaño: DECISIONS.md 420 ln (>400) → archivar 12 ADRs viejos
⚠️  Formato: ADR-007 sin "Consecuencias"
❌ Referencia: ADR-003 → ADR-009 no existe

¿Corregimos? (instalo el trim hook, archivo DECISIONS y arreglo ADR-007)
```