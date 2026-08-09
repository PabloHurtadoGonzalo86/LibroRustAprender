---
title: Glosario
description: Vocabulario clave de Rust, en español, con su término original en inglés.
sidebar:
  order: 2
---

Términos de Rust que ya han aparecido en las páginas de teoría de este repositorio ([Capítulos del libro](/LibroRustAprender/capitulos/)), agrupados en conceptos del lenguaje y herramientas del proyecto. Esta lista crecerá según avancen los capítulos — nada aquí se explica con más detalle del que ya se ha dado en el capítulo correspondiente.

## Conceptos de Rust

- **Recolector de basura (garbage collector, GC)** — el componente en tiempo de ejecución, presente en lenguajes como Python, Java o Go, que libera automáticamente la memoria que ya no se usa; Rust logra seguridad de memoria sin necesitar uno.
- **Abstracciones de coste cero (zero-cost abstractions)** — el principio de diseño por el que las abstracciones de alto nivel de Rust (iteradores, genéricos, closures) compilan a código tan eficiente como si se hubieran escrito a mano en bajo nivel.

**Ownership, borrowing, tiempo de vida (lifetime), seguridad de memoria, carrera de datos (data race) y panic** aparecen nombrados en el Capítulo 0, pero solo de pasada — el libro (y por tanto este repositorio) los explica en profundidad en capítulos posteriores. Se añaden a este glosario con su definición completa cuando lleguemos a esos capítulos, no antes: una definición comprimida y prematura de un concepto así de matizado es exactamente el tipo de cosa que este repositorio se propone no inventar.

## Herramientas y proyecto

- **Cargo** — el gestor de dependencias y herramienta de compilación oficial de Rust: compila, testea y ejecuta proyectos, y gestiona sus paquetes. A partir del Capítulo 1, todos los ejercicios de este repositorio viven dentro de un mismo Cargo workspace.
- **Crate** — la unidad de compilación de Rust. En este repositorio, cada capítulo con ejercicios de código tiene su propio crate dentro del workspace de Cargo.
- **Workspace** — un conjunto de varios crates que Cargo compila y gestiona como una sola unidad; en este repositorio agrupa el crate de cada capítulo.
- **rustc** — el compilador de Rust. El Capítulo 1 lo usa directamente, a mano, antes de introducir Cargo, que en la práctica se encarga de invocarlo por ti.
- **Clippy** — el *linter* oficial de Rust: analiza código que ya compila en busca de patrones poco idiomáticos o propensos a error. En este repositorio, el estándar exigido es que `cargo clippy` no deje ningún aviso.
- **rustfmt** — la herramienta oficial de formateo automático de código Rust, para que el estilo sea consistente en todo el proyecto sin tener que discutirlo a mano.
- **Ferris** — la mascota cangrejo de Rust. El libro oficial la usa para marcar, junto a un fragmento de código, cuándo ese código no compila, cuándo hace panic, o cuándo simplemente no hace lo que parece que debería hacer.
- **rustup** — el gestor oficial de *toolchains* de Rust. No es el compilador: instala, actualiza y alterna entre versiones de Rust. Lo que ejecutas al escribir `cargo` o `rustc` es en realidad un *proxy* de `rustup` que redirige a la toolchain activa.
- **Toolchain** — el conjunto completo de `rustc` + `cargo` + librería estándar + herramientas para una versión y una plataforma concretas. `rustup` permite tener varias instaladas a la vez.
- **Canal (channel)** — cada una de las tres líneas de publicación de Rust: *stable*, *beta* y *nightly*. Sale una versión estable cada seis semanas.
- **Enlazador (linker)** — el programa que junta la salida del compilador con las librerías del sistema para producir un ejecutable. Rust no trae uno para el objetivo `x86_64-pc-windows-msvc`: usa el de Visual Studio, que por eso hay que instalar en Windows.
- **Objetivo (target triple)** — la cadena que identifica la plataforma para la que se compila, como `x86_64-pc-windows-msvc`. Determina, entre otras cosas, qué enlazador y qué librerías del sistema se usan.
- **Macro** — una construcción que se expande a código Rust **en tiempo de compilación**. Se invoca con un `!` final (`println!`), y por eso puede aceptar un número variable de argumentos y comprobar el formato al compilar, cosa que una función normal no puede.
- **Edición (edition)** — el mecanismo con el que Rust introduce cambios que romperían código antiguo sin romperlo: cada crate declara en qué edición está escrito (`edition = "2024"`) y el compilador lo trata según esa edición, así que crates de ediciones distintas conviven en el mismo binario.
- **TOML** (*Tom's Obvious, Minimal Language*) — el formato de configuración que usa Cargo para `Cargo.toml`.
- **Manifiesto (`Cargo.toml`)** — el archivo donde se declaran el nombre, la versión, la edición y las dependencias de un paquete. Un `Cargo.toml` con sección `[workspace]` pero sin `[package]` se llama **manifiesto virtual**, y es lo que llevará la raíz de este repositorio en cuanto exista el primer crate.
- **`Cargo.lock`** — el archivo que Cargo genera con las versiones exactas de las dependencias resueltas. Se comitea, para que la CI compile lo mismo que la máquina local. En un workspace hay exactamente uno, en la raíz.
- **Perfil (profile)** — el conjunto de ajustes de compilación que Cargo aplica. `dev` (por defecto) prioriza compilar rápido y deja comprobaciones activas; `release` (`--release`) optimiza. La salida va a `target/debug/` y `target/release/` respectivamente.
- **Doc-test** — un ejemplo de código dentro de un comentario de documentación (`///`) que `cargo test` compila y ejecuta como test. Solo existen en crates de librería, y `cargo test --all-targets` **no** los ejecuta.

## Un glosario de referencia, en inglés

El libro oficial no trae glosario. [Comprehensive Rust](/LibroRustAprender/comprehensive-rust/) sí: su [Glossary](https://google.github.io/comprehensive-rust/glossary.html) define en una o dos líneas buena parte del vocabulario del lenguaje, en inglés.

Sirve para fijar términos antes de que un capítulo los explique a fondo, que es justo lo que esta página evita hacer a propósito. La política de aquí no cambia por eso: un término entra en este glosario, en español y con su definición completa, **cuando el capítulo correspondiente ya lo ha explicado** — no antes. Una definición comprimida y prematura de un concepto matizado sigue siendo exactamente lo que este repositorio se propone no hacer.
