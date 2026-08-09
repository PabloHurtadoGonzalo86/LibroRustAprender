---
title: Capítulo 0 — Introducción
description: "Teoría del Capítulo 0 — Introducción: qué problema resuelve Rust, para quién es el lenguaje y el libro, y cómo se trabaja cada capítulo de este repositorio."
sidebar:
  order: 2
---

> Fuente oficial: [doc.rust-lang.org/book/ch00-00-introduction.html](https://doc.rust-lang.org/book/ch00-00-introduction.html) · texto verificado directamente contra el repositorio [rust-lang/book](https://github.com/rust-lang/book) antes de escribir esta nota, para no inventar ni un detalle.

No hay ejercicio de código en este capítulo: la Introducción es puramente conceptual, así que esta nota reemplaza al mini-proyecto de las próximas lecciones. El primer código lo escribimos en el Capítulo 1.

## Qué problema resuelve Rust

El libro lo plantea así: en el diseño de lenguajes de programación suele haber una tensión entre **ergonomía de alto nivel** (facilidad de uso, expresividad) y **control de bajo nivel** (gestión manual de memoria, rendimiento predecible). Rust apuesta por no elegir bando: te da la opción de controlar detalles de bajo nivel (como el uso de memoria) sin todo el coste que tradicionalmente venía con ese control.

Para situar esto con un ejemplo concreto — esto ya es aportación mía como tutor, no una cita literal del capítulo, que en esta introducción se queda en el plano general —: lenguajes como C/C++ te dan control total sobre la memoria pero te hacen responsable de no romper nada (use-after-free, data races, buffer overflows...); lenguajes como Python/Java/Go te dan ergonomía y seguridad de memoria, pero a cambio de un recolector de basura (GC) que añade una capa de indirección y de coste en tiempo de ejecución que no siempre puedes permitirte. Rust logra ambas cosas a la vez porque el **compilador** — no un recolector de basura en tiempo de ejecución — verifica en tiempo de compilación que no vas a tener esas categorías de bugs, incluyendo los bugs de concurrencia que el libro sí menciona explícitamente. Ese es el eje de todo lo que viene: en Rust, muchas categorías enteras de bugs no es que sean "poco probables", es que **el programa no compila** si los tienes. Vamos a pasarnos buena parte de este repositorio aprendiendo a razonar como lo hace el compilador (ownership, borrowing, lifetimes) precisamente para poder aprovechar esa garantía.

Esto es "zero-cost abstractions": las abstracciones de alto nivel que usas (iteradores, genéricos, closures...) compilan a código tan rápido como si lo hubieras escrito a mano en bajo nivel. No pagas en rendimiento por escribir código legible.

## Para quién es Rust

El libro identifica varios perfiles — merece la pena leerlos pensando en cuál te trae a ti a este repositorio:

- **Equipos de desarrollo.** El compilador actúa de gatekeeper: rechaza compilar código con bugs sutiles (incluyendo bugs de concurrencia), así que el equipo puede centrarse en la lógica del programa en vez de perseguir bugs en code review. Rust también trae herramientas modernas de serie: `cargo` (gestor de dependencias y build tool), `rustfmt` (formato consistente) y un language server para autocompletado y errores inline.
- **Estudiantes.** Gente aprendiendo conceptos de sistemas (cómo funciona la memoria, cómo funciona un SO). La comunidad de Rust tiene fama de ser especialmente receptiva con quien está aprendiendo — este libro es un ejemplo directo de ese esfuerzo.
- **Empresas.** Cientos de empresas grandes y pequeñas usan Rust en producción: herramientas de línea de comandos, servicios web, DevOps, dispositivos embebidos, análisis y transcodificación de audio/vídeo, criptomonedas, bioinformática, motores de búsqueda, IoT, machine learning, e incluso partes importantes de Firefox.
- **Desarrolladores de código abierto.** Gente que quiere contribuir al propio lenguaje, su comunidad, herramientas y librerías.
- **Gente que valora velocidad y estabilidad.** Velocidad en dos sentidos: qué tan rápido corre el código Rust, y qué tan rápido te deja *escribir* programas con confianza — las comprobaciones del compilador dan la estabilidad necesaria para refactorizar sin miedo, algo que en código legacy sin esas garantías da pánico tocar.

La ambición del lenguaje, tal cual la resume el libro: eliminar el trade-off histórico entre seguridad *y* productividad, velocidad *y* ergonomía.

## Para quién es el libro (y por tanto, este repositorio)

El libro asume que ya has programado en algún otro lenguaje, sin asumir cuál. No explica qué es programar ni cómo pensar algorítmicamente desde cero. Esto encaja con el objetivo de este repositorio: no es un curso de "primer lenguaje de programación", es la vía específica para llevar tu experiencia previa a Rust con el nivel de un ingeniero profesional.

## Cómo está organizado el libro

Hay dos tipos de capítulo:

- **Capítulos de concepto** — explican un aspecto de Rust (la mayoría del libro).
- **Capítulos de proyecto** — construimos un programa pequeño aplicando lo aprendido hasta el momento. Son los capítulos **2** (un juego de adivinar números), **12** (una reimplementación de `grep`) y **21** (un servidor web multihilo).

El libro está pensado para leerse en orden — los capítulos posteriores dan por hecho conceptos de los anteriores — pero es explícito en que no es obligatorio: literalmente dice que no hay una forma incorrecta de leerlo, que si quieres saltar adelante puedes hacerlo, aunque quizá tengas que volver atrás si te pierdes con algún concepto. La única sugerencia *estructurada* que hace es sobre el Capítulo 2: si prefieres ver todos los detalles antes de mancharte las manos, sugiere saltar directamente al Capítulo 3 y volver al 2 más tarde. Nosotros, en cualquier caso, vamos a seguir el orden capítulo a capítulo tal y como pediste, sin saltarnos ninguno — no porque el libro lo exija, sino porque así lo define la metodología de este repositorio. El índice completo, con el progreso marcado, está en el [`README`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/README.md#progreso).

## Cómo vamos a trabajar en este repositorio

Esto ya estaba definido en las instrucciones del proyecto, lo dejo explícito aquí para que quede trazado capítulo a capítulo:

1. Explicación teórica del capítulo (como esta nota), en español, precisa y sin relleno.
2. Uno o varios ejercicios prácticos por capítulo, ni de juguete ni sobredimensionados: resuelven algo real. Como *crates* de Cargo en `chapters/`.
3. Code review estricto de lo que escribas: manejo de errores, uso de memoria, diseño de API, `clippy`/`rustfmt` limpios.
4. Nada llega a `main` con errores, warnings, o tests en rojo — la CI de este repositorio lo hace cumplir automáticamente.
5. Al terminar cada capítulo, se confirma contigo antes de pasar al siguiente.

## Los errores del compilador son parte del método, no un fallo tuyo

Un apunte del libro que vale la pena interiorizar desde ya: gran parte de aprender Rust es aprender a **leer los mensajes de error del compilador**, porque te guían hacia el código correcto. El libro va a enseñarte deliberadamente ejemplos que no compilan, junto con el error exacto que verías, y usa un personaje — Ferris, la mascota cangrejo de Rust — para marcar en el texto original (en inglés) cuándo un fragmento de código no compila, cuándo hace panic, o cuándo simplemente no hace lo que parece que debería hacer. Cuando lleguemos a fragmentos así en los ejercicios, no es que algo vaya mal: es la forma en que el libro (y el compilador) enseñan.

## Fuente complementaria: qué añade Comprehensive Rust aquí

> Añadido el **9 de agosto de 2026**, cuando el repositorio incorporó una
> [segunda fuente](/LibroRustAprender/comprehensive-rust/). El libro sigue
> fijando el temario; el curso entra donde el libro enuncia sin explicar. El
> veredicto para todos los capítulos está en el
> [mapa entre las dos fuentes](/LibroRustAprender/comprehensive-rust/mapa/).

Para este capítulo **sí aporta**, y de la forma más útil posible: donde el libro
plantea la tensión ergonomía/control en el plano general, el curso da un
**inventario enumerado y técnico** de qué compra exactamente Rust.

En [Benefits of Rust](https://google.github.io/comprehensive-rust/hello-world/benefits.html)
lista las clases de bug que desaparecen en tiempo de compilación —variables sin
inicializar, doble liberación, uso después de liberar, punteros nulos, mutex que
se olvidan sin soltar, *data races* entre hilos e invalidación de iteradores— y,
en una segunda lista aparte, el comportamiento indefinido que desaparece en
tiempo de ejecución: índices de array comprobados y desbordamiento entero
definido, que hace *panic* o envuelve, pero nunca queda indefinido.

Esa segunda lista importa más de lo que parece, porque marca la frontera de la
promesa: Rust no dice «no tendrás bugs», dice «estas categorías concretas no
compilan, y estas otras no producen comportamiento indefinido». Es una afirmación
mucho más precisa que la de arriba, y es la que conviene poder repetir.

En [What is Rust?](https://google.github.io/comprehensive-rust/hello-world/what-is-rust.html)
fija además las coordenadas que sirven para decidir si el lenguaje encaja en un
proyecto: 1.0 en 2015, *backend* LLVM, un papel comparable al de C++, sin
*runtime* ni recolector de basura, y compilando a x86, ARM y WebAssembly sobre
Linux, macOS y Windows.

## Antes de pasar al Capítulo 1

Sin código todavía, pero merece la pena que puedas responder esto con tus propias palabras — es la brújula del resto del repositorio:

- ¿Qué garantiza Rust en tiempo de compilación que un lenguaje con recolector de basura no puede garantizar?
- ¿Qué perfil de los que describe el libro (equipos grandes, estudiante, empresa, código abierto, velocidad/estabilidad) es el que más te trae a ti a Rust, concretamente pensando en tu objetivo de trabajar como Rust Engineer?

## Qué sigue

Capítulo 1 — *Getting Started*: instalar Rust (`rustup`), escribir el primer "Hello, world!" compilando a mano con `rustc`, y luego hacer lo mismo con Cargo — el gestor de paquetes y build tool que vamos a usar durante todo el repositorio. Ahí empieza el primer *crate* dentro de `chapters/` y, con él, el workspace de Cargo y la CI entran en juego de verdad.

Dime cuándo quieres que avancemos.
