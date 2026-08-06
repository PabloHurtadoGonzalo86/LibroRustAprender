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

- **2026-08-06** — Probado en vivo `auto-mejora.yml` (run `31105761148`,
  disparado a mano con `workflow_dispatch`): terminó en éxito, sin tocar el
  repositorio (correcto, con el Capítulo 1 en curso), pero con
  `permission_denials_count: 4` y sin comportamiento de apertura de PR
  verificable. Investigado contra la documentación oficial de
  `anthropics/claude-code-action`: por defecto la acción **no** abre el
  Pull Request sola (solo comitea a una rama y da un enlace para que un
  humano la cree), lo que no cumplía lo pedido. Corregido: `claude_args`
  ahora fija explícitamente las herramientas permitidas (incluida
  `WebFetch`, necesaria para verificar contra fuentes oficiales), y un
  nuevo paso de workflow abre la PR de forma determinista usando el
  `branch_name` que expone la acción, solo si esa rama tiene cambios
  reales — ya no depende de que el modelo recuerde ejecutar `gh pr
  create`. Commit directo, sin PR.

- **2026-08-06** — Acordado con Pablo un mecanismo de "material de
  referencia después de cerrar": Claude puede escribir una implementación
  alternativa comentada de un capítulo, pero solo si (1) el capítulo ya
  está cerrado del todo (checkpoint C7), (2) Pablo lo pide explícitamente
  para ese capítulo, y (3) vive fuera de `chapters/`, como página de
  `docs-site/` — nunca como crate ni `src/` paralela. No es una excepción a
  la regla de "Pablo implementa, Claude nunca" de `CLAUDE.md`: esa regla no
  se ha tocado. Documentado en `CLAUDE.md` (nueva sección "Material de
  referencia, después de cerrar el capítulo") y en
  `docs-site/.../metodo/limites.md`. Commit directo, sin PR.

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
