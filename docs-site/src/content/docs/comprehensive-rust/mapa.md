---
title: Mapa — libro oficial ↔ Comprehensive Rust
description: "Correspondencia verificada, capítulo a capítulo, entre The Rust Programming Language y los segmentos del curso de Google: qué añade cada uno y cuándo no merece la pena cambiar de fuente."
sidebar:
  order: 2
---

Esta página cruza el índice del libro oficial con el del curso de Google, capítulo
por capítulo, y responde una sola pregunta en cada fila: **¿merece la pena abrir
el curso para este capítulo, y para qué exactamente?**

Los títulos y las rutas de los segmentos son literales del
[`src/SUMMARY.md`](https://raw.githubusercontent.com/google/comprehensive-rust/main/src/SUMMARY.md)
del curso, descargado el 9 de agosto de 2026. Los enlaces van al **sitio en
inglés**: es el único que garantiza que la página existe y que dice lo que el
curso dice hoy — el porqué está en
[la página de la fuente](/LibroRustAprender/comprehensive-rust/#la-versión-en-español-por-qué-no-es-la-fuente-canónica).

## Resumen: dónde compensa cambiar de fuente

| Cap. | Título | Veredicto |
| :-- | --- | --- |
| 0 | Introduction | Complementa — inventario técnico de qué compra Rust |
| 1 | Getting Started | **Compensa mucho** — el mapa del herramental que el libro no da |
| 2 | Programming a Guessing Game | **No** — aquí el libro es mejor, sin discusión |
| 3 | Common Programming Concepts | **Compensa** — inferencia, bloques como expresión, `const` vs `static` |
| 4 | Understanding Ownership | **Compensa muchísimo** — el capítulo donde más se nota |
| 5 | Using Structs | Compensa — el *newtype* con nombre y motivo |
| 6 | Enums and Pattern Matching | **Compensa mucho** — representación en memoria y refutabilidad |
| 7 | Packages, Crates, and Modules | **Compensa** — `pub(crate)` y el trait en ámbito |
| 8 | Common Collections | Compensa a medias — `core`/`alloc`/`std` sí, cadenas no |
| 9 | Error Handling | **Compensa muchísimo** — `thiserror` y `anyhow`, ausentes del libro |
| 10 | Generics, Traits, Lifetimes | **Compensa muchísimo** — `dyn Trait` al lado de los genéricos |
| 11 | Writing Automated Tests | Compensa — la página de lints que el libro no tiene |
| 12 | An I/O Project (minigrep) | Parcial — no hay proyecto guiado, sí las técnicas |
| 13 | Iterators and Closures | Compensa — `Iterator` frente a `IntoIterator` |
| 14 | More about Cargo | Parcial — buena en documentación, floja en publicar |
| 15 | Smart Pointers | Compensa — `Cell` junto a `RefCell`, optimización de nicho |
| 16 | Fearless Concurrency | **Compensa muchísimo** — hilos con ámbito, canales acotados, envenenamiento |
| 17 | Async, Await, Futures | **Compensa muchísimo** — Tokio de verdad, y las trampas |
| 18 | OOP Features | **Compensa mucho** — contesta *por qué* no hay herencia |
| 19 | Patterns and Matching | Compensa — invierte el orden pedagógico, y para bien |
| 20 | Advanced Features | **Compensa muchísimo** — salvo macros, que no cubre |
| 21 | Final Project (servidor web) | Parcial — sin proyecto equivalente, sí concurrencia |
| A–G | Apéndices | Ver [la sección de apéndices](#apéndices) |

## Capítulos 0 a 10

### Cap. 0 — Introduction

**Segmentos:** [What is Rust?](https://google.github.io/comprehensive-rust/hello-world/what-is-rust.html) ·
[Benefits of Rust](https://google.github.io/comprehensive-rust/hello-world/benefits.html) ·
[Welcome](https://google.github.io/comprehensive-rust/index.html) ·
[Course Structure](https://google.github.io/comprehensive-rust/running-the-course/course-structure.html)

Donde el libro plantea la tensión ergonomía/control en el plano general, el curso
da un **inventario técnico enumerado**: qué clases de bug desaparecen en
compilación —variables sin inicializar, doble liberación, uso después de liberar,
punteros nulos, mutex que se olvidan sin soltar, *data races* e invalidación de
iteradores— y qué comportamiento indefinido desaparece en ejecución: índices
comprobados y desbordamiento entero definido. Y fija coordenadas que sirven para
decidir si el lenguaje encaja: 1.0 en 2015, *backend* LLVM, sin *runtime* ni
recolector de basura, y el rango real de plataformas.

### Cap. 1 — Getting Started

**Segmentos:** [Rust Ecosystem](https://google.github.io/comprehensive-rust/cargo/rust-ecosystem.html) ·
[Running Cargo Locally](https://google.github.io/comprehensive-rust/cargo/running-locally.html) ·
[Playground](https://google.github.io/comprehensive-rust/hello-world/playground.html) ·
[Macros](https://google.github.io/comprehensive-rust/control-flow-basics/macros.html)

Tres huecos reales del libro, y los tres importan:

1. **El mapa del herramental.** El capítulo del libro cubre `cargo new/build/run/check`
   y `--release`, y no menciona `rustup`, ni los canales, ni Clippy. El curso pone
   los tres binarios en su sitio en una sola página, con los canales y su cadencia.
2. **Ediciones explicadas donde toca.** El libro escribe `edition = "2024"` y te
   manda al Apéndice E; el curso te dice en la misma página que las ediciones
   *«are allowed to make backwards incompatible changes to the language»* y que se
   eligen desde `Cargo.toml`. Esa frase es la que hace entender por qué existen.
3. **Por qué `println!` es macro y no función.** El libro difiere la respuesta al
   Capítulo 20; el curso da la razón operativa: hace falta manejar un número
   arbitrario de argumentos según la cadena de formato, y una función normal no
   puede. Y completa el repertorio mínimo con su semántica: `format!` devuelve
   `String`, `dbg!` registra y devuelve el valor, `todo!` entra en pánico,
   `eprintln!` escribe a `stderr`.

### Cap. 2 — Programming a Guessing Game

:::caution[Aquí no busques refuerzo en el curso]
No hay valor añadido, y conviene decirlo con franqueza en vez de forzar una fila.
El curso **no tiene ningún tutorial guiado** de «construye un programa completo
desde cero»; lo que hay son piezas sueltas del mismo material repartidas por
cuatro días distintos. Y el capítulo del libro enseña cosas que no están en el
curso: qué significa la versión en `Cargo.toml` (`0.8.5` es en realidad `^0.8.5`),
el papel de `Cargo.lock` en construcciones reproducibles, el ciclo de lectura de
la entrada estándar, y el *shadowing* como técnica para reconvertir un `String` en
un entero conservando el nombre. El propio curso aplaza el trabajo con
dependencias al último día.

**Para el Capítulo 2, la fuente es el libro.**
:::

### Cap. 3 — Common Programming Concepts

**Segmentos:** [Type Inference](https://google.github.io/comprehensive-rust/types-and-values/inference.html) ·
[Blocks and Scopes](https://google.github.io/comprehensive-rust/control-flow-basics/blocks-and-scopes.html) ·
[Functions](https://google.github.io/comprehensive-rust/control-flow-basics/functions.html) ·
[Labels](https://google.github.io/comprehensive-rust/control-flow-basics/break-continue/labels.html) ·
[Const](https://google.github.io/comprehensive-rust/user-defined-types/const.html) ·
[Static](https://google.github.io/comprehensive-rust/user-defined-types/static.html)

- **La inferencia como mecanismo, no como magia.** Rust mira cómo se usa la
  variable para determinar su tipo — y acto seguido el curso desmonta el
  malentendido: no es un «tipo dinámico», el código máquina generado es el mismo.
  Da los valores por defecto (entero sin restringir → `i32`, flotante → `f64`), que
  es justo lo que hace legible un error del tipo `{integer}` / `{float}`.
- **El bloque como expresión, dicho de frente:** la última expresión determina el
  valor y el tipo del bloque entero, y poner `;` lo convierte en `()`. Ese es el
  andamiaje que hace obvio el retorno implícito.
- **Lo que Rust no tiene**, dicho sin rodeos: ni sobrecarga, ni argumentos por
  defecto, ni número variable de parámetros. El libro no cierra esa puerta.
- **`const` frente a `static`** como dos páginas con criterio de elección — tema que
  el libro ni roza. Las constantes se evalúan en compilación y se insertan en cada
  uso; las estáticas tienen dirección de memoria real, viven toda la ejecución y
  deben ser `Sync`.

**Donde el libro gana:** desbordamiento entero. El libro cubre el *panic* en
depuración frente al *wrapping* en *release* y las cuatro familias completas
(`wrapping_*`, `checked_*`, `overflowing_*`, `saturating_*`); el curso solo las
nombra.

### Cap. 4 — Understanding Ownership

**Segmentos:** [Approaches to Memory Management](https://google.github.io/comprehensive-rust/memory-management/approaches.html) ·
[Ownership](https://google.github.io/comprehensive-rust/memory-management/ownership.html) ·
[Exclusive References](https://google.github.io/comprehensive-rust/references/exclusive.html) ·
[Borrow Checking](https://google.github.io/comprehensive-rust/borrowing/borrowck.html) ·
[Borrow Errors](https://google.github.io/comprehensive-rust/borrowing/examples.html) ·
[Interior Mutability](https://google.github.io/comprehensive-rust/borrowing/interior-mutability.html) ·
[`Drop`](https://google.github.io/comprehensive-rust/memory-management/drop.html) ·
[Slices](https://google.github.io/comprehensive-rust/references/slices.html)

Es **el capítulo donde el curso más compensa**. Siete aportaciones concretas:

1. **Sitúa *ownership* en un eje de dos dimensiones** antes de explicarlo: control
   total y manual (C, C++, Pascal), seguridad total en ejecución (Java, Python, Go,
   Haskell), y Rust como control *y* seguridad forzados en compilación. El libro
   contrasta GC contra liberación manual, pero sin ese cuadro.
2. **Renombra `&mut` como referencia *exclusiva*, y da la razón.** El libro dice
   siempre «referencia mutable»; el curso insiste en que lo definitorio es que
   ninguna otra referencia puede existir a la vez. Ese cambio de nombre es lo que
   hace entender que `&mut` no va de *poder escribir*, va de *ser el único*.
3. **Nombra los NLL.** El libro describe el comportamiento pero no usa el término
   *non-lexical lifetimes*, así que no se puede buscar. El curso lo nombra y lo
   demuestra: mover un uso antes del préstamo mutable hace compilar el mismo código.
4. **Explica los errores de préstamo por su causa física**, no por la regla:
   `vec.push()` invalida una referencia previa porque el búfer puede realojarse.
5. **Introduce la mutabilidad interior aquí mismo**, como la válvula reglada, con
   `Cell` y `RefCell`. El libro no la trata hasta el Capítulo 15 — o sea, quien se
   atasca en un `&mut` imposible en el Capítulo 4 se queda sin salida durante once
   capítulos.
6. **`Drop` con semántica precisa:** por qué `drop` toma `&mut self` y no `self`
   (si lo tomara, se llamaría otra vez al final del bloque y se desbordaría la
   pila), el orden respecto a los campos, y `std::mem::drop` para soltar antes.
7. **Slices:** por qué el tipo deja de mencionar la longitud del array, y por qué
   un slice no puede crecer.

### Cap. 5 — Using Structs to Structure Related Data

**Segmentos:** [Tuple Structs](https://google.github.io/comprehensive-rust/user-defined-types/tuple-structs.html) ·
[Deriving](https://google.github.io/comprehensive-rust/methods-and-traits/deriving.html) ·
[Destructuring Structs](https://google.github.io/comprehensive-rust/pattern-matching/destructuring-structs.html) ·
[`Default`, struct update syntax](https://google.github.io/comprehensive-rust/std-traits/default.html)

- **El *newtype* con nombre y con motivo**, que el capítulo del libro no da:
  envolver un `f64` para que libras y newtons no se puedan intercambiar, y marcar
  que un valor ya pasó la validación para no revalidarlo en cada capa. Es el patrón
  más rentable del capítulo y en el libro no aparece hasta mucho después.
- **Structs unitarias y tipos de tamaño cero (ZST).**
- **`#[derive]` explicado como lo que es:** una macro, provista para traits cuya
  implementación repetitiva es correcta en la mayoría de casos. Con `Default`
  derivado y la sintaxis de actualización de struct se ve el mecanismo real de los
  «campos con valor por defecto» que Rust no tiene de forma nativa.
- **Desestructurar structs en patrones**, con campos ignorados y patrones anidados.

**Empate honesto:** en los receptores de método el curso los tabula y añade
`mut self`, que el libro no menciona; pero el libro explica la referencia y
desreferencia automáticas, que el curso no. No se gana gran cosa cambiando.

### Cap. 6 — Enums and Pattern Matching

**Segmentos:** [Enums](https://google.github.io/comprehensive-rust/user-defined-types/enums.html) ·
[Irrefutable Patterns](https://google.github.io/comprehensive-rust/pattern-matching/infallible.html) ·
[Matching Values](https://google.github.io/comprehensive-rust/pattern-matching/match.html) ·
[`let else`](https://google.github.io/comprehensive-rust/pattern-matching/let-control-flow/let-else.html) ·
[`Option`](https://google.github.io/comprehensive-rust/std-types/option.html)

1. **La representación en memoria del enum**, que el libro no toca en absoluto:
   discriminante del menor tamaño posible, *optimización de nicho* —usar patrones
   de bits inválidos como discriminante— y `#[repr(u32)]` para compatibilidad con
   C. Y el remate: `Option<T>` ocupa lo mismo que `T` cuando existe una
   representación que no es un valor válido de `T`, porque una referencia no puede
   ser nula. Eso responde la pregunta que el libro deja colgando: si envolver en
   `Option` cuesta memoria o no.
2. **Refutable / irrefutable desde el primer `let`**, no trece capítulos después.
   Con eso se entiende de una vez por qué `let (a, b, c) = tupla;` es legal y
   `let Some(x) = opt;` no lo es.
3. **La diferencia entre una guarda de `match` y un `if` dentro del brazo**, que es
   fuente real de bugs: fallar el `if` de dentro **no** hace que se consideren los
   demás brazos.
4. **`let else` como construcción propia**, con su regla dura: la rama `else` tiene
   que divergir.

### Cap. 7 — Packages, Crates, and Modules

**Segmentos:** [Visibility](https://google.github.io/comprehensive-rust/modules/visibility.html) ·
[Filesystem Hierarchy](https://google.github.io/comprehensive-rust/modules/filesystem.html) ·
[Encapsulation](https://google.github.io/comprehensive-rust/modules/encapsulation.html) ·
[`use`, `super`, `self`](https://google.github.io/comprehensive-rust/modules/paths.html)

- **`pub(crate)` y `pub(super)`**, que el libro no menciona. Y con la regla que los
  hace comprensibles: la visibilidad se concede a un módulo antepasado y a todos
  sus descendientes. Sin `pub(crate)` no se puede organizar un crate de tamaño
  medio: es una laguna cara.
- **El porqué histórico de `mod.rs` frente a `modulo.rs`.** El libro lista las dos
  opciones sin decir cuál es la vieja ni por qué se cambió, que es justo lo que
  confunde al leer código ajeno.
- **La unidad de privacidad en Rust es el módulo, no el tipo** — dicho
  explícitamente y apuntando a quien viene de orientación a objetos. Con la sorpresa
  útil de que los enums no admiten privacidad: sus variantes son siempre públicas.
- **La regla que más horas ahorra**, y que el libro no da: *un trait tiene que
  estar en ámbito para llamar a cualquiera de sus métodos, aunque el tipo que lo
  implementa ya lo esté*. Es la causa número uno de los «método no encontrado» que
  parecen inexplicables.

### Cap. 8 — Common Collections

**Segmentos:** [Standard Library](https://google.github.io/comprehensive-rust/std-types/std.html) ·
[`Vec`](https://google.github.io/comprehensive-rust/std-types/vec.html) ·
[`String`](https://google.github.io/comprehensive-rust/std-types/string.html) ·
[`HashMap`](https://google.github.io/comprehensive-rust/std-types/hashmap.html) ·
[Documentation](https://google.github.io/comprehensive-rust/std-types/docs.html)

- **La estratificación `core` / `alloc` / `std`**, que el libro no plantea. Explica
  de golpe por qué `Vec` no está en `core` y da sentido a `no_std`.
- **`Vec` más allá de `push`/`get`:** `capacity()` frente a `len()`,
  `with_capacity()`, `retain()`, `dedup()`, y la clave conceptual — `Vec`
  implementa `Deref<Target = [T]>`, que es la razón de que los métodos de slice
  funcionen sobre un `Vec`. Ninguna de las cinco está en el libro.
- **`String` implementa `Deref<Target = str>`:** misma explicación estructural.
- **Doc comments** (`///` y `//!`) y `docs.rs`, que el libro no toca hasta el
  Capítulo 14.

**Donde el libro gana, y conviene no cambiar de fuente:** por qué no se puede
indexar un `String`. El libro da los tres niveles (bytes, `char`, grupos de
grafemas) y las dos razones de fondo; el curso solo advierte que los cortes deben
caer en fronteras de carácter. La función de hash también está mejor en el libro.

### Cap. 9 — Error Handling

**Segmentos:** [Panics](https://google.github.io/comprehensive-rust/error-handling/panics.html) ·
[Try Conversions](https://google.github.io/comprehensive-rust/error-handling/try-conversions.html) ·
[`Error` Trait](https://google.github.io/comprehensive-rust/error-handling/error.html) ·
[`thiserror`](https://google.github.io/comprehensive-rust/error-handling/thiserror.html) ·
[`anyhow`](https://google.github.io/comprehensive-rust/error-handling/anyhow.html)

El mayor valor añadido de los once primeros capítulos, y además **directamente
aplicable a la regla de este repositorio** de no usar `.unwrap()`/`.expect()` sin
justificar.

1. **`thiserror` y `anyhow`, que el libro no menciona en absoluto.** Y no solo los
   nombra: da el criterio de elección. `anyhow` es en esencia un envoltorio de
   `Box<dyn Error>` con contexto, pensado para aplicaciones y no para la API
   pública de una biblioteca; `thiserror` da macros para definir tu propio tipo de
   error sin repetición. Con el mecanismo explicado, no recetado: qué genera cada
   atributo y por qué el operador `?` necesita ese `From`.
2. **Contexto sin perder el error original**, y recuperar el tipo concreto cuando
   hace falta ramificar.
3. **La mecánica del *panic***: desenrollado de la pila ejecutando los destructores,
   `catch_unwind`, y la condición que lo invalida (`panic = "abort"`). Con el
   consejo tajante de no intentar implementar excepciones con eso.
4. **El coste de `Box<dyn Error>` dicho como decisión de diseño:** ahorra código
   pero renuncia a tratar los casos de error de forma distinta, y no es buena idea
   en la API pública de una biblioteca. El libro lo usa sin ese matiz.

### Cap. 10 — Generic Types, Traits, and Lifetimes

**Segmentos:** [`dyn Trait`](https://google.github.io/comprehensive-rust/generics/dyn-trait.html) ·
[`impl Trait`](https://google.github.io/comprehensive-rust/generics/impl-trait.html) ·
[Supertraits](https://google.github.io/comprehensive-rust/methods-and-traits/traits/supertraits.html) ·
[Associated Types](https://google.github.io/comprehensive-rust/methods-and-traits/traits/associated-types.html) ·
[Lifetime Elision](https://google.github.io/comprehensive-rust/lifetimes/lifetime-elision.html) ·
[Lifetimes in Data Structures](https://google.github.io/comprehensive-rust/lifetimes/struct-lifetimes.html)

1. **Pone el despacho dinámico al lado de los genéricos, no ocho capítulos
   después.** El libro remite `dyn Trait` al Capítulo 18. El curso da el mecanismo:
   monomorfización frente a tabla de métodos virtuales, `&dyn Pet` como puntero
   gordo —un par de punteros, uno al objeto y otro a la vtable—, la necesidad de
   indirección y el borrado de tipo. Y nombra el coste que el libro calla: la
   inflación del binario. Sin los dos lados no se puede elegir.
2. **Supertraits y tipos asociados**, ninguno de los dos en el libro. Con la
   advertencia que evita el error mental clásico —esto no se comporta como la
   herencia de la orientación a objetos— y con el criterio que separa un tipo
   asociado de un parámetro genérico: **lo elige quien implementa, no quien llama**.
3. **`impl Trait` como dos cosas distintas según la posición:** en argumento es un
   parámetro genérico anónimo con cota; en retorno, la función elige el tipo.
4. **Una regla de estilo que no está en el libro:** las cotas van en los bloques
   `impl`, no en la definición del tipo.
5. **Lifetimes:** el encuadre que evita el malentendido —la elisión *no* es
   inferencia, es abreviatura sintáctica— y un consejo de diseño que el libro no da:
   cuando se pueda, que las estructuras posean sus datos directamente. El libro, en
   cambio, sí cubre `'static`, que el curso no.

## Capítulos 11 a 21

### Cap. 11 — Writing Automated Tests

**Segmentos:** [Unit Tests](https://google.github.io/comprehensive-rust/testing/unit-tests.html) ·
[Other Types of Tests](https://google.github.io/comprehensive-rust/testing/other.html) ·
[Compiler Lints and Clippy](https://google.github.io/comprehensive-rust/testing/lints.html)

Añade una página de *linting* que el libro no tiene en su capítulo de tests:
activar un lint concreto por elemento, los grupos de lints configurables por
proyecto, y que los diagnósticos con `help:` se aplican solos. Insiste en el porqué
de `#[cfg(test)]` —solo activo al ejecutar `cargo test`, que es lo que permite
probar ayudantes privados— y formula el contraste con los tests de integración de
forma directa: compilan como crates aparte y **solo ven la API pública**.

El ejercicio invierte el enfoque del libro: entrega una implementación con bugs y
dos tests que no los detectan, y pide escribir los tests que los saquen a la luz.
Es exactamente la idea del checkpoint C4 de este repositorio y del
[entrenador de mutación](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/.claude/agents/mutation-coach.md).

### Cap. 12 — An I/O Project: Building a Command Line Program

**Segmentos:** [`Read` and `Write`](https://google.github.io/comprehensive-rust/std-traits/read-and-write.html) ·
[Try Operator](https://google.github.io/comprehensive-rust/error-handling/try.html) ·
[`Iterator` Helper Methods](https://google.github.io/comprehensive-rust/iterators/helpers.html)

**Correspondencia por técnica, no por proyecto.** El curso no tiene un equivalente
de `minigrep`: no construye ninguna herramienta de línea de comandos de principio a
fin. Lo que sí aporta, y es lo que hace testeable un CLI de verdad, es tratar
`Read` y `Write` como **mecanismo de abstracción** —abstraer sobre orígenes y
destinos de bytes en vez de escribir directo a la salida estándar—, cosa a la que el
libro no dedica ninguna sección. Parametrizar por `impl Write` en lugar de escribir
a `stdout` es la diferencia entre un CLI que se puede probar y uno que no.

### Cap. 13 — Functional Language Features: Iterators and Closures

**Segmentos:** [`Iterator` Trait](https://google.github.io/comprehensive-rust/iterators/iterator.html) ·
[`IntoIterator`](https://google.github.io/comprehensive-rust/iterators/intoiterator.html) ·
[Closure Traits](https://google.github.io/comprehensive-rust/closures/traits.html) ·
[Capturing](https://google.github.io/comprehensive-rust/closures/capturing.html)

Separa en dos páginas distintas lo que el libro mezcla: **`Iterator`** (quien
produce elementos) frente a **`IntoIterator`** (quien se puede convertir en
iterador), que es justo la distinción que explica por qué `for x in &v` y
`for x in v` se comportan distinto. Clasifica el catálogo —más de 70 métodos
ayudantes, divididos en adaptadores y consumidores— y deja la afirmación de
rendimiento como conclusión explícita: encadenar adaptadores produce código tan
eficiente como el equivalente imperativo. Además los cierres tienen página propia
para `Fn`/`FnMut`/`FnOnce` y para la captura, en vez de estar diluidos en un
ejemplo.

### Cap. 14 — More about Cargo and Crates.io

**Segmentos:** [Rust Ecosystem](https://google.github.io/comprehensive-rust/cargo/rust-ecosystem.html) ·
[Anatomy of a Doc Comment](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design/meaningful-doc-comments/anatomy-of-a-doc-comment.html) ·
[Adding Third Party Crates](https://google.github.io/comprehensive-rust/chromium/adding-third-party-crates.html) ·
[Reviews and Audits](https://google.github.io/comprehensive-rust/chromium/adding-third-party-crates/reviews-and-audits.html)

Cubre el capítulo a trozos, pero en los trozos que cubre va más lejos. Da una
**estructura canónica de doc comment** que el libro no llega a dar: primera línea
de resumen de una sola frase, cuerpo en Markdown, y secciones `# Examples`,
`# Panics`, `# Errors` y `# Safety`. Y añade una dimensión ausente del libro: al
incorporar un crate hay que **auditarlo**, porque los crates de Rust tienden a ser
pequeños pero con muchas dependencias transitivas.

**No cubre:** publicar en crates.io, el versionado semántico, `cargo yank`,
reexportar con `pub use`, los perfiles de release personalizados ni los workspaces
como tema propio.

### Cap. 15 — Smart Pointers

**Segmentos:** [`Box<T>`](https://google.github.io/comprehensive-rust/smart-pointers/box.html) ·
[`Rc`](https://google.github.io/comprehensive-rust/smart-pointers/rc.html) ·
[Owned Trait Objects](https://google.github.io/comprehensive-rust/smart-pointers/trait-objects.html) ·
[`Cell`](https://google.github.io/comprehensive-rust/borrowing/interior-mutability/cell.html) ·
[`RefCell`](https://google.github.io/comprehensive-rust/borrowing/interior-mutability/refcell.html)

Añade **`Cell` como página propia junto a `RefCell`** — el libro solo enseña
`RefCell`, y para tipos `Copy` la variante sin conteo de préstamos en ejecución
evita tanto el coste como el riesgo de *panic*. Añade la *optimización de nicho*:
como un `Box` nunca puede ser nulo, permite al compilador optimizar el
almacenamiento de ciertos enums. Y sobre `Rc`, junta las tres derivaciones que el
libro reparte entre dos capítulos: degradar a `Weak` para romper ciclos,
combinarlo con `RefCell`, y pasar a `Arc` en contexto multihilo.

**La contrapartida:** `Deref`/`DerefMut` y la coerción de deref quedan en una frase,
sin el `MyBox<T>` que construye el libro; y los ciclos de referencia con `Weak` no
tienen página propia.

### Cap. 16 — Fearless Concurrency

**Segmentos:** [Scoped Threads](https://google.github.io/comprehensive-rust/concurrency/threads/scoped.html) ·
[Bounded Channels](https://google.github.io/comprehensive-rust/concurrency/channels/bounded.html) ·
[`Send` and `Sync`](https://google.github.io/comprehensive-rust/concurrency/send-sync.html) ·
[Examples](https://google.github.io/comprehensive-rust/concurrency/send-sync/examples.html) ·
[`Mutex`](https://google.github.io/comprehensive-rust/concurrency/shared-state/mutex.html)

Cuatro cosas concretas que el libro no da:

1. **Hilos con ámbito.** `thread::scope()` permite que un hilo tome prestado del
   entorno sin `move`, porque al terminar el ámbito todos los hilos están unidos y
   por tanto pueden devolver datos prestados. **El libro no lo menciona en absoluto**
   y es estable desde Rust 1.63: es el hueco más práctico que deja en concurrencia.
2. **Canales acotados y contrapresión.** Un canal síncrono con capacidad bloquea al
   emisor hasta que haya sitio; con capacidad cero es un *canal de cita*, donde cada
   envío bloquea hasta que otro hilo recibe. El libro no trata la contrapresión.
3. **Un cuadro por cuadrantes de `Send`/`Sync` con tipos reales y su motivo:**
   `Cell`/`RefCell` y el receptor de un canal son `Send` pero no `Sync`; un guardián
   de mutex es `Sync` pero no `Send` porque usa primitivas del sistema operativo que
   deben liberarse en el hilo que las creó; `Rc` no es ninguna de las dos por su
   conteo no atómico.
4. **Envenenamiento.** Si un hilo entra en pánico con el bloqueo tomado, el mutex
   queda envenenado y `lock()` devuelve error, del que se puede recuperar el valor.

### Cap. 17 — Async, Await, Futures, and Streams

**Segmentos:** [State Machine](https://google.github.io/comprehensive-rust/concurrency/async/state-machine.html) ·
[Tokio](https://google.github.io/comprehensive-rust/concurrency/async/runtimes/tokio.html) ·
[Blocking the Executor](https://google.github.io/comprehensive-rust/concurrency/async-pitfalls/blocking-executor.html) ·
[`Pin`](https://google.github.io/comprehensive-rust/concurrency/async-pitfalls/pin.html) ·
[Cancellation](https://google.github.io/comprehensive-rust/concurrency/async-pitfalls/cancellation.html)

Es la parte donde el curso más se despega del libro, y por dos vías.

**Mecanismo interno.** Llamar a una función `async` no ejecuta nada: construye y
devuelve un *future*. El compilador genera un enum oculto con una variante por punto
de suspensión. De ahí salen dos consecuencias prácticas que el libro no formula: el
anidamiento profundo de llamadas `async` produce tipos generados enormes, y una
función `async` recursiva necesita `Box::pin` por la misma razón que una estructura
recursiva necesita `Box`.

**Una sección entera de trampas que el libro no tiene.** Bloquear el ejecutor —el
contraste entre dormir con la biblioteca estándar y dormir con el runtime, más el
aviso de no sostener un mutex síncrono a través de un `.await`—; `Pin` definido sin
rodeos como un envoltorio que prohíbe las operaciones que moverían el valor de sitio,
necesario porque el *future* puede tener punteros a sus propias variables locales;
y sobre todo **cancelación**, que es probablemente el mayor añadido: descartar un
*future* implica que ya nunca se le podrá volver a consultar, el compilador **no**
ayuda con eso, es flujo normal y no excepcional, y se demuestra con un lector que
pierde datos dentro de un `select!`.

:::tip[El hueco más grave del libro para empleabilidad]
El libro **no enseña Tokio directamente**: lo esconde tras un crate envoltorio
propio que reexporta lo necesario. En el trabajo vas a escribir `#[tokio::main]` y
`tokio::spawn`, no ese envoltorio. El curso enseña Tokio tal cual.
:::

### Cap. 18 — Object Oriented Programming Features

**Segmentos:** [Why no Inheritance in Rust?](https://google.github.io/comprehensive-rust/idiomatic/polymorphism/from-oop-to-rust/why-no-inheritance.html) ·
[Dyn Compatibility](https://google.github.io/comprehensive-rust/idiomatic/polymorphism/from-oop-to-rust/dynamic-dispatch/dyn-compatible.html) ·
[The `Any` Trait](https://google.github.io/comprehensive-rust/idiomatic/polymorphism/from-oop-to-rust/dynamic-dispatch/any-trait.html) ·
[Sealed Traits](https://google.github.io/comprehensive-rust/idiomatic/polymorphism/from-oop-to-rust/sealed-traits.html) ·
[Monomorphization and Binary Size](https://google.github.io/comprehensive-rust/idiomatic/polymorphism/refresher/monomorphization.html)

El libro contesta *qué hace Rust en vez de herencia*; el curso dedica una sección
entera a contestar **por qué**, con tres razones concretas: la herencia de clases
permite intercambiar tipos distintos sin poder afirmar que dos son idénticos, lo
que rompe igualdad y comparación; crea varias fuentes de verdad sobre la estructura
y el comportamiento de un dato; y el despacho dinámico cuesta indirecciones.

A partir de ahí añade material que el libro no tiene: *dyn compatibility* (lo que
antes se llamaba *object safety*), los límites de los objetos de trait, el trait
`Any` para recuperar el tipo concreto —con el aviso tajante de que **no es
reflexión**—, los *sealed traits*, la monomorfización y su efecto sobre el tamaño
del binario, y `?Sized` con los tipos de tamaño dinámico. Y cierra con un
antipatrón explícito: recurrir demasiado deprisa a `dyn Trait`.

### Cap. 19 — Patterns and Matching

**Segmentos:** [Irrefutable Patterns](https://google.github.io/comprehensive-rust/pattern-matching/infallible.html) ·
[Let Control Flow](https://google.github.io/comprehensive-rust/pattern-matching/let-control-flow.html) ·
[`while let`](https://google.github.io/comprehensive-rust/pattern-matching/let-control-flow/while-let.html)

Invierte el orden pedagógico del libro, y para bien: en lugar de dejar la
refutabilidad para el final, abre la sección con ella, de modo que la idea de que un
patrón pueda fallar se usa desde el principio para explicar por qué `let` y `match`
admiten patrones distintos. Agrupa las tres construcciones de flujo basadas en
patrones bajo una página común, presentándolas como rasgo diferencial del lenguaje.

### Cap. 20 — Advanced Features

**Segmentos:** [Unsafe](https://google.github.io/comprehensive-rust/unsafe-rust/unsafe.html) ·
[Unsafe External Functions](https://google.github.io/comprehensive-rust/unsafe-rust/unsafe-functions/extern-c.html) ·
[Safety Preconditions](https://google.github.io/comprehensive-rust/unsafe-deep-dive/safety-preconditions.html) ·
[Rules of the game](https://google.github.io/comprehensive-rust/unsafe-deep-dive/rules-of-the-game.html) ·
[Pinning](https://google.github.io/comprehensive-rust/unsafe-deep-dive/pinning.html)

En `unsafe` el curso está **más actualizado que el libro**: recoge que Rust
consideraba inseguras todas las funciones externas hasta que eso cambió en Rust 1.82
con los bloques `unsafe extern`, donde cada función se marca una a una como segura o
insegura. Impone al llamante escribir un comentario `// SAFETY:` que justifique la
llamada, y avisa de que **nadie verifica** que la firma declarada en Rust coincida
con la definición real.

Y hay **un curso entero adicional** sobre el tema, con precondiciones de seguridad y
cómo determinarlas, la noción de *soundness* con su demostración, el ciclo de vida
de la memoria con `MaybeUninit`, `Pin`/`Unpin`/`PhantomPinned` sobre un búfer
autorreferencial, y FFI separando representaciones distintas de semánticas distintas.

:::caution[Macros: aquí no]
El subcapítulo de macros **no está cubierto**. El curso dice literal que *«The
course does not cover defining macros»*. Para eso, el libro.
:::

### Cap. 21 — Final Project: Building a Multithreaded Web Server

**Segmentos:** [Threads](https://google.github.io/comprehensive-rust/concurrency/threads.html) ·
[Channels](https://google.github.io/comprehensive-rust/concurrency/channels.html) ·
[Shared State](https://google.github.io/comprehensive-rust/concurrency/shared-state.html) ·
[Broadcast Chat Application](https://google.github.io/comprehensive-rust/concurrency/async-exercises/chat-app.html)

**Correspondencia por técnica, no por proyecto.** No hay equivalente del servidor
web del libro, que es deliberadamente síncrono y sin dependencias externas. Lo que
el curso ofrece en su lugar es el mismo problema resuelto con el ecosistema real:
un chat de difusión con `tokio`, WebSockets y canales de *broadcast*, apoyado en
`select!`. Es más parecido a una tarea laboral y menos a un ejercicio didáctico —
las dos cosas tienen su valor, y son distintas.

## Apéndices

| Apéndice | Cobertura en el curso | Qué añade, o qué falta |
| --- | --- | --- |
| **A** — Keywords | Sin equivalente | El curso tiene un [Glosario](https://google.github.io/comprehensive-rust/glossary.html), que es otra cosa: define términos, no palabras reservadas. Útil igualmente — el libro no tiene ninguno. |
| **B** — Operators and Symbols | Parcial | El apéndice es una tabla; el curso enseña el mecanismo de debajo: la sobrecarga se implementa con traits de `std::ops`, por qué `Output` es un tipo asociado, y la recomendación de implementar el operador también para `&T` para no clonar. No cubre el resto de símbolos no operadores. |
| **C** — Derivable Traits | Buena | El apéndice cataloga qué se puede derivar; el curso añade **cuándo conviene**, una página por trait con criterios de diseño de API, e incluye `Display`, `TryFrom`/`TryInto` y `Serialize`/`Deserialize`, que **no son derivables de serie** y por tanto no están en el apéndice. |
| **D** — Useful Development Tools | Parcial | Más detalle operativo en lints y documentación, más un directorio de material externo que el libro no ofrece. No cubre `rustfmt`, `rustfix` ni la integración con rust-analyzer. |
| **E** — Editions | Comprimida pero buena | Una diapositiva con el dato actualizado y el argumento central bien puesto: el compilador mezcla ediciones distintas en un mismo binario, así que adoptar una es decisión de cada crate. No entra en la migración asistida. |
| **F** — Translations | Equivalente estructural | Lista las traducciones **del curso**, no las del libro. Relevante aquí: es donde consta que el español figura como completa, lo que [ya sabemos que induce a error](/LibroRustAprender/comprehensive-rust/#la-versión-en-español-por-qué-no-es-la-fuente-canónica). |
| **G** — Nightly Rust | Comprimida | Ciclo de seis semanas, tres canales y `rustup` como la pieza práctica. No cubre el proceso de RFC ni las *feature flags*. |

## Cómo se leyó este mapa

Las correspondencias las produjeron agentes que descargaron las páginas reales del
curso y del libro y las compararon una por una; después, un verificador
independiente comprobó que **ninguna ruta citada estuviera inventada**,
contrastándolas contra el `SUMMARY.md` descargado. Las que aparecen aquí existen
todas en el índice real del curso.

Donde una fila dice *«el libro no menciona X»*, es porque se descargó el capítulo
correspondiente del libro y se comprobó. Donde no se pudo comprobar, la fila lo dice
o no se hace la afirmación.
