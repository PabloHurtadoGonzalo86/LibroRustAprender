---
title: Enlaces
description: "Las fuentes de este repositorio, ordenadas por precedencia: documentación normativa de Rust, el libro oficial y Comprehensive Rust."
sidebar:
  order: 3
---

Fuentes usadas en todo este repositorio — nada de blogs de terceros ni resúmenes no oficiales. Van agrupadas por el **orden de precedencia** que fija `CLAUDE.md`: cuando dos se contradicen sobre un hecho técnico, gana la que esté más arriba, y por encima de todas gana lo que de verdad compila en la máquina.

## 1. Documentación normativa de Rust

- **[Documentación de la biblioteca estándar](https://doc.rust-lang.org/std/)** — referencia de todos los tipos, traits y funciones de `std`.
- **[The Cargo Book](https://doc.rust-lang.org/cargo/)** — documentación oficial de Cargo, el gestor de dependencias y build tool de Rust.
- **[Clippy](https://doc.rust-lang.org/clippy/)** — documentación oficial del linter de Rust: categorías de lints, instalación y configuración.
- **[docs.rs](https://docs.rs/)** — documentación generada de cualquier crate publicado. Es la fuente para todo lo que no sea `std`.

## 2. Fuente primaria del temario

- **[The Rust Programming Language](https://doc.rust-lang.org/book/)** — el libro oficial que sigue este repositorio, capítulo a capítulo. Fija el temario, la numeración y los ejercicios.
- **[Repositorio `rust-lang/book` en GitHub](https://github.com/rust-lang/book)** — el código fuente del libro; se usa para verificar cualquier afirmación de las notas de teoría contra el texto original.

## 3. Fuente complementaria

- **[Comprehensive Rust](https://google.github.io/comprehensive-rust/)** — el curso de Rust del equipo de Android de Google. Incorporado el 9 de agosto de 2026 para cubrir lo que el libro enuncia sin explicar. Es material didáctico de una empresa, no documentación normativa: por eso va tercero.
- **[Repositorio `google/comprehensive-rust`](https://github.com/google/comprehensive-rust)** — su código fuente, donde vive el `SUMMARY.md` que se usa para verificar la estructura del curso.

Antes de citarlo conviene leer [la página de la fuente](/LibroRustAprender/comprehensive-rust/): tiene el desglose de licencias (Apache-2.0 para el código, CC BY 4.0 para el contenido) y, sobre todo, **el motivo por el que no se enlaza su traducción al español** — es una instantánea de julio de 2024 a la que le faltan 224 de las 562 páginas del curso actual.

## Lo que no es fuente

Los ejercicios de Comprehensive Rust publican su solución a un clic. Aquí se leen como *qué tipo de problema plantea cada tema*, nunca como el ejercicio de un capítulo: ese lo define un contrato Gherkin aprobado por Pablo, y lo implementa él. La razón está en [Los límites de Claude](/LibroRustAprender/metodo/limites/).
