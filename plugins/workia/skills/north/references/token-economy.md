# Token Economy — NORTH as an active token manager

NORTH must reduce token use, not add to it. Five levers: measure, filter, orient, summarize, compress.

## 1. Measure

`/north status` estimates current context load and surfaces it only when it matters (>40%):
```
🧮 Contexto ~62% → /north compact
```

Estimate from: files NORTH reads each session (CLAUDE.md + CONTEXT.md + grep of BACKLOG) plus conversation length. A rough heuristic, not exact token counting — enough to warn.

Thresholds:
- **<40%** — healthy, don't even show it
- **40-60%** — show the `🧮` line, no action
- **>60%** — suggest `/north compact` and/or `/clear` after compacting

## 2. Filter

The PreToolUse hook (see `references/hook-installation.md`) trims noisy command output before it reaches the model:
- `git log` → capped to N lines, oneline format
- `git status` → short format
- `ls -R` / `find` → capped, directories summarized
- `git diff` → stat summary unless full diff requested

This stops thousand-line command dumps from eating context. Claude also picks lean flags itself (see working-style + below).

### Lean command habits (Claude does this without the hook too)
- `git log --oneline -10` not `git log`
- `git status -s` not `git status`
- `ls` not `ls -laR`
- `grep -c` for counts, `grep -l` for filenames-only
- `head`/`tail` on large files
- `rg --count` before reading matches

## 3. Orient

Before reading anything, ask: do I need this file, or just a part of it?
- Read the specific function, not the whole file (`grep -n` then targeted view).
- Read the SPEC being implemented, not all SPECs.
- Read DECISIONS only when the current task touches a past decision.

## 4. Summarize

When a tool returns a lot (test output, build logs, stack traces):
- Extract the signal (the failing assertion, the error line).
- Don't echo the full dump back to the user.
- Quote the 1-3 relevant lines.

## 5. Compress

NORTH files are kept lean by design and by maintenance:
- CONTEXT.md rewritten on `/north compact` to drop stale state.
- DECISIONS.md archived when >400 lines.
- BACKLOG.md archives done/stale items.
- `/north heal` flags any file over 400 lines.

## What NORTH itself costs

Be honest about NORTH's own footprint. Per session, NORTH loads:
- SKILL.md router (~143 lines, always)
- One behavior reference file (only when a behavior runs)
- CLAUDE.md + CONTEXT.md (the project's own context)

It does NOT load: all reference files, all templates, DECISIONS-archive, unused SPECs. If NORTH's own files grow, that's a bug — flag it in `/north heal`.