# LibroRustAprender

Repositorio de aprendizaje de **[The Rust Programming Language](https://doc.rust-lang.org/book/)** (el libro oficial de Rust), trabajado capítulo a capítulo junto a Claude como tutor senior de Rust, arquitecto de software y revisor de código.

Cada capítulo se documenta y se resuelve siguiendo el mismo estándar que se pediría en una empresa de desarrollo de primer nivel: sin `.unwrap()` injustificados, con manejo de errores correcto, `clippy` y `rustfmt` limpios, y una tubería de integración continua que no permite fallos ni warnings en `main`.

## Metodología

Este repositorio (y el trabajo dentro de él) sigue estas reglas, capítulo a capítulo:

1. **Explicación teórica** — resumen claro y técnicamente preciso de los conceptos del capítulo (ownership, borrowing, lifetimes, seguridad de memoria, abstracciones de coste cero...), explicando el *porqué* de las reglas de Rust, no solo el *qué*. Vive en el sitio de documentación [`docs-site/`](./docs-site) (publicado en <https://pablohurtadogonzalo86.github.io/LibroRustAprender/>).
2. **Ejercicio(s) práctico(s)** — uno o varios proyectos/ejercicios proporcionales al nivel del capítulo, que resuelven un problema real o simulan un caso de uso técnico, no ejercicios de juguete. Viven en [`chapters/`](./chapters), como *crates* independientes dentro de un Cargo workspace, con su especificación de aceptación en Gherkin.
3. **Code review estricto** — cada ejercicio se revisa con el estándar de una empresa de primer nivel: manejo de errores, eficiencia de memoria, diseño de API, paso por referencia vs. propiedad, y limpieza de `clippy`/`rustfmt`.
4. **Cero fallos, cero errores, cero warnings** — antes de cualquier commit a `main`, el workspace completo debe compilar, pasar sus tests y pasar `clippy`/`rustfmt` sin advertencias. La CI de GitHub Actions ([`.github/workflows/ci.yml`](./.github/workflows/ci.yml)) lo aplica automáticamente en cada push y pull request que toque código Rust.

El criterio objetivo y verificable de cada uno de estos cuatro pasos —qué tiene que ser cierto para dar un capítulo por cerrado— vive en [`CHECKPOINTS.md`](./CHECKPOINTS.md). La regla más importante de todas, que Pablo es siempre quien escribe el código de los ejercicios y Claude nunca lo hace por él, está detallada en [`CLAUDE.md`](./CLAUDE.md) y en la página [Los límites de Claude](https://pablohurtadogonzalo86.github.io/LibroRustAprender/metodo/limites/) del sitio.

Las explicaciones y la documentación de este repositorio están en **español**. El código, los comentarios dentro del código y la documentación interna (doc comments) están en **inglés**, como estándar de la industria.

## Estructura del repositorio

```
LibroRustAprender/
├── .github/
│   ├── workflows/        # CI, despliegue del sitio, y la integración de Claude Code
│   └── CODEOWNERS        # Pensado para exigir revisión de Pablo en cada PR — pendiente de activar la protección de rama en GitHub
├── docs-site/            # Sitio Astro + Starlight: teoría de cada capítulo, método y referencia
│   └── src/content/docs/
│       ├── capitulos/    # Teoría de cada capítulo, en español (ch00-introduccion.md, ch01-..., ...)
│       ├── metodo/       # Qué es este método, checkpoints, y los límites de Claude
│       ├── memoria/      # Presentación del sistema de memoria de patrones
│       └── referencia/   # Glosario y enlaces oficiales
├── chapters/             # Un crate de Cargo por capítulo con ejercicios de código (workspace)
├── memoria/              # Memoria local de patrones de Rust reutilizables (fuente canónica)
├── progress/             # current.md (capítulo en curso) y history.md (bitácora)
├── CHECKPOINTS.md        # Checklist canónica de cierre de capítulo (C1–C7)
├── CLAUDE.md             # Instrucciones de proyecto que Claude Code carga automáticamente
├── LICENSE-MIT
├── LICENSE-APACHE
└── README.md
```

El primer capítulo con código (Capítulo 1 — *Getting Started*) añadirá el `Cargo.toml` raíz del workspace junto con el primer *crate* dentro de `chapters/`; hasta entonces no existe workspace de Cargo porque la Introducción del libro no incluye ejercicios de código.

## Progreso

Basado en la tabla de contenidos oficial del libro ([`SUMMARY.md`](https://github.com/rust-lang/book/blob/main/src/SUMMARY.md)):

- [x] Introduction
- [ ] Ch 1. Getting Started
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

## Cómo compilar y verificar

Una vez exista el workspace (a partir del Capítulo 1):

```bash
cargo build --workspace --all-targets      # compilar todo
cargo test --workspace                     # ejecutar todos los tests
cargo clippy --workspace --all-targets --all-features -- -D warnings   # lint estricto
cargo fmt --all -- --check                 # formato
```

Estos son exactamente los comandos que ejecuta la CI en cada push/PR que toque archivos `.rs` o `Cargo.toml`.

## Integración con Claude

- **CI** ([`ci.yml`](./.github/workflows/ci.yml)): valida formato, lint y tests en cada cambio de código.
- **Despliegue del sitio** ([`docs-deploy.yml`](./.github/workflows/docs-deploy.yml)): construye y publica `docs-site/` en GitHub Pages en cada cambio dentro de esa carpeta.
- **Claude Code Action** ([`claude.yml`](./.github/workflows/claude.yml)): mencionando `@claude` en un *issue* o comentario de *pull request* de este repositorio, Claude puede analizar el código, explicar conceptos o revisar una PR, autenticándose con el secret `CLAUDE_CODE_OAUTH_TOKEN` ya configurado en este repositorio (Settings → Secrets and variables → Actions). Requiere tener [la app de GitHub de Claude](https://github.com/apps/claude) instalada sobre este repositorio.
- **[`CLAUDE.md`](./CLAUDE.md)**: Claude Code lo carga automáticamente al empezar a trabajar en este repositorio, tanto en sesión interactiva como a través de `@claude`. Ahí vive la regla no negociable de que el código de los ejercicios lo escribe siempre Pablo, nunca Claude — con [`.github/CODEOWNERS`](./.github/CODEOWNERS) como respaldo pensado para exigir la revisión de Pablo en cualquier PR, incluidas las que abra el propio bot. Ese respaldo todavía no está activo técnicamente: un `CODEOWNERS` por sí solo no bloquea nada hasta que, además, se activa en `Settings → Branches` una protección de rama en `main` (ver el detalle en `CLAUDE.md`, sección "Defensa en profundidad") — paso manual pendiente, solo lo puede hacer Pablo.

## Herramientas y ecosistema

A medida que el temario lo requiera, se incorporan herramientas estándar del ecosistema profesional de Rust: `cargo`, `clippy`, `rustfmt`, `cargo-audit`, `cargo-bench`, `thiserror`/`anyhow` para errores, `tokio`/`async`-`await` para concurrencia, `axum`/`actix-web` + `serde` para APIs web, `sqlx`/`diesel` para bases de datos, y `criterion` para benchmarks.

## Licencia

Este proyecto sigue la convención estándar del ecosistema Rust: doble licencia bajo [MIT](./LICENSE-MIT) o [Apache License, Version 2.0](./LICENSE-APACHE), a elección de quien lo use.

## Autor

**Pablo Hurtado Gonzalo** — aprendiendo Rust con el objetivo de trabajar profesionalmente como Rust Engineer.
