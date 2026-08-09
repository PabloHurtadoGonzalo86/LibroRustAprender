---
title: Día 2 — Patrones, traits, genéricos y la biblioteca estándar
description: "El segundo día de Rust Fundamentals: emparejamiento de patrones, métodos y traits, genéricos con despacho estático y dinámico, cierres y los tipos y traits de la biblioteca estándar."
sidebar:
  order: 5
---

El segundo día de *Rust Fundamentals* cubre seis segmentos: patrones, métodos y
traits, y genéricos por la mañana; cierres y los dos bloques de biblioteca
estándar por la tarde. Se solapa sobre todo con los **Capítulos 6, 8, 10 y 13**
del libro oficial, y adelanta material que este no toca hasta el 18 y el 19.

El curso declara sus tiempos: 50 minutos para `Pattern Matching`, 45 para `Methods
and Traits` y 50 para `Generics`, y con las pausas "this session should take about
2 hours and 50 minutes" ([Welcome to Day
2](https://google.github.io/comprehensive-rust/welcome-day-2.html)); la tarde son
30 minutos de `Closures` más una hora de cada bloque de biblioteca estándar
([Welcome
Back](https://google.github.io/comprehensive-rust/welcome-day-2-afternoon.html)).
La correspondencia detallada está en el
[mapa](/LibroRustAprender/comprehensive-rust/mapa/); aquí interesa qué merece el
tiempo de Pablo y qué no.

## Resumen

| Segmento | Qué cubre | Capítulo del libro equivalente |
| --- | --- | --- |
| [Pattern Matching](https://google.github.io/comprehensive-rust/pattern-matching.html) | Patrones irrefutables, `match`, desestructurado de structs y enums, `if let` / `while let` / `let else` | Capítulo 6, más el 19 |
| [Methods and Traits](https://google.github.io/comprehensive-rust/methods-and-traits.html) | Receptores (`self`, `&self`, `&mut self`), traits, supertraits, tipos asociados, `derive` | Capítulo 5 (métodos) y 10 |
| [Generics](https://google.github.io/comprehensive-rust/generics.html) | Funciones genéricas, *trait bounds*, tipos y traits genéricos, `impl Trait`, `dyn Trait` | Capítulo 10, más el 18 |
| [Closures](https://google.github.io/comprehensive-rust/closures.html) | Sintaxis, captura, `Fn` / `FnMut` / `FnOnce` | Capítulo 13 |
| [Standard Library Types](https://google.github.io/comprehensive-rust/std-types.html) | `core`/`alloc`/`std`, documentación, `Option`, `Result`, `String`, `Vec`, `HashMap` | Capítulo 8, más partes del 6 y del 9 |
| [Standard Library Traits](https://google.github.io/comprehensive-rust/std-traits.html) | Comparación, operadores, `From`/`Into`, `as`, `Read`/`Write`, `Default` | Sin equivalente único: el libro los reparte entre el 10, el 12 y sus apéndices |

## Mañana

### Pattern Matching

El segmento con mejor relación entre tiempo invertido y concepto ganado de todo
el día. Su primera página, [Irrefutable
Patterns](https://google.github.io/comprehensive-rust/pattern-matching/infallible.html),
introduce el desestructurado de tuplas y arrays y cierra nombrando el concepto:
"All of the demonstrated patterns are *irrefutable*, meaning that they will
always match the value on the right hand side". Conviene ser exacto: **nombra** el
término desde el primer `let`, pero no define ahí su contrario. El valor está en
el orden — el vocabulario aparece cuando el alumno ve su primer patrón, no doce
capítulos después, que es donde lo coloca el libro (Capítulo 19).

[Matching
Values](https://google.github.io/comprehensive-rust/pattern-matching/match.html)
trae la distinción más útil del segmento, y una que el libro no plantea con esta
nitidez: guarda de `match` frente a `if` dentro del brazo.

> "Match guards are different from `if` expressions after the `=>`. An `if`
> expression is evaluated after the match arm is selected. Failing the `if`
> condition inside of that block won't result in other arms of the original
> `match` expression being considered."

Dicho en español: la guarda participa en la selección del brazo, así que si falla
el `match` sigue probando; el `if` de dentro se evalúa con el brazo ya elegido, y
si falla no hay vuelta atrás. La misma página avisa de un error clásico: usar el
nombre de una variable existente como condición no compara con su valor — se
interpreta como patrón de nombre de variable y crea una nueva que la ensombrece.

El desestructurado de
[structs](https://google.github.io/comprehensive-rust/pattern-matching/destructuring-structs.html)
y
[enums](https://google.github.io/comprehensive-rust/pattern-matching/destructuring-enums.html)
no añade nada que el Capítulo 6 no dé, y [Let Control
Flow](https://google.github.io/comprehensive-rust/pattern-matching/let-control-flow.html)
es solo un índice; el contenido está en sus tres subpáginas:

- [`if let`](https://google.github.io/comprehensive-rust/pattern-matching/let-control-flow/if-let.html)
  — "Unlike `match`, `if let` does not have to cover all branches", y también
  "Unlike `match`, `if let` does not support guard clauses for pattern matching".
  Las dos caras de la misma moneda, juntas.
- [`while let`](https://google.github.io/comprehensive-rust/pattern-matching/let-control-flow/while-let.html)
  — azúcar sintáctico sobre un bucle infinito con `break`; a diferencia de `if
  let`, no se puede evaluar como valor.
- [`let else`](https://google.github.io/comprehensive-rust/pattern-matching/let-control-flow/let-else.html)
  — la regla que hay que memorizar: "The 'else' case must diverge (`return`,
  `break`, or panic - anything but falling off the end of the block)". No es un
  capricho: si esa rama pudiera terminar normalmente, el binding de la izquierda
  quedaría sin definir en el resto del bloque.

### Methods and Traits

Mitad repaso, mitad material que el libro reparte muy tarde.
[Methods](https://google.github.io/comprehensive-rust/methods-and-traits/methods.html)
pone los cinco receptores en una tabla: `&self` (referencia compartida, el objeto
se puede seguir usando), `&mut self` (referencia única y mutable, ídem), `self`
(toma la propiedad y la mueve fuera del llamante), `mut self` (igual, pero el
método puede mutar) y sin receptor, que "becomes a static method on the struct".

[Traits](https://google.github.io/comprehensive-rust/methods-and-traits/traits.html)
e [Implementing
Traits](https://google.github.io/comprehensive-rust/methods-and-traits/traits/implementing.html)
equivalen al Capítulo 10. Las dos que sí aportan son estas:

**[Supertraits](https://google.github.io/comprehensive-rust/methods-and-traits/traits/supertraits.html)**
— "A trait can require that types implementing it also implement other traits,
called *supertraits*". Y acto seguido el aviso que da valor a la página:

> "This is sometimes called 'trait inheritance' but students should not expect
> this to behave like OO inheritance. It just specifies an additional requirement
> on implementations of a trait."

**[Associated
Types](https://google.github.io/comprehensive-rust/methods-and-traits/traits/associated-types.html)**
— "placeholder types that are supplied by the trait implementation", con el
criterio que resuelve cuándo usar un tipo asociado y cuándo un parámetro genérico:
"The key observation is that the implementer, not the caller, chooses this type".
Los llama también *output types*, y aparecen en los traits de aritmética y de
iteración de la biblioteca estándar. Cierra el segmento
[Deriving](https://google.github.io/comprehensive-rust/methods-and-traits/deriving.html),
que presenta `#[derive(...)]` como el atajo para "traits that have a common
boilerplate implementation that is correct for most cases".

### Generics

El segmento donde el curso más se separa del libro, por dónde coloca el material
más que por lo que dice. [Generic
Functions](https://google.github.io/comprehensive-rust/generics/generic-functions.html)
explica la monomorfización sin rodeos —"Generic code is turned into non-generic
code based on the call sites. This is a zero-cost abstraction"— y enseña las
versiones monomorfizadas de una función de ejemplo. [Trait
Bounds](https://google.github.io/comprehensive-rust/generics/trait-bounds.html)
añade `T: Trait`, la combinación con `+` y las cláusulas `where`, que descargan la
firma y admiten a su izquierda expresiones como `Option<T>`.

[Generic
Traits](https://google.github.io/comprehensive-rust/generics/generic-traits.html)
cierra el círculo abierto en los tipos asociados: los parámetros de un trait
genérico son tipos de *entrada*, elegidos por quien llama, frente a los tipos
asociados, de *salida* y elegidos por quien implementa. La misma dicotomía
reaparece por la tarde en `std::ops`.

[`impl Trait`](https://google.github.io/comprehensive-rust/generics/impl-trait.html)
deja claro que la sintaxis significa dos cosas según su posición. Como argumento,
"for a parameter, `impl Trait` is like an anonymous generic parameter with a trait
bound". Como retorno, el tipo concreto existe pero no se nombra y lo elige la
función, no el llamante: "a function returning `impl Foo` picks the concrete type
it returns, without writing it out in the source", frente a un retorno genérico
como `collect<B>() -> B`, que el llamante fija con una anotación o *turbofish*.

[`dyn Trait`](https://google.github.io/comprehensive-rust/generics/dyn-trait.html)
justifica leer el segmento aunque el Capítulo 10 ya se sepa, porque explica el
despacho dinámico **al lado** de los genéricos y no dieciocho capítulos después.
Un `&dyn Pet` es "a pair of two pointers: One pointer points to the concrete
object that implements `Pet`, and the other points to the vtable for the trait
implementation for that type", y al llamar "the compiler looks up the function
pointer for `talk` in the vtable". Es *type-erased* y necesita indirección: una
referencia, o un puntero inteligente como `Box`.

:::caution[Una expectativa que estas páginas no cumplen]
Comprobado descargándolas el 9 de agosto de 2026: ni `dyn Trait` ni Generic
Functions mencionan el tamaño del binario o el *code bloat* de la monomorfización,
ni comparan el rendimiento del despacho estático con el dinámico. Explican el
mecanismo —vtable, puntero doble, borrado de tipo— pero **no** el criterio de
coste para elegir. Esa comparación hay que buscarla en la documentación oficial;
dicho aquí para no atribuirle al curso algo que no dice.
:::

## Tarde

### Closures

Media hora, tres páginas, y una vale por las tres.
[Capturing](https://google.github.io/comprehensive-rust/closures/capturing.html)
da la regla completa de captura, que el Capítulo 13 trata con menos sistema: por
defecto por referencia; si el cierre muta, por referencia mutable; `move` fuerza
el movimiento. El principio que lo unifica: cada variable se captura "by the least
demanding form of access they can (by shared reference if possible, then exclusive
reference, then by move)". [Closure
Traits](https://google.github.io/comprehensive-rust/closures/traits.html) es la
mejor página del segmento: define los tres traits por lo que hacen con lo
capturado — `Fn` "neither consumes nor mutates captured values", `FnMut` "might
mutate captured values", `FnOnce` "you may only call it once. Doing so consumes
the closure and any values captured by move" — y fija el subtipado: "`FnMut` is a
subtype of `FnOnce`. `Fn` is a subtype of `FnMut` and `FnOnce`". De ahí sale una
regla de diseño de API que casi nadie enuncia: al **aceptar** un cierre, "you
should take `FnOnce` if you can (i.e. you call it once), or `FnMut` else, and last
`Fn`". Al **tener** un cierre la jerarquía se invierte, y `Fn` es el más flexible.

### Standard Library Types

Equivalente al Capítulo 8, con una página de encuadre que el libro no tiene:
[Standard Library](https://google.github.io/comprehensive-rust/std-types/std.html)
presenta la estratificación en tres capas. `core` incluye "the most basic types
and functions that don't depend on `libc`, allocator or even the presence of an
operating system"; `alloc`, "types that require a global heap allocator, such as
`Vec`, `Box` and `Arc`"; y `std` es la biblioteca completa. De ahí la consecuencia
práctica: "Embedded Rust applications typically only use `core`, and sometimes
`alloc`". La página no habla de `no_std` ni del preludio.

[Documentation](https://google.github.io/comprehensive-rust/std-types/docs.html)
cubre `///`, `//!` y la publicación automática en [`docs.rs`](https://docs.rs);
no trata los *doc tests*. De los tipos concretos, aportan algo dos:

- [`Vec`](https://google.github.io/comprehensive-rust/std-types/vec.html) — "the
  standard resizable heap-allocated buffer", con el dato que explica media
  documentación de Rust: implementa `Deref<Target = [T]>`, y por eso se pueden
  llamar métodos de slice sobre un vector. Indexar entra en pánico fuera de rango;
  `get` devuelve un `Option`.
- [`String`](https://google.github.io/comprehensive-rust/std-types/string.html) —
  la misma idea al otro lado: implementa `Deref<Target = str>`, lo que "mostly
  explains the structure of the sidebar in the documentation". Más la distinción
  de siempre: `len()` devuelve bytes, "which can be different from its length in
  characters", frente a `chars()`; y ni un `char` es lo que una persona llama
  carácter, por los *grapheme clusters*.

[`Option`](https://google.github.io/comprehensive-rust/std-types/option.html),
[`Result`](https://google.github.io/comprehensive-rust/std-types/result.html) y
[`HashMap`](https://google.github.io/comprehensive-rust/std-types/hashmap.html) no
superan a los Capítulos 6, 8 y 9.

### Standard Library Traits

Segmento irregular: dos páginas muy rentables y el resto prescindible si el
Capítulo 10 está asentado. La primera,
**[Casting](https://google.github.io/comprehensive-rust/std-traits/casting.html)**,
es la más valiosa del día en cuanto a hábitos. Parte de que "Rust has no
*implicit* type conversions, but does support explicit casts with `as`", y acto
seguido desmonta la confianza en ese operador:

> "`as` is a relatively sharp tool that is easy to use incorrectly, and can be a
> source of subtle bugs as future maintenance work changes the types that are
> used or the ranges of values in types."

Lo compara con un `static_cast` de C++, desaconseja usarlo cuando puede haber
pérdida de datos —"or at least deserves an explanatory comment"— y lo reserva para
la truncación intencionada. Cierra la recomendación: `From` o `Into` cuando la
conversión es infalible, "to confirm that the cast is in fact infallible", y
`TryFrom` o `TryInto` cuando puede fallar.

**[Operators](https://google.github.io/comprehensive-rust/std-traits/operators.html)**
aporta dos detalles que rara vez se cuentan juntos: como `Add::add` consume
`self`, si el tipo no es `Copy` conviene sobrecargar el operador también para
`&T`; y `!` no convierte a `bool` como en la familia C, sino que invierte los bits
en los enteros (`!5 == -6`).

Del resto:
[Comparisons](https://google.github.io/comprehensive-rust/std-traits/comparisons.html)
deja escrito que "`Eq` is a full equivalence relation (reflexive, symmetric, and
transitive) and implies `PartialEq`", y que "it's common to derive these traits,
but uncommon to implement them"; [`From` and
`Into`](https://google.github.io/comprehensive-rust/std-traits/from-and-into.html),
que "unlike `as`, these traits correspond to lossless, infallible conversions" —
implementa `From` y obtienes `Into` gratis, acepta `Into` en los argumentos;
[`Read` and
`Write`](https://google.github.io/comprehensive-rust/std-traits/read-and-write.html)
abstrae sobre fuentes y sumideros de `u8`, el camino directo a hacer testable el
código de E/S; y
[`Default`](https://google.github.io/comprehensive-rust/std-traits/default.html),
el trait, su `derive` y la sintaxis `..Default::default()`.

## Los ejercicios de este día

:::danger[Cómo se leen aquí los ejercicios del curso]
Los ejercicios de Comprehensive Rust publican su solución **a un clic**: la página
de solución es literalmente la siguiente en la navegación — comprobado en
Expression Evaluation y en Counter, cuyo enlace "Next chapter" apunta a
`solution.html`. Por eso aquí se leen como **"qué tipo de problema plantea este
tema"**, nunca como el ejercicio del capítulo. El ejercicio del capítulo lo define
un contrato Gherkin aprobado por Pablo y lo implementa Pablo — ver [los límites
del método](/LibroRustAprender/metodo/limites/).
:::

| Ejercicio | Qué plantea |
| --- | --- |
| [Expression Evaluation](https://google.github.io/comprehensive-rust/pattern-matching/exercise.html) | Un evaluador recursivo de expresiones aritméticas en un crate de biblioteca, con literales y operaciones sobre dos subexpresiones. Sugiere usar `todo!()` e ir aprobando los tests de uno en uno, con `#[ignore]` para los que aún no tocan. |
| [Generic Logger](https://google.github.io/comprehensive-rust/methods-and-traits/exercise.html) | "Your task is to write a `VerbosityFilter` type that will ignore messages above a maximum verbosity". El patrón de fondo: un struct que envuelve una implementación de un trait e implementa ese mismo trait, añadiendo comportamiento. |
| [Generic `min`](https://google.github.io/comprehensive-rust/generics/exercise.html) | "Implement a generic `min` function that determines the minimum of two values, using the `Ord` trait", con tests sobre enteros, caracteres y cadenas. |
| [Log Filter](https://google.github.io/comprehensive-rust/closures/exercise.html) | Continuación del anterior: un `Filter` que usa un cierre como predicado y reenvía al logger interno solo los mensajes que lo pasan. |
| [Counter](https://google.github.io/comprehensive-rust/std-types/exercise.html) | Hacer genérica una estructura fijada a `u32`. Extra opcional: usar `entry` para reducir a la mitad las búsquedas en el mapa. |
| [ROT13](https://google.github.io/comprehensive-rust/std-traits/exercise.html) | Implementar `Read` para un decodificador, rotando solo caracteres ASCII alfabéticos "to ensure the result is still valid UTF-8". Cierra con una pregunta conceptual sobre encadenar dos decodificadores. |

El par encadenado *Generic Logger* → *Log Filter* sirve como lectura de diseño:
enseña qué forma tiene un problema resuelto con traits, genéricos y cierres.

## Qué leer de aquí, y cuándo

**Vale la pena, y bastante:**

| Página | Por qué |
| --- | --- |
| [Matching Values](https://google.github.io/comprehensive-rust/pattern-matching/match.html) y [`let else`](https://google.github.io/comprehensive-rust/pattern-matching/let-control-flow/let-else.html) | Guarda contra `if` en el brazo, y la regla de divergencia. Diez minutos que se amortizan en el primer `match` no trivial. |
| [`dyn Trait`](https://google.github.io/comprehensive-rust/generics/dyn-trait.html) | El puntero doble y la vtable, junto a los genéricos en vez de en el Capítulo 18. Con la salvedad de arriba: cuenta el mecanismo, no el coste. |
| [Closure Traits](https://google.github.io/comprehensive-rust/closures/traits.html) | La jerarquía `Fn`/`FnMut`/`FnOnce`, y qué aceptar al diseñar una API. |
| [Casting](https://google.github.io/comprehensive-rust/std-traits/casting.html) | El mejor argumento breve contra usar `as` por costumbre, alineado con el estándar del repositorio de no ocultar conversiones. |
| [Associated Types](https://google.github.io/comprehensive-rust/methods-and-traits/traits/associated-types.html) y [Generic Traits](https://google.github.io/comprehensive-rust/generics/generic-traits.html) | Leídas seguidas son una sola idea: entrada frente a salida, llamante frente a implementador. |

**Se puede saltar, porque el libro lo cubre igual o mejor:** el desestructurado de
structs y enums, y
[Traits](https://google.github.io/comprehensive-rust/methods-and-traits/traits.html)
e [Implementing
Traits](https://google.github.io/comprehensive-rust/methods-and-traits/traits/implementing.html)
(Capítulos 6 y 10);
[`Option`](https://google.github.io/comprehensive-rust/std-types/option.html),
[`Result`](https://google.github.io/comprehensive-rust/std-types/result.html) y
[`HashMap`](https://google.github.io/comprehensive-rust/std-types/hashmap.html)
(Capítulos 8 y 9); y
[Comparisons](https://google.github.io/comprehensive-rust/std-traits/comparisons.html)
y [`Default`](https://google.github.io/comprehensive-rust/std-traits/default.html),
referencia útil pero no material de estudio.

:::tip[Momento de leerlo]
Este día se lee **después** del Capítulo 6 y **antes** de atacar el Capítulo 10.
`dyn Trait`, tipos asociados y traits genéricos son lo que hace comprensible el
Capítulo 10 en la primera pasada en vez de en la tercera, y leerlos aquí evita
tener que volver desde el Capítulo 18.
:::

Sigue por el [Día 3](/LibroRustAprender/comprehensive-rust/dia-3/), o vuelve al
[Día 1](/LibroRustAprender/comprehensive-rust/dia-1/). El inventario de huecos que
este día tapa está en [lo que el libro no
da](/LibroRustAprender/comprehensive-rust/lo-que-el-libro-no-da/); la teoría de
cada capítulo, en [capítulos](/LibroRustAprender/capitulos/); los bloques
avanzados, en
[profundizaciones](/LibroRustAprender/comprehensive-rust/profundizaciones/); y las
licencias de la fuente, en
[Comprehensive Rust](/LibroRustAprender/comprehensive-rust/).
