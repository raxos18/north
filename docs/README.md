# Documentación técnica — NORTH

Documentación técnica del marketplace/plugin `raxos18/north`, organizada siguiendo
[Diátaxis](https://diataxis.fr/): cada documento responde a **una** pregunta del
lector.

## Mapa de documentos

```
docs/
├── reference/                ← Información consultable
│   ├── tech-stack.md         Qué tecnologías usa este repo
│   ├── folder-structure.md   Forma del árbol de carpetas
│   ├── observability.md      Cómo se observa el comportamiento del plugin
│   ├── testing.md            Cómo se valida
│   └── architecture/         Diagramas técnicos del sistema
│       ├── README.md         Índice de diagramas
│       └── sequence/
│           └── install-flow.md     Flujo de instalación end-to-end
├── explanation/              ← Por qué es así
│   └── how-it-was-built.md   Decisiones de diseño del marketplace/plugin
└── decisions/                ← ADRs (Architecture Decision Records)
    ├── README.md             Índice canónico de decisiones
    └── 0001-plugin-layout.md Por qué `plugins/workia/` y no otra estructura
```

## Cuadrantes Diátaxis

| Cuadrante | Carpeta | Pregunta que responde |
|---|---|---|
| **Tutorial** | — | "Llévame de la mano paso a paso" |
| **How-to** | — | "Quiero resolver X, ¿cómo?" |
| **Reference** | `reference/` | "¿Qué hace Y exactamente?" |
| **Explanation** | `explanation/` | "¿Por qué es así?" |

**Nota sobre los cuadrantes vacíos:**

- **Tutorial** y **how-to** no existen como carpetas en este repo. La guía de
  usuario vive en `plugins/workia/skills/north/README.md` (es del plugin, no del
  repo). Si añades tutoriales o guías operativas del repo en el futuro, nacerán
  las carpetas correspondientes.

## Nivel de madurez

Este repositorio está documentado al **nivel N3 (Arquitectónico)**:

| Nivel | Cumplido | Notas |
|---|---|---|
| N1 · Onboarding | ✅ | README, CONTRIBUTING, CHANGELOG, SECURITY, CODEOWNERS, docs/README |
| N2 · Operable | ✅ | tech-stack, folder-structure, observability, testing |
| N3 · Architecture | ✅ | reference/architecture/sequence/install-flow.md |

Próximos niveles (N4 · Decisiones, N5 · Validación) se desbloquean según necesidad.

## Mantenimiento

Esta documentación se regenera/audita con el skill `rau-self:docti`:

```
/docti audit
/docti sync
```

## Licencia

NORTH está licenciado bajo [CC BY 4.0](../LICENSE.md).

---

*NORTH · marketplace + skill para ejecutar proyectos con Claude Code.*