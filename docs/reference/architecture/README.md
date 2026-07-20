# Architecture — índice de diagramas

Diagramas técnicos que describen cómo está estructurado y cómo fluye la
información en este repositorio.

## Diagramas disponibles

| Tipo | Archivo | Qué muestra |
|---|---|---|
| Secuencia | [`sequence/install-flow.md`](sequence/install-flow.md) | Flujo end-to-end desde `marketplace add` hasta la primera activación de `/north` en el proyecto del usuario |

## Por qué solo sequence

Este repositorio es un **paquete de contenido** (manifests + skill + assets),
no un sistema con runtime. La estructura es trivialmente legible desde
[`folder-structure.md`](../../reference/folder-structure.md) — un diagrama C4
no aporta más que el árbol de carpetas.

Cuando aparezca un sistema con partes no triviales (e.g. un servicio de hosting
del marketplace, un mecanismo de versionado distribuido, una API), este índice
crecerá con `c4/`, `state/`, `flow/`, etc. Por ahora, **una secuencia basta**.

## Convenciones

- **Mermaid embebido** en bloques ` ```mermaid `. GitHub renderiza nativamente;
  los PR diffs muestran el cambio visual.
- **Sin diagramas ornamentales.** Cada diagrama responde a "¿cómo fluye X?" o
  "¿cuál es el ciclo de vida de Y?". Si no responde, no se crea.
- **Un diagrama por archivo.** Diff limpio, ownership claro.

---

*Volver al [índice de documentación](../../README.md).*