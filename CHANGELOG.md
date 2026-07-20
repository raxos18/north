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

## [4.1.0] - 2026-07-20

### Added
- Documentación técnica Diátaxis al nivel N3 en `docs/`:
  - `docs/README.md` — índice navegable por cuadrante.
  - `reference/tech-stack.md` — stack del repo (paquete de contenido, sin runtime).
  - `reference/folder-structure.md` — árbol completo y convenciones de nombrado.
  - `reference/observability.md` — qué se puede observar del uso del plugin.
  - `reference/testing.md` — validaciones manuales pre-PR (JSON, versiones, hooks, links).
  - `reference/architecture/sequence/install-flow.md` — diagrama Mermaid del flujo de instalación end-to-end.
  - `explanation/how-it-was-built.md` — decisiones de diseño (modelo marketplace/plugin/skill, Markdown vs JSON, CC BY vs MIT).
  - `decisions/README.md` — índice canónico de ADRs.
  - `decisions/0001-plugin-layout.md` — ADR: por qué `plugins/workia/` y no alternativas.
- `CONTRIBUTING.md` — cómo contribuir (commits, versionado, estructura, pruebas).
- `SECURITY.md` — política de seguridad y vectores específicos de NORTH (inyección vía prompts, hooks, manifests).
- `CODEOWNERS` — quién revisa qué paths (manifests, plugin, skill, hooks).
- `LICENSE.md` — licencia CC BY 4.0 con texto de atribución recomendado.

### Changed
- `README.md` (raíz) y `plugins/workia/skills/north/README.md` separados por responsabilidad: el primero es del marketplace/proyecto, el segundo es del skill/plugin. Menciones de la licencia añadidas en ambos, en `docs/README.md`, en `docs/reference/tech-stack.md`, en `docs/explanation/how-it-was-built.md` y en `docs/decisions/0001-plugin-layout.md`.

## [4.1.1] - 2026-07-20

### Changed
- `README.md` (raíz): sección **Instalación** dividida en dos subsecciones — *Claude Code* (los tres comandos existentes: `marketplace add`, `update`, `install`) y *Codex* (dos comandos nuevos: `codex plugin marketplace add git@github.com:raxos18/north.git` y `codex plugin add workia@north`).

[4.1.1]: https://github.com/raxos18/north/releases/tag/v4.1.1
[4.1.0]: https://github.com/raxos18/north/releases/tag/v4.1.0
[4.0.0]: https://github.com/raxos18/north/releases/tag/v4.0.0