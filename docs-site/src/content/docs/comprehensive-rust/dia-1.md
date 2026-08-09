---
title: "Día 1 — Fundamentos: tipos, valores y control de flujo"
description: "El primer día de Rust Fundamentals del curso de Google: sintaxis básica, inferencia de tipos, control de flujo, tuplas y arrays, referencias y tipos definidos por el usuario."
sidebar:
  order: 4
---

El primer día de *Rust Fundamentals* cubre el terreno que en el libro oficial ocupan los
**Capítulos 3, 4 y 5**: variables y tipos escalares, control de flujo, tipos compuestos,
referencias y préstamos, `struct` y `enum`. El
[mapa capítulo a capítulo](/LibroRustAprender/comprehensive-rust/mapa/) da la
correspondencia completa; aquí se baja al detalle de cada segmento y, sobre todo, a **qué
aporta frente al libro**.

El curso declara su duración: unas dos horas y diez minutos la
[mañana](https://google.github.io/comprehensive-rust/welcome-day-1.html) y dos y tres
cuartos la
[tarde](https://google.github.io/comprehensive-rust/welcome-day-1-afternoon.html), con
descansos. Son tiempos de clase presencial: cada página es una diapositiva con notas, y
leída a solas se recorre en bastante menos.

## Resumen de los seis segmentos

| Segmento | Qué cubre | Capítulo del libro equivalente |
| --- | --- | --- |
| [Hello, World](https://google.github.io/comprehensive-rust/hello-world.html) | Qué es Rust, para qué sirve, el Playground | Capítulo 1 (y el prefacio) |
| [Types and Values](https://google.github.io/comprehensive-rust/types-and-values.html) | `let`, tipos escalares, aritmética, inferencia | Capítulo 3.1 y 3.2 |
| [Control Flow Basics](https://google.github.io/comprehensive-rust/control-flow-basics.html) | Bloques, `if`, `match`, bucles, funciones, macros | Capítulo 3.3 y 3.5 (más `match`, que el libro deja al 6.2) |
| [Tuples and Arrays](https://google.github.io/comprehensive-rust/tuples-and-arrays.html) | Arrays, tuplas, iteración, desestructuración | Capítulo 3.2 (tipos compuestos), y algo del capítulo de patrones |
| [References](https://google.github.io/comprehensive-rust/references.html) | `&T`, `&mut T`, slices, cadenas, validez | Capítulo 4 completo |
| [User-Defined Types](https://google.github.io/comprehensive-rust/user-defined-types.html) | `struct`, `enum`, alias, `const`, `static` | Capítulos 5 y 6.1 (más `static`, que el libro deja al 20.1) |

## Mañana

### Hello, World

[What is Rust?](https://google.github.io/comprehensive-rust/hello-world/what-is-rust.html)
lo sitúa como *«a statically compiled language in a similar role as C++»*, con versión
1.0 en 2015, y subraya el rasgo que condiciona todo lo demás: *«no runtime or garbage
collection»*.
[Benefits of Rust](https://google.github.io/comprehensive-rust/hello-world/benefits.html)
es una lista en tres bloques —seguridad de memoria en compilación, ausencia de
comportamiento indefinido en ejecución, características modernas— con entradas tan
concretas como *«No forgotten locked mutexes»* o *«No iterator invalidation»*. Y
[Playground](https://google.github.io/comprehensive-rust/hello-world/playground.html)
presenta el entorno web en el que corren todos los ejemplos del curso, con los perfiles
*Debug* y *Release* que harán falta luego para el desbordamiento aritmético.

**Qué aporta frente al libro:** poco, y conviene decirlo. El Capítulo 1 hace lo mismo y
además instala la cadena de herramientas de verdad. Solo merece un vistazo *Benefits*,
como checklist de qué garantías se compran al pagar el precio del borrow checker.

### Types and Values

[Hello, World](https://google.github.io/comprehensive-rust/types-and-values/hello-world.html)
introduce `fn`, `main` y `println!`, con la primera idea de peso: `println` es macro
porque *«it needs to handle an arbitrary number of arguments based on the format string,
which can't be done with a regular function»*.
[Variables](https://google.github.io/comprehensive-rust/types-and-values/variables.html)
cubre `let`, la inmutabilidad por defecto y `mut`, y
[Values](https://google.github.io/comprehensive-rust/types-and-values/values.html)
tabula tipos y literales: enteros con y sin signo, `f32`/`f64`, `bool` y `char`, del que
dice que *«char is 32 bits wide»*.
[Arithmetic](https://google.github.io/comprehensive-rust/types-and-values/arithmetic.html)
llega al desbordamiento: en Rust está definido, *«panics (checked) in a debug build and
wraps in a release build»*, y existen las familias `saturating`, `overflowing` y
`carrying` para elegir explícitamente. Añade un detalle que se olvida fácil: el
compilador detecta el desbordamiento de expresiones constantes.

Y luego está
[Type Inference](https://google.github.io/comprehensive-rust/types-and-values/inference.html),
la página por la que vale la pena venir a este segmento. La formula como mecanismo, no
como magia: *«Rust will look at how the variable is used to determine the type»*. De ahí
salen dos cosas. Primera: cuando nada restringe un literal entero, el tipo por defecto
es `i32`, y `f64` para los de coma flotante. Segunda —y esto ahorra media hora la
primera vez que pasa— el estado «todavía no decidido» tiene nombre en los mensajes del
compilador, y es el `{integer}` que aparece en errores como *«no implementation for
`{float} == {integer}`»*. Y cierra el malentendido más común: las variables sin anotación
*«are not of some sort of dynamic "any type" that can hold any data»*.

**Qué aporta frente al libro:** la página de inferencia, y básicamente solo esa. La
tabla de tipos y el desbordamiento están en el Capítulo 3.2 con más texto alrededor; la
aportación real es el encuadre de `{integer}` como marcador de un tipo aún sin resolver.

### Control Flow Basics

El segmento más largo de la mañana, y el que más se separa del libro.
[Blocks and Scopes](https://google.github.io/comprehensive-rust/control-flow-basics/blocks-and-scopes.html)
enuncia la regla que gobierna media sintaxis del lenguaje: *«The final expression of a
block determines the value and type of the whole block»*, y su contrapartida, *«If the
last expression ends with `;`, then the resulting value and type is `()`»*. El libro
dice lo mismo en el Capítulo 3.3, pero desde la función hacia fuera (*«If you add a
semicolon to the end of an expression, you turn it into a statement»*); el curso lo dice
desde el **bloque** hacia dentro, que es el nivel correcto, porque explica de golpe el
`if` como expresión, el `match` como expresión, el cuerpo de la función y el bloque
suelto.

[`if`](https://google.github.io/comprehensive-rust/control-flow-basics/if.html) saca la
consecuencia inmediata: *«both of its branch blocks must have the same type»*.
[`match`](https://google.github.io/comprehensive-rust/control-flow-basics/match.html)
llega aquí, en el día 1, y no en el capítulo de enums: exhaustividad, `_` como caso por
defecto, evaluación de arriba abajo sin *fall-through*, y `match` como expresión que
devuelve valor. Evita a propósito los *match guards*, porque *«talking about match guards
requires explaining about pattern matching, which we're trying to avoid on this slide»*.

Los bucles se reparten entre
[Loops](https://google.github.io/comprehensive-rust/control-flow-basics/loops.html),
[`for`](https://google.github.io/comprehensive-rust/control-flow-basics/loops/for.html)
(rangos `1..5` y `1..=5`) y
[`loop`](https://google.github.io/comprehensive-rust/control-flow-basics/loops/loop.html)
(*«loops forever, until a break»*).
[`break` and `continue`](https://google.github.io/comprehensive-rust/control-flow-basics/break-continue.html)
añade una observación que el libro no formula así: `loop` es el único bucle que puede
devolver un valor no trivial, porque solo puede terminar en un `break` —`while` y `for`
también terminan cuando falla la condición, y no tienen un valor sensato que devolver. Y
[Labels](https://google.github.io/comprehensive-rust/control-flow-basics/break-continue/labels.html)
contiene la única diferencia dura del segmento: el Capítulo 3.5 del libro presenta las
etiquetas exclusivamente como *loop labels* (*«You can optionally specify a loop label
on a loop»*), mientras que el curso dice que *«Labeled break also works on arbitrary
blocks»* — se etiqueta un bloque cualquiera y se sale de él con `break`, sin ningún
bucle de por medio.

[Functions](https://google.github.io/comprehensive-rust/control-flow-basics/functions.html)
y [Macros](https://google.github.io/comprehensive-rust/control-flow-basics/macros.html)
hay que leerlas juntas, porque la segunda existe por lo que dice la primera. `Functions`
afirma tres ausencias del lenguaje: *«Overloading is not supported – each function has a
single implementation»*, número fijo de parámetros, y *«Default arguments are not
supported»*. Y remata: *«Macros can be used to support variadic functions»*. `Macros`
recoge el testigo: se expanden a Rust durante la compilación, admiten un número variable
de argumentos y se marcan con `!`. Enumera `println!`, `format!`, `dbg!` y `todo!`, y
avisa de que a qué se expanden *«is not especially critical»* para el alumno.

:::note[Qué aporta frente al libro: el segmento más rentable del día]
Tres cosas concretas: el bloque-como-expresión formulado desde el bloque; las etiquetas
sobre bloques arbitrarios; y la tríada «sin sobrecarga, sin argumentos por defecto, sin
variádicas → por eso hay macros», que no aparece en ninguna de las páginas del libro
comprobadas en esta sesión. La tercera importa más de lo que parece: quien viene de C++,
Java o Python echa de menos la sobrecarga y concluye que Rust es limitado, cuando la
compensación está en la página siguiente. `println!` no lleva `!` por capricho de
sintaxis. Y `match` llega cuatro capítulos antes que en el libro, lo cual cambia el
orden en que se puede pensar el lenguaje.
:::

## Tarde

### Tuples and Arrays

[Arrays](https://google.github.io/comprehensive-rust/tuples-and-arrays/arrays.html)
insiste en lo que más cuesta interiorizar: *«the length of the array is part of its
type, which means that `[u8; 3]` and `[u8; 4]` are considered two different types»*.
Añade la sintaxis de repetición (`[0; 1024]`) y un detalle de impresión: los arrays solo
implementan la salida de depuración, así que hay que usar `{:?}`.
[Tuples](https://google.github.io/comprehensive-rust/tuples-and-arrays/tuples.html)
agrupa valores de tipos distintos, se accede por índice (`t.0`, `t.1`) y define la tupla
vacía como *«the "unit type" and signifies absence of a return value, akin to `void`»*.
De ahí sale la asimetría que anota
[Array Iteration](https://google.github.io/comprehensive-rust/tuples-and-arrays/iteration.html):
*«The `for` statement supports iterating over arrays (but not tuples)»*, vía un trait
`IntoIterator` aún sin explicar — los elementos de una tupla no comparten tipo.

[Patterns and Destructuring](https://google.github.io/comprehensive-rust/tuples-and-arrays/destructuring.html)
introduce ya aquí el vocabulario de patrones: los de un `let` son *«irrefutable»*, es
decir, *«the compiler can statically verify that the value on the right of `=` has the
same structure as the pattern»*. Y de ahí sale la frase que reordena la intuición: *«A
variable name is an irrefutable pattern that always matches any value»* — declarar una
variable normal ya era encajar un patrón.

**Qué aporta frente al libro:** el par refutable/irrefutable en el día 1, mucho antes de
donde el libro sitúa su capítulo de patrones. No es información nueva, es información
**antes**, y eso cambia cómo se lee lo que viene después. Lo demás está en el Capítulo 3.2.

### References

[Shared References](https://google.github.io/comprehensive-rust/references/shared.html)
define la referencia como acceso sin propiedad —*«also called "borrowing"»*—, explica
`*` como desreferencia, recuerda que en Rust no hay operador `->` porque las llamadas a
métodos desreferencian solas, y marca el límite: *«A shared reference does not allow
modifying the value it refers to, even if that value was mutable»*.

La mejor decisión pedagógica del segmento está en el título de la página siguiente: se
llama
[**Exclusive** References](https://google.github.io/comprehensive-rust/references/exclusive.html),
no *mutable references*. Abre con *«Exclusive references, also known as mutable
references»* y define la propiedad por el acceso, no por la escritura: solo esa
referencia puede acceder al valor, y no coexiste con ninguna otra, ni compartida ni
exclusiva.

:::tip[El renombrado no es cosmético]
Llamar a `&mut T` *referencia mutable* induce un error concreto: hace pensar que la regla
del borrow checker va de *escribir*. No va de eso, va de **acceso exclusivo** — por eso
es ilegal tener a la vez una `&mut` y una `&`, aunque nadie escriba nada por ninguna de
las dos. Con el nombre «referencia exclusiva» el error del compilador deja de parecer
arbitrario: no prohíbe mutar, protege la exclusividad. Merece la pena adoptar el término
al razonar, aunque el código siga diciendo `mut`.
:::

[Slices](https://google.github.io/comprehensive-rust/references/slices.html) da la
definición útil —*«A slice gives you a view into a larger collection»*, *«Slices always
borrow from another object»*— más la observación de tipos que hace encajar el concepto:
`&[i32]` *«no longer mentions the array length»*, y por eso una misma función sirve para
arrays de tamaños distintos. Un slice, eso sí, no se puede hacer crecer: no conoce el
buffer completo.
[Strings](https://google.github.io/comprehensive-rust/references/strings.html) aplica lo
anterior al texto con dos analogías que se recuerdan bien: `&str` es *«a slice of UTF-8
encoded bytes, similar to `&[u8]`»* y `String` es *«an owned buffer of UTF-8 encoded
bytes, similar to `Vec<T>`»*.
[Reference Validity](https://google.github.io/comprehensive-rust/references/dangling.html)
cierra con las dos garantías, sin entrar en el mecanismo: las referencias nunca son
`null`, y *«references can't outlive the data they point to»*. Los tiempos de vida
explícitos quedan anunciados para el día 3.

**Qué aporta frente al libro:** el nombre «referencia exclusiva» y las dos analogías
`&str`/`&[u8]` y `String`/`Vec<T>`. Aquí, en cambio, el libro es mejor en una cosa: su
Capítulo 4 dedica páginas enteras a *ownership*, a `move` y a por qué existen esas
reglas, mientras que este segmento entra directo a las referencias.

### User-Defined Types

[Named Structs](https://google.github.io/comprehensive-rust/user-defined-types/named-structs.html)
cubre lo esperable: abreviatura de inicialización de campos, sintaxis de actualización
en el apartado *More to Explore*, y estructuras de tamaño cero.
[Tuple Structs](https://google.github.io/comprehensive-rust/user-defined-types/tuple-structs.html)
va a lo que de verdad importa de ellas, los *newtypes*: *«This is often used for
single-field wrappers (called newtypes)»*, con el ejemplo de envolver un número para
dejar constancia de sus unidades —`Newtons`— e impedir que el compilador acepte sumar
magnitudes incompatibles. En la misma línea,
[Type Aliases](https://google.github.io/comprehensive-rust/user-defined-types/aliases.html)
son dos minutos con un consejo que vale más que la página: *«Prefer `struct
InventoryCount(usize)` to `type InventoryCount = usize`»*, porque el alias no crea un
tipo distinto y el *newtype* sí.

[Enums](https://google.github.io/comprehensive-rust/user-defined-types/enums.html) es la
página con más contenido no obvio del día, porque baja de la sintaxis a la representación
en memoria. Rust *«uses minimal space to store the discriminant»*, aplica *niche
optimization* aprovechando patrones de bits inválidos —`Option<&u8>` guarda o un puntero
o `NULL`, sin coste extra— y permite fijar el discriminante con `#[repr(u32)]` para C.

El cierre son
[Const](https://google.github.io/comprehensive-rust/user-defined-types/const.html) y
[Static](https://google.github.io/comprehensive-rust/user-defined-types/static.html),
presentados como una decisión de diseño, no como dos palabras clave sueltas:

| | `const` | `static` |
| --- | --- | --- |
| Cuándo se evalúa | En compilación | Existe durante toda la ejecución |
| Dónde vive | *«inlined wherever they are used»* | *«have an actual associated memory location»*, no se inserta en línea |
| Identidad de objeto | No la tiene | La tiene: dirección en memoria y estado |
| Para qué | Valores constantes del dominio | Lo que necesita identidad, como `Mutex<T>` con mutabilidad interior |

La regla de decisión la da el propio curso: *«When a globally-scoped value does not have
a reason to need object identity, `const` is generally preferred»*.

**Qué aporta frente al libro:** dos cosas medibles. Una, `static`: el Capítulo 3.1 del
libro explica `const` a fondo pero **no menciona `static` ni una vez**, y lo deja para la
sección 20.1, ya dentro de `unsafe` (ambas cosas comprobadas en esta sesión); el curso lo
pone junto a `const`, que es donde se decide de verdad entre uno y otro. Y dos, la
representación en memoria de los enums y de `Option`.

## Los ejercicios de este día

:::danger[Aquí no se usan como ejercicio del capítulo]
Cada enunciado va seguido, en el sitio del curso, de una página `Solution` con la
implementación completa a un clic — incompatible con
[la regla no negociable de este repositorio](/LibroRustAprender/metodo/limites/). Por eso
se leen aquí como **«qué tipo de problema plantea este tema»**, nunca como el ejercicio
del capítulo. Ese lo define un contrato Gherkin aprobado por Pablo, y lo implementa él.
:::

| Ejercicio | Qué plantea |
| --- | --- |
| [Fibonacci](https://google.github.io/comprehensive-rust/types-and-values/exercise.html) | Recursión con caso base y caso recursivo. La pregunta interesante no es la implementación, sino cuándo entra en pánico: la sucesión crece exponencialmente y acaba desbordando el tipo. |
| [Collatz Sequence](https://google.github.io/comprehensive-rust/control-flow-basics/exercise.html) | Bucle con condición y contador. Enlaza `if`/`else` con mutación local. El caso de prueba que da es que empezando en 11 la longitud es 15. |
| [Nested Arrays](https://google.github.io/comprehensive-rust/tuples-and-arrays/exercise.html) | Trasponer una matriz 3×3 fija. Antes de escribir nada obliga a **nombrar el tipo** del array anidado, que es la mitad del ejercicio. |
| [Geometry](https://google.github.io/comprehensive-rust/references/exercise.html) | Magnitud y normalización de un vector `[f64; 3]`. Lo que ejercita de verdad es decidir la firma: cuándo basta `&` y cuándo hace falta `&mut`. |
| [Elevator Events](https://google.github.io/comprehensive-rust/user-defined-types/exercise.html) | Diseñar un `enum` de eventos de ascensor. Es diseño de datos, no de algoritmo: qué información necesita llevar cada variante. El curso lo acota a *«creating and populating data structures»*; extraer los datos viene después. |

De los cinco, **Geometry** es el que más se parece a lo que aquí pide un contrato
Gherkin: su dificultad está en la decisión de diseño (propiedad frente a préstamo), no
en el cálculo. **Elevator Events** es el que mejor complementa la teoría, por la misma
razón — no tiene solución algorítmica que copiar, tiene una decisión de modelado.

## Qué leer de aquí, y cuándo

Recomendación honesta, sin rellenar por simetría: de las páginas de este día **merecen
de verdad el tiempo unas ocho**.

| Cuándo | Qué leer | Por qué |
| --- | --- | --- |
| Capítulo 3 | [Type Inference](https://google.github.io/comprehensive-rust/types-and-values/inference.html) | Por `{integer}` y los tipos por defecto |
| Capítulo 3 | [Blocks and Scopes](https://google.github.io/comprehensive-rust/control-flow-basics/blocks-and-scopes.html) | La regla del bloque, formulada al nivel correcto |
| Capítulo 3 | [Functions](https://google.github.io/comprehensive-rust/control-flow-basics/functions.html) + [Macros](https://google.github.io/comprehensive-rust/control-flow-basics/macros.html) | Seguidas y en ese orden: la segunda explica la primera |
| Capítulo 3 | [Labels](https://google.github.io/comprehensive-rust/control-flow-basics/break-continue/labels.html) | Treinta segundos, y dice algo que el libro no dice |
| Capítulo 4 | [Exclusive References](https://google.github.io/comprehensive-rust/references/exclusive.html) | Por el nombre, que arregla la intuición |
| Capítulo 4 | [Strings](https://google.github.io/comprehensive-rust/references/strings.html) | Por las dos analogías |
| Capítulos 5 y 6 | [Enums](https://google.github.io/comprehensive-rust/user-defined-types/enums.html) | Representación en memoria y *niche optimization* |
| Capítulos 5 y 6 | [Const](https://google.github.io/comprehensive-rust/user-defined-types/const.html) + [Static](https://google.github.io/comprehensive-rust/user-defined-types/static.html) | Juntas, como una sola decisión de diseño |

**Sáltate sin remordimiento** todo el segmento *Hello, World*, y las páginas de
`Values`, `Variables`, `if`, `for`, `loop`, `Arrays` y `Tuples`: no están mal, están
**peor** que el libro para lo mismo, porque son diapositivas de apoyo a un instructor y
el libro es prosa pensada para leerse sola.

Y un aviso de encuadre para todo el día: falta *ownership*. Se habla de referencias sin
haber explicado antes la propiedad y el movimiento, que el curso reparte en el día 3 y
el libro concentra en su Capítulo 4. Leerlo **en lugar** de ese capítulo, y no además,
deja un hueco conceptual real.

La teoría propia de cada capítulo, en español, está en
[Capítulos](/LibroRustAprender/capitulos/); el encuadre de la fuente y sus licencias, en
[Comprehensive Rust](/LibroRustAprender/comprehensive-rust/); el reparto por capítulos,
en [el mapa](/LibroRustAprender/comprehensive-rust/mapa/) y en
[lo que el libro no da](/LibroRustAprender/comprehensive-rust/lo-que-el-libro-no-da/).

---

*Todas las páginas del curso citadas aquí se descargaron y verificaron el 9 de agosto de
2026 desde el sitio en inglés. Las comparaciones con el libro oficial se comprobaron
contra sus secciones
[3.1](https://doc.rust-lang.org/book/ch03-01-variables-and-mutability.html),
[3.3](https://doc.rust-lang.org/book/ch03-03-how-functions-work.html),
[3.5](https://doc.rust-lang.org/book/ch03-05-control-flow.html),
[6.2](https://doc.rust-lang.org/book/ch06-02-match.html) y
[20.1](https://doc.rust-lang.org/book/ch20-01-unsafe-rust.html); ninguna afirmación
sobre secciones del libro no consultadas en esta sesión se da por verificada.*