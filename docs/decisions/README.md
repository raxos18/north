# Decisions

Índice canónico de Architecture Decision Records (ADRs) de este repositorio.

## Formato

Cada ADR sigue la plantilla de Michael Nygard:

- **Status:** Proposed / Accepted / Superseded / Deprecated
- **Context:** el problema y las fuerzas en juego
- **Decision:** la elección tomada
- **Consequences:** los trade-offs resultantes (positivos, negativos, neutros)

## Índice

| Nº | Título | Status | Fecha |
|---|---|---|---|
| [0001](0001-plugin-layout.md) | Layout del plugin: `plugins/workia/` vs alternativas | Accepted | 2026-07-20 |

## Cómo añadir un ADR

```
/docti adr "Título de la decisión"
```

El skill `docti` calcula el siguiente número, crea el archivo desde la
plantilla, y actualiza este índice.

## Política de archivo

- Los ADRs Accepted **nunca se eliminan**. Si una decisión cambia, se crea
  un ADR nuevo que la **supersede** y se enlaza desde el ADR viejo.
- Los ADRs Superseded se quedan en este índice para mantener el rastro
  histórico.

---

*Volver al [índice de documentación](../README.md).*