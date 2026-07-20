# Behavior — Status (`/north`, `/north status`)

Trigger: `/north`, `/north status`, start of session with strong signal.

## Sequence

1. **Read context** (targeted, lean):
   - `cat CLAUDE.md` (full — minimal manifest)
   - `cat NORTH/CONTEXT.md` (full — designed <80 lines)
   - If level ≥ 3: `grep "🔴" NORTH/BACKLOG.md` + count
   - `cat NORTH/.north-last-sync 2>/dev/null` (drift check)

2. **Drift detection:**
   ```bash
   LAST=$(cat NORTH/.north-last-sync 2>/dev/null)
   HEAD=$(git rev-parse HEAD 2>/dev/null)
   if [ -n "$LAST" ] && [ "$LAST" != "$HEAD" ]; then
     DRIFT_COUNT=$(git rev-list --count "$LAST..HEAD" 2>/dev/null)
   fi
   ```

3. **Lightweight validation:**
   - Expected files for current level exist
   - CONTEXT.md under 80 lines
   (Full validation + version check live in `/north heal`, not here.)

3b. **Hook detection** (cheap — two path checks). Hooks are important: the trim hook saves tokens on every command, the pre-push hook prevents lost work. Detect if missing:
   ```bash
   # PreToolUse trim hook: file present AND registered in settings
   TRIM_OK=false
   if [ -f .claude/hooks/pretooluse-trim.sh ] && grep -q "pretooluse-trim" .claude/settings.json 2>/dev/null; then
     TRIM_OK=true
   fi
   # Pre-push hook: present and is NORTH's
   PUSH_OK=false
   if [ -f .git/hooks/pre-push ] && grep -q "north" .git/hooks/pre-push 2>/dev/null; then
     PUSH_OK=true
   fi
   ```
   Surface missing hooks as one compact line in the briefing (step 4). Don't make it a blocking prompt — a persistent one-liner, not an interruption. `/north heal` covers this in depth. See `references/hook-installation.md`.


4. **Emit briefing** (compact, action-oriented):

   ```
   📍 Sprint: <name> · objetivo: <one-liner>
   🎯 Ahora: <P1 task> — <status>
   ⚠️  <N> bloqueantes 🔴 (level 3+, only if any)
   🔄 <N> commits sin procesar (only if drift)
   🧮 Contexto ~<N>% → /north compact (only if >60%)
   🪝 Hooks sin instalar: trim + pre-push → /north heal (only if missing)

   ¿Seguimos con esto? (o /north next para enfocar)
   ```

   The briefing is about **what to do**, not vanity stats. No session counts, no "days active". Surface what helps the developer act: the focus, the blockers, the drift.

   The `🪝` line appears whenever a hook is missing (from step 3b) — persistent until installed, but only ever one compact line naming which hooks. If the user says they don't want them, drop it for the session; heal will still note it. It names only what's missing (e.g. just `trim` if pre-push is present).

5. **Context load estimate** (only surfaced if heavy):
   Rough heuristic (not exact tokens): lines NORTH reads this session + conversation length → coarse band <40% / 40-60% / >60%. Only show the `🧮` line at >40%; suggest compact at >60%. See `references/token-economy.md`.

6. **Consultative check:** if CONTEXT or the briefing reveals ambiguity in the current priority (e.g. P1 is vague, two priorities compete), ask — with options — before assuming. See `references/consultative-mode.md`.

## `/north` universal logic

When user types just `/north`:
- Accumulated batch → surface it (sync)
- Drift → show it in briefing
- Otherwise → standard briefing
- Everything up to date → "Todo al día. ¿En qué trabajamos?"