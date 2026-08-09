# LibroRustAprender

Repositorio de aprendizaje de **[The Rust Programming Language](https://doc.rust-lang.org/book/)** (el libro oficial de Rust), trabajado capítulo a capítulo junto a Claude como tutor senior de Rust, arquitecto de software y revisor de código.

Desde el **9 de agosto de 2026** se estudia además con una **segunda fuente**: **[Comprehensive Rust](https://google.github.io/comprehensive-rust/)**, el curso de Rust del equipo de Android de Google. El libro sigue fijando el temario, la numeración y los ejercicios; el curso entra a explicar el *porqué* donde el libro solo enuncia el *qué*. Cuál manda cuando discrepan está escrito como regla en [`CLAUDE.md`](./CLAUDE.md), sección "Las dos fuentes", y el mapa capítulo a capítulo entre ambas está publicado en el sitio: [Comprehensive Rust (Google)](https://pablohurtadogonzalo86.github.io/LibroRustAprender/comprehensive-rust/).

Cada capítulo se documenta y se resuelve siguiendo el mismo estándar que se pediría en una empresa de desarrollo de primer nivel: sin `.unwrap()` injustificados, con manejo de errores correcto, `clippy` y `rustfmt` limpios, y una tubería de integración continua que no permite fallos ni warnings en `main`.

## Metodología

Este repositorio (y el trabajo dentro de él) sigue estas reglas, capítulo a capítulo:

1. **Explicación teórica** — resumen claro y técnicamente preciso de los conceptos del capítulo (ownership, borrowing, lifetimes, seguridad de memoria, abstracciones de coste cero...), explicando el *porqué* de las reglas de Rust, no solo el *qué*. Vive en el sitio de documentación [`docs-site/`](./docs-site) (publicado en <https://pablohurtadogonzalo86.github.io/LibroRustAprender/>).
2. **Ejercicio(s) práctico(s)** — uno o varios proyectos/ejercicios proporcionales al nivel del capítulo, que resuelven un problema real o simulan un caso de uso técnico, no ejercicios de juguete. Viven en [`chapters/`](./chapters), como *crates* independientes dentro de un Cargo workspace, con su especificación de aceptación en Gherkin.
3. **Code review estricto** — cada ejercicio se revisa con el estándar de una empresa de primer nivel: manejo de errores, eficiencia de memoria, diseño de API, paso por referencia vs. propiedad, y limpieza de `clippy`/`rustfmt`.
4. **Cero fallos, cero errores, cero warnings** — antes de que nada llegue a `main`, el workspace completo debe compilar, pasar sus tests y pasar `clippy`/`rustfmt` sin advertencias. La CI de GitHub Actions ([`.github/workflows/ci.yml`](./.github/workflows/ci.yml)) lo aplica automáticamente, y desde el 2026-08-07 sus cuatro jobs son **checks obligatorios** de la protección de rama: un pull request con la CI en rojo ya no se puede fusionar.

   Esa regla es sobre **`main`**, no sobre el trabajo en curso. El ejercicio de cada capítulo se implementa en una **rama `capitulo-N`**, y esa rama —o su pull request— **puede estar en rojo mientras se trabaja**: significa "el checkpoint C4 todavía no está cumplido", que es información correcta y no una avería. El porqué (el crate tiene que existir para poder implementar, y en cuanto existe la guarda C4 exige unos tests que aún no puede haber) está explicado en [`CLAUDE.md`](./CLAUDE.md). Lo que no puede ocurrir es que ese rojo llegue a `main`.

El criterio objetivo y verificable de cada uno de estos cuatro pasos —qué tiene que ser cierto para dar un capítulo por cerrado— vive en [`CHECKPOINTS.md`](./CHECKPOINTS.md). La regla más importante de todas, que Pablo es siempre quien escribe el código de los ejercicios y Claude nunca lo hace por él, está detallada en [`CLAUDE.md`](./CLAUDE.md) y en la página [Los límites de Claude](https://pablohurtadogonzalo86.github.io/LibroRustAprender/metodo/limites/) del sitio.

Las explicaciones y la documentación de este repositorio están en **español**. El código, los comentarios dentro del código y la documentación interna (doc comments) están en **inglés**, como estándar de la industria.

## Estructura del repositorio

```
LibroRustAprender/
├── .github/
│   ├── workflows/        # CI, despliegue del sitio, el bot @claude, y el ciclo de auto-mejora diario
│   └── CODEOWNERS        # Exige revisión de Pablo en cada PR — respaldado por la protección de rama en GitHub (activa)
├── docs-site/            # Sitio Astro + Starlight: teoría de cada capítulo, método y referencia
│   └── src/content/docs/
│       ├── capitulos/    # Teoría de cada capítulo, en español (ch00-introduccion.md, ch01-..., ...)
│       ├── comprehensive-rust/  # La segunda fuente: el curso de Google, sus licencias, el mapa
│       │                        # capítulo↔segmento, los 4 días, las profundizaciones y los huecos del libro
│       ├── metodo/       # Qué es este método, checkpoints, y los límites de Claude
│       ├── memoria/      # Presentación del sistema de memoria de patrones
│       └── referencia/   # Glosario y enlaces oficiales
├── chapters/             # Un crate de Cargo por capítulo con ejercicios de código (workspace).
│                         # ch01-getting-started/ — cerrado, con su Cargo.toml, src/ y features/.
│                         # ch02-guessing-game/   — en curso: en `main` solo existe su features/;
│                         #                         el crate vive en la rama `capitulo-2` (ver CLAUDE.md).
├── memoria/              # Memoria local de patrones de Rust reutilizables (fuente canónica)
├── progress/             # current.md (capítulo en curso), history.md (bitácora) y evolucion.md (registro de método/proceso)
├── CHECKPOINTS.md        # Checklist canónica de cierre de capítulo (C1–C7)
├── CLAUDE.md             # Instrucciones de proyecto que Claude Code carga automáticamente
├── LICENSE-MIT
├── LICENSE-APACHE
└── README.md
```

El workspace nació con el Capítulo 1 (*Getting Started*): el `Cargo.toml` raíz y el crate `chapters/ch01-getting-started/` se comitearon el 2026-08-07. La regla que lo hizo posible sigue vigente para cada capítulo nuevo que se añada a `members`: **el `Cargo.toml` raíz y el `src/main.rs` del capítulo tienen que entrar en el mismo commit**. Se comprobó ejecutándolo con `cargo 1.94.1` — un `Cargo.toml` raíz sin miembros, con un miembro inexistente, o con un miembro que todavía no tiene `src/main.rs`, hace que `cargo build`/`test`/`check` salga con **exit 101** y deja la CI en rojo. El detalle está en la [nota del Capítulo 1](https://pablohurtadogonzalo86.github.io/LibroRustAprender/capitulos/ch01-getting-started/).

**Y ese commit va en una rama `capitulo-N`, nunca directo a `main`.** La regla de arriba, tal cual, estaba incompleta: activar un capítulo nuevo hace aparecer su `Cargo.toml`, y en ese preciso instante la guarda de cobertura C4 deja de avisar y pasa a exigir un test por cada escenario `@sN` del contrato ya aprobado — tests que no pueden existir todavía, porque la implementación acaba de empezar. Seguir la regla literalmente sobre `main` dejó la CI en rojo de verdad el 2026-08-07. La guarda es correcta; lo que estaba mal era dónde vivía el trabajo en curso. Un push a una rama de capítulo no dispara ningún workflow, y la batería completa vuelve a correr al abrir el pull request de cierre. El razonamiento entero está en [`CLAUDE.md`](./CLAUDE.md) y el registro del cambio en [`progress/evolucion.md`](./progress/evolucion.md).

## Progreso

Hay dos pistas. La primera es la que manda: marca el avance real del repositorio, capítulo a capítulo, con sus checkpoints. La segunda es lectura complementaria y **no cierra ningún checkpoint por sí sola** — se lleva aquí para saber qué se ha aprovechado ya del curso de Google y qué no.

### Pista principal — el libro oficial

Basado en la tabla de contenidos oficial del libro ([`SUMMARY.md`](https://github.com/rust-lang/book/blob/main/src/SUMMARY.md)):

- [x] Introduction
- [x] Ch 1. Getting Started
- [ ] Ch 2. Programming a Guessing Game
- [ ] Ch 3. Common Programming Concepts
- [ ] Ch 4. Understanding Ownership
- [ ] Ch 5. Using Structs to Structure Related Data
- [ ] Ch 6. Enums and Pattern Matching
- [ ] Ch 7. Packages, Crates, and Modules
- [ ] Ch 8. Common Collections
- [ ] Ch 9. Error Handling
- [ ] Ch 10. Generic Types, Traits, and Lifetimes
- [ ] Ch 11. Writing Automated Tests
- [ ] Ch 12. An I/O Project: Building a Command Line Program
- [ ] Ch 13. Functional Language Features: Iterators and Closures
- [ ] Ch 14. More about Cargo and Crates.io
- [ ] Ch 15. Smart Pointers
- [ ] Ch 16. Fearless Concurrency
- [ ] Ch 17. Fundamentals of Asynchronous Programming: Async, Await, Futures, and Streams
- [ ] Ch 18. Object Oriented Programming Features
- [ ] Ch 19. Patterns and Matching
- [ ] Ch 20. Advanced Features
- [ ] Ch 21. Final Project: Building a Multithreaded Web Server
- [ ] Apéndices (A–G)

### Pista complementaria — Comprehensive Rust (Google)

Estructura real del curso, tomada de su [`SUMMARY.md`](https://raw.githubusercontent.com/google/comprehensive-rust/main/src/SUMMARY.md) el 9 de agosto de 2026 (579 entradas). La columna de prioridad está razonada, uno por uno, en [Lo que el libro no da](https://pablohurtadogonzalo86.github.io/LibroRustAprender/comprehensive-rust/lo-que-el-libro-no-da/):

| | Bloque del curso | Refuerza estos capítulos del libro | Prioridad |
| --- | --- | --- | --- |
| [ ] | Día 1 — Tipos, valores y control de flujo | 3, 4, 5 | Alta |
| [ ] | Día 2 — Patrones, traits, genéricos y `std` | 6, 8, 10, 13 | Alta |
| [ ] | Día 3 — Ownership, punteros inteligentes, borrowing, lifetimes | 4, 10, 15 | **Máxima** |
| [ ] | Día 4 — Iteradores, módulos, tests, errores, `unsafe` | 7, 9, 11, 13, 20 | **Máxima** |
| [ ] | Concurrency — hilos y canales, y `async` por la tarde | 16, 17 | **Máxima** |
| [ ] | Idiomatic Rust — diseño de API, sistema de tipos, polimorfismo | 5, 10, 14, 18, 20 | **Máxima** |
| [ ] | Unsafe — precondiciones, *soundness*, `MaybeUninit`, `Pin`, FFI | 20 | Media |
| [ ] | Chromium — Rust en un monorepo C++, auditoría de dependencias | 14 | Baja (salvo nicho) |
| [ ] | Android — AOSP, AIDL, interoperabilidad con C, C++ y Java | 20 | Baja (salvo nicho) |
| [ ] | Bare-metal — `no_std`, microcontroladores, procesadores de aplicación | — | Baja (salvo embebido) |

Dos avisos que evitan perder el tiempo:

- **Los ejercicios del curso publican su solución a un clic**, así que aquí se leen como *qué tipo de problema plantea cada tema*, nunca como el ejercicio del capítulo. El ejercicio del capítulo lo sigue definiendo un contrato Gherkin aprobado por Pablo, y lo sigue implementando él. La regla completa está en [`CLAUDE.md`](./CLAUDE.md).
- **Para el Capítulo 2 el curso no aporta nada**, y conviene decirlo en vez de forzar la simetría: no tiene ningún tutorial guiado equivalente, y el libro explica mejor `Cargo.lock`, el requisito *caret* de versiones y el *shadowing*.

## Cómo compilar y verificar

Una vez exista el workspace (a partir del Capítulo 1):

```bash
cargo build --workspace --all-targets      # compilar todo
cargo test --workspace --all-targets       # tests: cubre los benches, pero NO los doc-tests
cargo test --workspace                     # tests: cubre los doc-tests, pero NO los benches
cargo clippy --workspace --all-targets --all-features -- -D warnings   # lint estricto
cargo fmt --all -- --check                 # formato
bash .github/scripts/verificar-cobertura-c4.sh   # guarda C4: cada @sN tiene su test
```

Son **seis** comandos, y el sexto es el que más veces va a fallar. La guarda de cobertura C4 comprueba lo que exige el checkpoint C4 de [`CHECKPOINTS.md`](./CHECKPOINTS.md): que cada escenario `@sN` de un `.feature` **aprobado** tenga al menos un test de Rust cuyo nombre lo mencione. Existe porque los cinco comandos de cargo pueden pasar en verde **sin haber comprobado nada** — `cargo test` con cero tests imprime `running 0 tests` y sale con `0`.

No es una hipótesis: el 2026-08-07, el commit que abría el Capítulo 2 pasó los cinco comandos de cargo y aun así dejó la CI en rojo por el sexto ([run 31204710953](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/actions/runs/31204710953)). Quien ejecute solo los cinco primeros verá todo en verde mientras la CI está fallando. Ejecuta los seis.

El workflow se dispara en cada **push a `main`** que toque `**/*.rs`, `**/Cargo.toml`, `**/Cargo.lock`, `**/*.feature`, el propio `ci.yml` o el script de la guarda; y en **cualquier pull request** contra `main`, sin filtro de rutas (hace falta que sea así para que los checks obligatorios de la protección de rama no se queden pendientes para siempre — el motivo completo está comentado en `ci.yml`). Un job previo, `detect-workspace`, omite los tres jobs de Rust mientras no exista el `Cargo.toml` raíz.

Los dos comandos de test **no son redundantes**: `--all-targets` hace falta solo por los *benches*, y el conjunto por defecto solo por los doc-tests (los *examples* los cubren los dos). La matriz completa, verificada en local rompiendo a propósito un target de cada tipo, está comentada en [`ci.yml`](./.github/workflows/ci.yml) y explicada en la [nota del Capítulo 1](https://pablohurtadogonzalo86.github.io/LibroRustAprender/capitulos/ch01-getting-started/).

## Integración con Claude

- **CI** ([`ci.yml`](./.github/workflows/ci.yml)): valida formato, lint y tests en cada cambio de código. Un job previo, `detect-workspace`, comprueba el estado del workspace: si no hay ningún `Cargo.toml`, **omite** los tres jobs de Rust en vez de fallar; si el `Cargo.toml` raíz existe, los ejecuta todos; y si aparece un `Cargo.toml` de miembro **sin** el de la raíz, **falla a propósito**, porque ese estado no compila y omitirlo sería un verde que no ha verificado nada. Sin esa guarda los jobs fallaban con `could not find Cargo.toml`, que es exactamente lo que dejó la CI en rojo desde el commit inicial hasta el Capítulo 1.
- **Despliegue del sitio** ([`docs-deploy.yml`](./.github/workflows/docs-deploy.yml)): construye y publica `docs-site/` en GitHub Pages en cada cambio dentro de esa carpeta.
- **Claude Code Action** ([`claude.yml`](./.github/workflows/claude.yml)): mencionando `@claude` en un *issue* o comentario de *pull request* de este repositorio, Claude puede analizar el código, explicar conceptos o revisar una PR, autenticándose con el secret `CLAUDE_CODE_OAUTH_TOKEN` ya configurado en este repositorio (Settings → Secrets and variables → Actions). Requiere tener [la app de GitHub de Claude](https://github.com/apps/claude) instalada sobre este repositorio.
- **Ciclo de auto-mejora** ([`auto-mejora.yml`](./.github/workflows/auto-mejora.yml)): workflow programado (`cron` diario + disparo manual) adaptado del "bot de auto-mejora" de [TemplateSSDUncleBob](https://cenit-digital.github.io/DocsTemplateSSDUncleBob/evolucion/ciclo-virtuoso/), acotado deliberadamente a documentación y metodología — nunca a código de solución. Prepara la teoría y la spec Gherkin (propuesta, no aprobada) del siguiente capítulo cuando no hay ninguno en curso, y hace mantenimiento periódico de la documentación ya publicada, siempre vía Pull Request normal (nunca borrador, nunca precedido de un Issue, nunca auto-merge). Detalle completo en `CLAUDE.md`, sección "Ciclo de auto-mejora"; sus cambios quedan registrados en [`progress/evolucion.md`](./progress/evolucion.md).
- **[`CLAUDE.md`](./CLAUDE.md)**: Claude Code lo carga automáticamente al empezar a trabajar en este repositorio, tanto en sesión interactiva como a través de `@claude` o del ciclo de auto-mejora. Ahí vive la regla no negociable de que el código de los ejercicios lo escribe siempre Pablo, nunca Claude — con [`.github/CODEOWNERS`](./.github/CODEOWNERS) exigiendo la revisión de Pablo en cualquier PR, incluidas las que abra cualquiera de los dos bots. Ese respaldo ya está activo técnicamente: desde el 2026-08-06 hay una protección de rama en `main` (`Settings → Branches`) que exige *pull request* + revisión de CODEOWNERS antes de fusionar, sin bloquear los commits directos de Pablo (ver el detalle en `CLAUDE.md`, sección "Defensa en profundidad").

## Herramientas y ecosistema

A medida que el temario lo requiera, se incorporan herramientas estándar del ecosistema profesional de Rust: `cargo`, `clippy`, `rustfmt`, `cargo-audit`, `cargo-bench`, `thiserror`/`anyhow` para errores, `tokio`/`async`-`await` para concurrencia, `axum`/`actix-web` + `serde` para APIs web, `sqlx`/`diesel` para bases de datos, y `criterion` para benchmarks.

## Licencia

Este proyecto sigue la convención estándar del ecosistema Rust: doble licencia bajo [MIT](./LICENSE-MIT) o [Apache License, Version 2.0](./LICENSE-APACHE), a elección de quien lo use.

Parte del material de metodología —los subagentes de `.claude/`, el guardián de rutas sensibles, y la configuración de `.editorconfig` y `.gitattributes`— deriva de [`TemplateSSDUncleBob`](https://github.com/Cenit-Digital/TemplateSSDUncleBob) de Cenit Digital, publicada bajo licencia MIT. Esa atribución, con el detalle de qué deriva de qué y el texto íntegro de su licencia, está en [`LICENSE-THIRD-PARTY`](./LICENSE-THIRD-PARTY).

Ese mismo archivo atribuye también **[Comprehensive Rust](https://github.com/google/comprehensive-rust)** (Google LLC), la segunda fuente de teoría de este repositorio. Ahí no hay material copiado: la sección del sitio lo enlaza y lo explica con redacción propia, con citas literales cortas en su inglés original. La atribución se hace igualmente, y separa las cuatro licencias que hay en juego — Apache-2.0 para su código, CC BY 4.0 para su contenido, y MIT/Apache-2.0 y MPL-2.0 para el material de terceros que ese curso vendoriza en su propio `third_party/`.

## Autor

**Pablo Hurtado Gonzalo** — aprendiendo Rust con el objetivo de trabajar profesionalmente como Rust Engineer.
