# ADR 0001 — Layout del plugin: `plugins/workia/` vs alternativas

- **Status:** Accepted
- **Date:** 2026-07-20

## Context

El marketplace `north` necesita alojar el plugin `workia`. Hay tres layouts
candidatos para colocar el plugin dentro del repo:

- **A:** `plugins/workia/` — subcarpeta bajo `plugins/`.
- **B:** `workia/` — en la raíz del repo, junto a `README.md`.
- **C:** `north-workia/` — un solo directorio nombrado por el par
  marketplace-plugin.

Las fuerzas en juego:

1. **Multi-plugin futuro:** el marketplace puede crecer a varios plugins
   (`north` puede alojar `workia`, otros). El layout debe escalonar sin
   renombrados.
2. **Claridad del path:** la ruta debe ser trivialmente mapeable al comando
   de instalación `claude plugin install workia@north`.
3. **Convención de Claude Code:** el formato `plugins/<plugin>/` es el
   estándar implícito en los manifests.

## Decision

Adoptar **layout A**: `plugins/workia/`.

```
.
├── .claude-plugin/marketplace.json      # declara "plugins": [{ "source": "./plugins/workia" }]
├── .agents/plugins/marketplace.json     # espejo para Codex/agents
└── plugins/
    └── workia/                          # ← este ADR
        ├── .claude-plugin/plugin.json
        ├── .codex-plugin/plugin.json
        └── skills/
            └── north/
                └── SKILL.md
```

## Consequences

**Positivas:**

- Trivial de mapear a `claude plugin install workia@north`.
- Escala a N plugins sin renombrar nada: añadir `plugins/<otro>/`.
- El campo `source` del manifest es siempre `./plugins/<plugin>` — un solo
  patrón.
- Compatible con la convención implícita de los manifests de marketplace
  (el campo `source` espera una ruta).

**Negativas:**

- Dos niveles de anidamiento para llegar al contenido del skill
  (`plugins/workia/skills/north/`). Aceptable porque cada nivel tiene
  propósito claro.
- Si el marketplace crece a plugins de tamaño significativo, el árbol se
  vuelve ancho — pero eso es **deseable** (cada plugin aislado).

**Neutras:**

- El repo tiene un directorio `plugins/` en plural, no `plugin/` en
  singular. Consistente con el hecho de que el marketplace puede contener
  varios.

## Alternatives considered

### B: `workia/` en la raíz

```
.
├── README.md
├── CHANGELOG.md
└── workia/
    └── skills/north/
```

**Rechazado** porque:

- No escala: un segundo plugin necesitaría renombrar o crear un patrón
  inconsistente (`workia/` vs `other/` vs `third/`).
- El path raíz se llena de directorios top-level no-obvios.
- El campo `source` del manifest tendría que ser `./workia`, rompiendo el
  patrón cuando se añada un segundo plugin.

### C: `north-workia/`

**Rechazado** porque:

- Acopla el nombre del directorio al nombre del marketplace, pero el
  marketplace puede cambiar de nombre sin que el plugin cambie.
- Si el marketplace `north` empieza a alojar un plugin llamado `foo`, ¿el
  directorio se llama `north-foo`? Esa pregunta no tiene buena respuesta.

## References

- [`folder-structure.md`](../reference/folder-structure.md) — vista completa del árbol.
- [`plugins/workia/`](../../plugins/workia/) — la decisión hecha código.
- [`LICENSE.md`](../../LICENSE.md) — licencia CC BY 4.0 que cubre toda la obra.