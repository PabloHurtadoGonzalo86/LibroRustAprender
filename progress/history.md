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
`test`, con filtro de rutas) y la integración de Claude Code Action
(`@claude`) ya listas. Al cerrar el Capítulo 0 no quedaba ningún capítulo en
curso; el estado actual vive siempre en `progress/current.md`.

> **Corrección añadida el 2026-08-05.** En su momento se dio por hecho que el
> filtro de rutas de la CI impedía que el workflow se disparara antes de que
> existiera código Rust. Es falso: el filtro incluye el propio
> `.github/workflows/ci.yml`, así que el workflow se ejecutó en este mismo
> commit inicial y **falló** (run `30892688502`: `error: could not find
> Cargo.toml … or any parent directory`, exit 101). La CI estuvo en rojo
> desde entonces hasta que se añadió el job `detect-workspace` al abrir el
> Capítulo 1.

- **Capítulo 1 — Getting Started** (2026-08-07) — teoría publicada y
  comprobada contra el libro oficial y la documentación de Rust; ejercicio
  `Hello, world!` implementado por Pablo y cubierto por los cuatro escenarios
  aprobados del contrato Gherkin. La revisión C5 se da por cerrada tras la
  confirmación explícita de Pablo de que el ejercicio está terminado; las
  recomendaciones de estilo y asignación quedan como aprendizaje no
  bloqueante para los capítulos siguientes. La batería local pasó sin errores
  ni warnings, y la CI verificó realmente `rustfmt`, `clippy`, build, ambos
  conjuntos de tests y la guarda C4 en el
  [run 31172681643](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/actions/runs/31172681643).
  La documentación se construyó y desplegó correctamente en el
  [run 31173006761](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/actions/runs/31173006761).
