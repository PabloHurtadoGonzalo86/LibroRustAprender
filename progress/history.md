# Historial — LibroRustAprender

Bitácora de capítulos cerrados, en orden. Cada entrada resume qué se hizo y
qué la respalda; el día a día del capítulo mientras está en curso vive en
`progress/current.md`, y se traslada aquí solo al cerrarlo (ver
`CHECKPOINTS.md`, checkpoint C7).

- **Capítulo 0 — Introducción** (2026-08-04) — capítulo puramente
  conceptual, sin ejercicio de código: la Introducción del libro no trae
  proyecto (ver la nota en `CHECKPOINTS.md` sobre capítulos sin ejercicio).
  Teoría documentada y verificada contra el texto oficial de `rust-lang/book`
  antes de escribirla; publicada en
  `docs-site/src/content/docs/capitulos/ch00-introduccion.md` (escrita
  originalmente en `notes/ch00-introduction.md`, migrada palabra por palabra
  al incorporar el sitio Starlight — ver la entrada correspondiente más
  abajo). Sin `Cargo.toml` todavía: el primer *crate* del workspace llega
  con el Capítulo 1.

- **Integración del sitio Starlight, harness-lite y memoria local**
  (2026-08-04) — adaptación de la plantilla
  [`TemplateSSDUncleBob`](https://github.com/Cenit-Digital/TemplateSSDUncleBob)
  de Cenit Digital: sitio de documentación en `docs-site/` (Astro +
  Starlight, desplegado en GitHub Pages), checklist de checkpoints en
  `CHECKPOINTS.md`, instrucciones de proyecto en `CLAUDE.md`, y memoria de
  patrones local en `memoria/`. `notes/` queda retirada: `docs-site/` es
  desde ahora el lugar canónico de la teoría de cada capítulo. Ningún
  agente implementó código de ejercicio en este proceso — solo
  documentación, configuración y contenido migrado —, consistente con la
  regla de `CLAUDE.md`.

Cierre del Capítulo 0: repositorio inicial con `README.md`, doble licencia
MIT/Apache-2.0, CI configurada (`fmt` + `clippy -D warnings` + `build` +
`test`, con filtro de rutas para no dispararse hasta que exista código Rust
real) y la integración de Claude Code Action (`@claude`) ya listas. Sin
capítulo en curso — ver `progress/current.md`.
