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
