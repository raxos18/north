#!/usr/bin/env bash
# NORTH PreToolUse hook — trims noisy command output before it reaches the model.
#
# Claude Code passes the tool call as JSON on stdin. For Bash tool calls running
# navigation/inspection commands, this hook rewrites the command to a leaner
# equivalent (or caps output) so thousand-line dumps don't eat the context window.
#
# DESIGN (conservative): only rewrites navigation/inspection commands that are
# almost never needed in full. It NEVER touches content-reading commands (cat,
# head, tail, curl, wget, less) — those return what was deliberately requested.
# Every rule either caps output (| head) or switches to a summary variant.
#
# Install: see references/hook-installation.md. Registered as a PreToolUse hook
# matching the Bash tool in .claude/settings.json.
#
# Contract (Claude Code hooks):
# - stdin: JSON { "tool_name": "...", "tool_input": { "command": "..." } }
# - To rewrite: exit 0 with JSON on stdout containing
#   {"hookSpecificOutput":{"hookEventName":"PreToolUse","updatedInput":{...}}}
# - To allow unchanged: exit 0 with no stdout.
# - This hook only REWRITES to leaner equivalents; it never blocks a command.

set -euo pipefail

INPUT=$(cat)

# jq required; if absent, pass through untouched (never break the user's tools)
if ! command -v jq >/dev/null 2>&1; then
  exit 0
fi

TOOL=$(printf '%s' "$INPUT" | jq -r '.tool_name // empty')
[ "$TOOL" = "Bash" ] || exit 0

CMD=$(printf '%s' "$INPUT" | jq -r '.tool_input.command // empty')
[ -n "$CMD" ] || exit 0

# Only rewrite simple single commands; skip anything with pipes/redirects/chains/subshells.
# If the user already piped/redirected, we don't touch it.
if printf '%s' "$CMD" | grep -qE '[|&;><`]|\$\('; then
  exit 0
fi

NEW="$CMD"
CAP=200  # default line cap for commands that can dump a lot

case "$CMD" in
  # ---------- git ----------
  "git log")
    NEW="git log --oneline -20" ;;
  "git log "*)
    printf '%s' "$CMD" | grep -qE '(--oneline|-n |-[0-9]|--stat|--pretty|--graph)' || NEW="$CMD --oneline -20" ;;
  "git status")
    NEW="git status -s" ;;
  "git diff")
    NEW="git diff --stat" ;;
  "git show")
    NEW="git show --stat" ;;
  "git branch"|"git branch -a"|"git branch --all")
    NEW="$CMD | head -50" ;;

  # ---------- filesystem navigation ----------
  # Recursive listings can dump whole trees → cap output. Single-dir listings
  # (ls -la / ls -al) are small and their flags are meaningful, so leave them.
  "ls -laR"|"ls -Rla"|"ls -R"|"ls -lR"|"ls -alR")
    NEW="$CMD | head -$CAP" ;;
  "find "*)
    printf '%s' "$CMD" | grep -qE '(head|tail|-maxdepth|wc|-printf|-delete|-exec)' || NEW="$CMD | head -$CAP" ;;
  "tree"|"tree "*)
    printf '%s' "$CMD" | grep -qE '(-L |head|-P )' || NEW="$CMD -L 2 | head -$CAP" ;;
  "du"|"du "*)
    printf '%s' "$CMD" | grep -qE '(head|-d |--max-depth|-s)' || NEW="$CMD | head -50" ;;
  "df")
    NEW="df -h" ;;

  # ---------- search (recursive, high-volume) ----------
  "grep -r "*|"grep -R "*|"grep -rn "*|"grep -rni "*|"grep -rin "*)
    printf '%s' "$CMD" | grep -qE '( -c\b| -l\b|head|tail|wc)' || NEW="$CMD | head -$CAP" ;;
  "rg "*)
    printf '%s' "$CMD" | grep -qE '( -c\b| --count\b| -l\b| --files-with-matches\b| -m\b| --max-count\b|head|tail)' || NEW="$CMD | head -$CAP" ;;

  # ---------- package managers (huge trees / lists) ----------
  "npm ls"|"npm ls "*|"npm list"|"npm list "*)
    printf '%s' "$CMD" | grep -qE '(--depth|head)' || NEW="$CMD --depth=0" ;;
  "pnpm ls"|"pnpm list"|"yarn list")
    NEW="$CMD --depth=0" ;;
  "pip list"|"pip3 list"|"pip freeze"|"pip3 freeze")
    NEW="$CMD | head -$CAP" ;;

  # ---------- processes / environment ----------
  "ps aux"|"ps -ef"|"ps -aux")
    NEW="$CMD | head -50" ;;
  "env"|"printenv")
    NEW="$CMD | head -50" ;;

  # ---------- containers / logs (very verbose) ----------
  "docker ps"|"docker ps -a"|"docker ps --all")
    NEW="$CMD | head -50" ;;
  "docker images")
    NEW="$CMD | head -50" ;;
  "docker logs "*)
    printf '%s' "$CMD" | grep -qE '(--tail|-n |head|-f)' || NEW="$CMD --tail 100" ;;
  "kubectl get "*)
    printf '%s' "$CMD" | grep -qE '(head|-o |--output)' || NEW="$CMD | head -$CAP" ;;
  "kubectl logs "*)
    printf '%s' "$CMD" | grep -qE '(--tail|head|-f)' || NEW="$CMD --tail=100" ;;
  "journalctl"|"journalctl "*)
    printf '%s' "$CMD" | grep -qE '(-n |--lines|head|-f|--tail)' || NEW="$CMD -n 100" ;;
  "dmesg")
    NEW="dmesg | tail -100" ;;
esac

if [ "$NEW" != "$CMD" ]; then
  jq -n --arg c "$NEW" '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      updatedInput: { command: $c }
    }
  }'
fi

exit 0