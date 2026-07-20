# Hooks — installation

NORTH uses two optional hooks. Both are Claude-Code-native and installed during Bootstrap or on request.

## 1. PreToolUse output-trim hook (token saver)

Trims noisy command output before it reaches the model. Source: `assets/hooks/pretooluse-trim.sh`.

It rewrites, before execution, only navigation/inspection commands that are almost never needed in full:
- **git:** `log`→`--oneline -20`, `status`→`-s`, `diff`/`show`→`--stat`, `branch -a`→capped
- **filesystem:** `ls -laR`/`ls -R`→`ls`, `find`→`| head -200`, `tree`→`-L 2 | head`, `du`→capped, `df`→`-h`
- **search:** recursive `grep -r`/`rg` without a limiting flag→`| head -200`
- **package managers:** `npm/pnpm/yarn ls`→`--depth=0`, `pip list/freeze`→capped
- **processes/env:** `ps aux`, `env`, `printenv`→`| head -50`
- **containers/logs:** `docker ps/images`→capped, `docker logs`→`--tail 100`, `kubectl get/logs`→capped, `journalctl`→`-n 100`, `dmesg`→`tail -100`

**Conservative by design.** It NEVER touches content-reading commands (`cat`, `head`, `tail`, `less`, `curl`, `wget`) — those return what was deliberately requested. It never blocks a command, only rewrites to a leaner equivalent. It skips any command that already has a limiting flag (`--tail`, `-l`, `head`, etc.), and skips piped/chained/redirected commands entirely. Requires `jq`; if absent, passes everything through untouched.

### Install (Claude Code)

1. **Validate source before copying:**
   ```bash
   SRC="assets/hooks/pretooluse-trim.sh"
   [ -f "$SRC" ] && [ -s "$SRC" ] && bash -n "$SRC" && echo "✅ source valid"
   ```

2. **Copy into the project:**
   ```bash
   mkdir -p .claude/hooks
   cp assets/hooks/pretooluse-trim.sh .claude/hooks/
   chmod +x .claude/hooks/pretooluse-trim.sh
   ```

3. **Register in `.claude/settings.json`** (merge, don't overwrite existing settings):
   ```json
   {
     "hooks": {
       "PreToolUse": [
         {
           "matcher": "Bash",
           "hooks": [
             { "type": "command", "command": ".claude/hooks/pretooluse-trim.sh" }
           ]
         }
       ]
     }
   }
   ```
   If `settings.json` exists, read it, merge the `hooks.PreToolUse` array, write it back. Never clobber the user's other settings.

4. **Check jq is available:**
   ```bash
   command -v jq >/dev/null && echo "✅ jq present" || echo "⚠️ jq missing — hook will pass through until installed"
   ```

5. **Tell the user** it's active and that it only affects how commands are run, never blocks them.

### Why a hook and not a CLAUDE.md rule
CLAUDE.md instructions are followed ~70% of the time; the harness runs hooks 100% of the time. For something that must happen every time (trimming output), a hook is the right tool. Claude also picks lean flags on its own (working-style), but the hook is the guarantee.

## 2. Pre-push reminder hook (drift)

Reminds the user to run `/north` before pushing when there are commits since the last sync. Source: `assets/git-hooks/pre-push`.

### Install
1. Validate:
   ```bash
   SRC="assets/git-hooks/pre-push"
   [ -f "$SRC" ] && [ -s "$SRC" ] && bash -n "$SRC" && echo "✅ valid"
   ```
2. Check for existing hook at `.git/hooks/pre-push`:
   - none → copy
   - NORTH hook → skip
   - third-party (Husky) → don't overwrite; show lines to add
3. Copy + chmod:
   ```bash
   cp assets/git-hooks/pre-push .git/hooks/pre-push
   chmod +x .git/hooks/pre-push
   ```
4. Verify: `bash -n .git/hooks/pre-push && [ -s .git/hooks/pre-push ]`

### When to offer
During Bootstrap, or on request. Never during `/north status|heal|resume|compact`.

### Uninstall / bypass
- Remove: `rm .git/hooks/pre-push` or `rm .claude/hooks/pretooluse-trim.sh` (+ unregister in settings.json)
- Bypass push reminder once: `git push --no-verify`