# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [4.0.0] - 2026-07-20

### Added
- Marketplace `north` (`raxos18/north`) con manifests para Claude Code (`.claude-plugin/marketplace.json`) y Codex/agents (`.agents/plugins/marketplace.json`).
- Plugin `workia@north` con manifests en `plugins/workia/.claude-plugin/plugin.json` y `plugins/workia/.codex-plugin/plugin.json`.
- Skill **NORTH** (v4.0) en `plugins/workia/skills/north/`:
  - `SKILL.md` — router de comportamiento (consultative, token-aware, working-style, security, principles).
  - `references/` — 18 archivos de detalle: `behavior-{status,next,bootstrap,task-close,compact,viability,heal,resume}.md`, `consultative-mode.md`, `question-library.md`, `working-style.md`, `token-economy.md`, `claude-rules.md`, `commit-convention.md`, `progressive-levels.md`, `onboarding.md`, `hook-installation.md`, `adr-format.md`.
  - `templates/` — `CLAUDE.md`, `CONTEXT.md`, `DECISIONS.md`, `DECISIONS-archive.md`, `BACKLOG.md`, `SPEC.md`, `VIABILITY.md`.
  - `assets/hooks/pretooluse-trim.sh` — hook PreToolUse que recorta salida ruidosa (`git log`, `rg`, `npm ls`, `docker logs`).
  - `assets/git-hooks/pre-push` — hook git que recuerda correr `/north` antes de pushear.
- Comando universal `/north` con sub-comandos: `status`, `next`, `sync`, `heal`, `resume`, `compact`, `init`.
- Niveles progresivos (1 Basics → 5 Specs) con `north_level: N` en `CLAUDE.md`.
- Disciplina de contexto: carga selectiva por archivo, regla de 400 líneas, compactación priorizada.

### Changed
- `README.md` reescrito como portada del marketplace (instalación, estructura, puntero al skill).

[4.0.0]: https://github.com/raxos18/north/releases/tag/v4.0.0