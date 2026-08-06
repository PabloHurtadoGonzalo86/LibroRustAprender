# Registro de evolución

Bitácora **append-only** de cambios de método y de proceso en este
repositorio — no de capítulos del libro (eso es `progress/history.md`).
Aquí se anotan cosas como: cambios en `CLAUDE.md` o `CHECKPOINTS.md`,
ajustes de la CI o de los workflows de GitHub Actions, o propuestas del
ciclo de auto-mejora (`.github/workflows/auto-mejora.yml`).

Formato de cada entrada: `fecha — resumen del cambio — enlace al PR`. Las
entradas se ordenan de más reciente a más antigua, la más nueva arriba.
Nunca se borran ni se reescriben entradas anteriores; una corrección se
añade como entrada nueva.

## Entradas

- **2026-08-06** — Activada la protección de rama en `main` (require pull
  request + revisión de CODEOWNERS antes de fusionar, sin
  `enforce_admins` para no bloquear los commits directos de Pablo, sin
  force-push ni borrado de rama) — cerraba el hueco de "Defensa en
  profundidad" que `CLAUDE.md` ya señalaba como pendiente. Añadido
  `.github/workflows/auto-mejora.yml`: ciclo de auto-mejora diario
  adaptado del concepto de Cenit Digital
  ([`ciclo-virtuoso`](https://cenit-digital.github.io/DocsTemplateSSDUncleBob/evolucion/ciclo-virtuoso/)),
  deliberadamente sin la pieza de implementación autónoma de código
  (`tdd_craftsman`) que sí tiene la plantilla original — aquí el bot solo
  toca documentación, specs Gherkin en estado propuesto, y este mismo
  registro. Creado este archivo. Commit inicial de este archivo hecho
  directamente por decisión de Pablo, sin PR — no hay enlace de PR para
  esta entrada.
