---
title: Día 4 — Iteradores, módulos, tests, errores y unsafe
description: "El cuarto día de Rust Fundamentals: iteradores y IntoIterator, el sistema de módulos con pub(crate), tests y lints, manejo de errores con thiserror y anyhow, y una introducción a unsafe."
sidebar:
  order: 7
---

El cuarto y último día de *Rust Fundamentals* cierra el curso con cinco segmentos
que, en el libro oficial, están repartidos por cinco capítulos alejados entre sí:
**iteradores** (Capítulo 13), **módulos** (Capítulo 7), **tests** (Capítulo 11),
**manejo de errores** (Capítulo 9) y una entrada a **unsafe** (Capítulo 20). El
[mapa capítulo a capítulo](/LibroRustAprender/comprehensive-rust/mapa/) tiene el
veredicto detallado de cada uno; esta ficha recorre el día en el orden en que el
curso lo imparte y dice, segmento a segmento, qué añade sobre el libro.

Los tiempos vienen de las dos páginas de bienvenida del propio curso:
[la de la mañana](https://google.github.io/comprehensive-rust/welcome-day-4.html)
declara unas 2 h 50 min con pausas (Welcome 3 min, Iterators 55, Modules 45,
Testing 45) y
[la de la tarde](https://google.github.io/comprehensive-rust/welcome-day-4-afternoon.html)
unas 2 h 20 min (Error Handling 55 min, Unsafe Rust 1 h 15). Son tiempos de aula
con instructor, no de autoestudio.

## Resumen del día

| Segmento | Qué cubre | Capítulo del libro |
| --- | --- | --- |
| [Iterators](https://google.github.io/comprehensive-rust/iterators.html) | Por qué existe la abstracción, el trait `Iterator`, sus métodos auxiliares, `collect` y `IntoIterator` | 13 |
| [Modules](https://google.github.io/comprehensive-rust/modules.html) | `mod`, jerarquía en el sistema de archivos, visibilidad, encapsulación, `use`/`super`/`self` | 7 |
| [Testing](https://google.github.io/comprehensive-rust/testing.html) | Tests unitarios, tests de integración y de documentación, lints del compilador y Clippy | 11 |
| [Error Handling](https://google.github.io/comprehensive-rust/error-handling.html) | Panics, `Result`, el operador `?` y sus conversiones, el trait `Error`, `thiserror` y `anyhow` | 9 |
| [Unsafe Rust](https://google.github.io/comprehensive-rust/unsafe-rust.html) | Las cinco cosas que `unsafe` habilita, punteros crudos, `static mut`, uniones, funciones y traits `unsafe` | 20 |

Del Capítulo 20 del libro queda fuera una pieza entera: escribir macros. Es un
no-objetivo declarado del curso, con estas palabras en su
[página de inicio](https://google.github.io/comprehensive-rust/):
"Learning how to develop macros: please see the Rust Book and Rust by Example
instead." Para eso, el libro es la única fuente de las dos.

## Mañana

### Iterators

Cinco páginas, y la partición es lo interesante.
[Motivation](https://google.github.io/comprehensive-rust/iterators/motivation.html)
plantea el problema antes que la solución: iterar exige mantener un estado (un
índice), una condición de parada, la lógica que actualiza ese estado y la que
saca cada elemento. Como Rust no tiene bucle `for` al estilo de C, el ejemplo lo
escribe con un `while` y un índice a mano, y luego dice que el iterador empaqueta
esas cuatro piezas en un objeto.

[`Iterator` Trait](https://google.github.io/comprehensive-rust/iterators/iterator.html)
implementa el trait a mano sobre un iterador de *slice*, con anotaciones de
tiempo de vida — es decir, usa los *lifetimes* del Día 3 en código que hace algo,
no en un ejemplo de juguete. Las notas dejan dos cosas fijadas: que los
iteradores son perezosos ("iterators are lazy: Creating the iterator just
initializes the struct but does not otherwise do any work. No work happens until
the `next` method is called") y que no tienen por qué ser finitos.

[`Iterator` Helper Methods](https://google.github.io/comprehensive-rust/iterators/helpers.html)
cuenta más de 70 métodos auxiliares en el trait y los separa en dos familias: los
adaptadores, que devuelven otro iterador y se encadenan, y los que consumen el
iterador y lo agotan, como `sum` o `count`.
[`collect`](https://google.github.io/comprehensive-rust/iterators/collect.html)
explica por qué `collect` casi siempre necesita que le digas el tipo: es genérico
sobre su valor de retorno, y de ahí el turbofish o la anotación en el `let`.
Detrás está `FromIterator`, y el curso señala una implementación concreta que
conviene conocer antes de necesitarla — la que convierte un iterador de
`Result<V, E>` en un `Result<Vec<V>, E>`.

Lo que de verdad compensa aquí es la última página,
[`IntoIterator`](https://google.github.io/comprehensive-rust/iterators/intoiterator.html),
porque el curso la separa del trait anterior en vez de mezclarlas:

> "The `Iterator` trait tells you how to _iterate_ once you have created an
> iterator. The related trait `IntoIterator` defines how to create an iterator
> for a type. It is used automatically by the `for` loop."

De ahí salen los dos tipos asociados que hay que declarar (`Item`, lo que se
itera, y `IntoIter`, el iterador que devuelve `into_iter`) y el detalle que
explica el resto: `IntoIterator::into_iter` **toma la propiedad de `self`**, así
que un tipo que solo lo implemente para sí mismo no se puede recorrer dos veces;
la salida es implementarlo también para la referencia. El curso dice que lo
implementan las colecciones y las referencias a ellas, `&Vec<T>` y `&[T]` entre
ellas. Ese es el mecanismo exacto por el que `for x in v` y `for x in &v` no se
comportan igual — aunque conviene decirlo con precisión: la página **no** escribe
esa comparación con esas palabras, da el mecanismo del que se deduce.

### Modules

[Modules](https://google.github.io/comprehensive-rust/modules/modules.html) sitúa
`mod` como el mecanismo de espacios de nombres para tipos y funciones, en
paralelo a cómo un bloque `impl` da espacio de nombres a las funciones de un
tipo, y ordena la jerarquía: el paquete tiene el `Cargo.toml`, el *crate* es "a
tree of modules", y el módulo define organización y ámbito.

[Filesystem Hierarchy](https://google.github.io/comprehensive-rust/modules/filesystem.html)
contesta la pregunta que el libro deja como convención sin motivo: por qué
existen dos formas de poner un módulo en un archivo. Antes de la edición 2018
hacía falta `modulo/mod.rs`, y sigue funcionando después; el motivo del cambio es
tan práctico como suena — "many files named `mod.rs` can be hard to distinguish
in IDEs". La misma página enseña el atributo `#[path = "..."]`, con un uso
concreto: dejar los tests de un módulo en un archivo aparte, al estilo de Go.

[Visibility](https://google.github.io/comprehensive-rust/modules/visibility.html)
es la página que más compensa del segmento. Fija la regla en una frase —"if an
item is visible in module `foo`, it's visible in all the descendants of `foo`"— y
en sus notas nombra los especificadores `pub(...)` que el libro no introduce,
señalando `pub(crate)` como el patrón habitual y la concesión a una ruta concreta
como el caso raro. La regla que lo gobierna todo está dicha así: "visibility must
be granted to an ancestor module (and all of its descendants)". No se concede
visibilidad a un hermano ni a un descendiente suelto: se concede a un antepasado,
y con él a toda su descendencia.

[Encapsulation](https://google.github.io/comprehensive-rust/modules/encapsulation.html)
saca la consecuencia de diseño: la unidad de privacidad en Rust es **el módulo**,
no el tipo. Los campos privados de una estructura son visibles en el resto del
módulo, incluidos los módulos hijos, que es exactamente lo contrario de lo que
espera quien viene de un lenguaje donde la clase es la frontera. Y añade una
excepción que da problemas si se descubre tarde: "Enums do not support privacy:
Variants and data within those variants is always public". El paliativo que
menciona es `#[non_exhaustive]`.

:::tip[La causa número uno de los «method not found» inexplicables]
[`use`, `super`, `self`](https://google.github.io/comprehensive-rust/modules/paths.html)
enuncia una regla que ahorra horas: "a trait must be in scope to call any methods
on that trait, even if a type implementing that trait is already in scope". Si un
método existe, el tipo lo implementa y aun así el compilador dice que no lo
encuentra, casi siempre falta el `use` del trait. La misma página desaconseja las
importaciones con comodín, `use std::io::*`, porque deja de estar claro qué entra
en ámbito y eso cambia con el tiempo.
:::

### Testing

[Unit Tests](https://google.github.io/comprehensive-rust/testing/unit-tests.html)
y [Other Types of Tests](https://google.github.io/comprehensive-rust/testing/other.html)
cubren lo mismo que el libro y de forma más breve: `#[test]`, el módulo anidado
con `#[cfg(test)]` —activo solo bajo `cargo test`, y por eso los tests no engordan
el binario— y el `use super::*;` que permite probar funciones privadas. Los tests
de integración viven en `tests/` y solo ven la API pública, que es justo lo que
los hace útiles: "If you want to test your library as a client, use an
integration test". Los tests de documentación se compilan y ejecutan con `cargo
test`, y el prefijo `#` oculta líneas de la documentación renderizada sin
sacarlas de la compilación.

Lo que el capítulo de tests del libro no tiene es
[Compiler Lints and Clippy](https://google.github.io/comprehensive-rust/testing/lints.html):
los lints propios del compilador, los de Clippy organizados en grupos que se
activan por proyecto, y los atributos que suben o bajan la severidad de un lint
—el ejemplo usa `#[deny(clippy::cast_possible_truncation)]`—. Es una página
corta, pero es la que conecta con la CI de este repositorio, donde `cargo clippy
--workspace --all-targets --all-features -- -D warnings` es condición de fusión y
no una sugerencia.

## Tarde

### Error Handling

El segmento va de lo que no se recupera a lo que sí.
[Panics](https://google.github.io/comprehensive-rust/error-handling/panics.html)
los sitúa donde toca —"Panics are for unrecoverable and unexpected errors"—,
explica el desenrollado de la pila, y corta de raíz el uso que le daría alguien
que venga de las excepciones: existe `panic::catch_unwind()`, pero "Catching is
unusual; do not attempt to implement exceptions with `catch_unwind`!", y además
no funciona con `panic = 'abort'`. Cuando el proceso no se puede caer, la salida
es la API que no entra en pánico, del estilo de `Vec::get()`.

[`Result`](https://google.github.io/comprehensive-rust/error-handling/result.html)
y [Try Operator](https://google.github.io/comprehensive-rust/error-handling/try.html)
son terreno común con el libro: el `?` como forma corta del `match` repetido que
devuelve el error al llamante. Donde el curso se separa es en
[Try Conversions](https://google.github.io/comprehensive-rust/error-handling/try-conversions.html),
que abre el operador y enseña que `?` llama a `From::from` sobre el error antes
de devolverlo. De ahí sale la condición exacta para poder usarlo: o los dos tipos
de error coinciden, o el de fuera implementa `From` del de dentro. Menciona
`Result::map_err` como alternativa cuando la conversión ocurre en un solo sitio,
y aclara que `Result` y `Option` no se mezclan con `?` sin pasar por
`Option::ok_or` o `Result::ok`.

[`Error` Trait](https://google.github.io/comprehensive-rust/error-handling/error.html)
introduce `Box<dyn Error>` y su coste, dicho sin adornos: ahorra código, pero se
pierde la capacidad de tratar cada caso de error de forma distinta. Recomendación
del curso: desaconsejado en la API pública de una biblioteca, aceptable en una
aplicación cuyo objetivo es mostrar el mensaje.

Y llegan las dos páginas que el libro no tiene:
[`thiserror`](https://google.github.io/comprehensive-rust/error-handling/thiserror.html)
y [`anyhow`](https://google.github.io/comprehensive-rust/error-handling/anyhow.html).
`thiserror` da macros derivadas que escriben por ti `From<T>`, `Display` y el
trait `Error`; el mensaje del atributo `#[error(...)]` es el que alimenta
`Display`, y `#[from]` genera la conversión que hace funcionar el `?`. `anyhow`
va por el otro lado: un tipo de error rico que arrastra contexto —"a semantic
trace of what the program was doing leading up to the error"—, envoltorio de
`Box<dyn Error>`, con `anyhow::Result` como alias de `Result<V, anyhow::Error>` y
los métodos `.context()` / `.with_context()` que llegan por el trait
`anyhow::Context` (hay que importarlo; ver la regla del trait en ámbito, más
arriba).

El criterio de elección lo da el propio curso, y es la frase que justifica la
existencia de estas dos páginas: `anyhow::Error` es "generally not a good choice
for the public API of a library, but is widely used in applications". Aplicación,
`anyhow`; biblioteca, tipo propio con `thiserror`. Se combinan sin problema.

:::note[Por qué esto importa en este repositorio]
El [estándar de código](/LibroRustAprender/metodo/checkpoints/) de este
repositorio prohíbe `.unwrap()` y `.expect()` sin justificar. Esa regla no se
sostiene sola: exige saber qué poner en su lugar, y este segmento es donde el
material lo explica entero — `?` con su conversión implícita por `From`, un tipo
de error propio cuando hay que distinguir causas, y `anyhow` con contexto cuando
lo único que hará el llamante es informar. Un `.unwrap()` justificado también
existe; lo que no existe es el `.unwrap()` puesto por no saber la alternativa.
:::

### Unsafe Rust

[Unsafe](https://google.github.io/comprehensive-rust/unsafe-rust/unsafe.html)
enumera las cinco capacidades que habilita la palabra clave: desreferenciar
punteros crudos, leer o modificar variables estáticas mutables, acceder a campos
de una `union`, llamar a funciones `unsafe` —incluidas las `extern`— e
implementar traits `unsafe`. Y desactiva el malentendido de partida: "Unsafe Rust
does not mean the code is incorrect. It means that developers have turned off
some compiler safety features and have to write correct code by themselves". La
consigna operativa es que el código `unsafe` sea pequeño, aislado, documentado en
su corrección, y envuelto en una capa de abstracción segura.

De las páginas del segmento, dos merecen mención por lo que traen de nuevo:

- [Mutable Static Variables](https://google.github.io/comprehensive-rust/unsafe-rust/mutable-static.html)
  explica por qué leer y escribir un `static mut` es inseguro —varios hilos sin
  sincronización, carrera de datos— y recoge un cambio reciente del lenguaje: "The
  2024 Rust edition goes further and makes accessing a mutable static by reference
  an error by default". La recomendación es usar mutabilidad interior, y reservar
  los estáticos mutables para casos de bajo nivel como un asignador de memoria o
  el enlace con una API de C, siempre con punteros y no con referencias.
- [Unsafe External Functions](https://google.github.io/comprehensive-rust/unsafe-rust/unsafe-functions/extern-c.html)
  recoge el otro cambio: "Rust used to consider all extern functions unsafe, but
  this changed in Rust 1.82 with `unsafe extern` blocks". Dentro de un bloque
  `unsafe extern`, cada función se marca una a una, y una sin requisitos de
  seguridad —el ejemplo es `abs`— se declara `safe` explícitamente. La advertencia
  que cierra la página es la que se paga cara: nada comprueba que la firma que
  escribes en Rust coincida con la definición real de la función externa.

[Unsafe Traits](https://google.github.io/comprehensive-rust/unsafe-rust/unsafe-traits.html)
cierra el círculo con el contrato: un trait se marca `unsafe` cuando su
implementación tiene que garantizar condiciones para evitar comportamiento
indefinido, y por eso "There should be a `# Safety` section on the Rustdoc for
the trait explaining the requirements for the trait to be safely implemented".
`Send` y `Sync`, señala, son `unsafe`.

:::caution[Lo que no se descargó para escribir esta ficha]
Las páginas *Dereferencing Raw Pointers*, *Unions*, *Unsafe Functions* y *Unsafe
Rust Functions* forman parte del segmento y se enlazan desde
[su índice](https://google.github.io/comprehensive-rust/unsafe-rust.html), pero
**no se descargaron en esta sesión**, así que aquí no se resume su contenido. No
es un juicio sobre ellas: es que no se comprobó.
:::

## Los ejercicios de este día

:::caution[Estos no son los ejercicios del capítulo]
Todos los ejercicios del curso publican su solución a un clic, en la página
siguiente. Aquí se leen como **"qué tipo de problema plantea este tema"**, nunca
como el ejercicio del capítulo. El ejercicio del capítulo lo define un contrato
Gherkin aprobado por Pablo y lo implementa Pablo — la
[regla de límites](/LibroRustAprender/metodo/limites/) no admite excepciones por
comodidad.
:::

| Ejercicio | Qué plantea |
| --- | --- |
| [Iterator Method Chaining](https://google.github.io/comprehensive-rust/iterators/exercise.html) | Encontrar y encadenar métodos ya existentes del trait `Iterator` para un cálculo con desplazamiento circular, construyendo el resultado con `collect()`. Es un ejercicio de *buscar en la documentación*, no de escribir bucles. |
| [Modules for a GUI Library](https://google.github.io/comprehensive-rust/modules/exercise.html) | Repartir una biblioteca gráfica pequeña en varios módulos, un tipo por módulo, en un proyecto de Cargo local (el playground no admite varios archivos). El objetivo declarado es acostumbrarse a las declaraciones `mod`, `use` y `pub` que hacen falta. |
| [Luhn Algorithm](https://google.github.io/comprehensive-rust/testing/exercise.html) | Se parte de una implementación **con errores** del algoritmo de Luhn y dos tests que no los detectan; hay que escribir más tests hasta destaparlos y luego arreglarlos. Es el único ejercicio del día cuyo objeto es el test, no el código. |
| [Rewriting with `Result`](https://google.github.io/comprehensive-rust/error-handling/exercise.html) | Reescribir un evaluador de expresiones para que devuelva `Result` en vez de entrar en pánico al dividir por cero. No usa dependencias externas: ni `thiserror` ni `anyhow` aparecen en el ejercicio. |
| [FFI Wrapper](https://google.github.io/comprehensive-rust/unsafe-rust/exercise.html) | Envolver `opendir(3)`, `readdir(3)` y `closedir(3)` en una abstracción segura que itere los nombres de archivo de un directorio. Es el ejercicio más largo del día y el que más conversiones de cadena obliga a atravesar (`&str`, `CString`, `*const c_char`, `&CStr`, `&OsStr`, `OsString`). |

El de Luhn tiene un valor añadido aquí: es la forma del trabajo que el método de
este repositorio pide en el checkpoint C4 —un test por escenario, y tests que
buscan el fallo en vez de confirmar el caso feliz—, con la diferencia de que aquí
los escenarios los fija antes un `.feature` aprobado.

## Qué leer de aquí, y cuándo

Recomendación práctica, ordenada por lo que rinde:

1. **Antes del Capítulo 9 del libro: el segmento de errores entero, y sobre todo
   las tres últimas páginas.** [Try Conversions](https://google.github.io/comprehensive-rust/error-handling/try-conversions.html),
   [`thiserror`](https://google.github.io/comprehensive-rust/error-handling/thiserror.html)
   y [`anyhow`](https://google.github.io/comprehensive-rust/error-handling/anyhow.html).
   Es lo que más compensa del día: el libro deja el ecosistema real de errores
   fuera, y es justo el que se usa en cualquier código de producción.
2. **Antes del Capítulo 7: `Visibility`, `Encapsulation` y `use, super, self`.**
   Tres páginas cortas que dan `pub(crate)`, la regla del antepasado, la unidad de
   privacidad y el trait en ámbito. Media hora bien pagada.
3. **Con el Capítulo 13: `IntoIterator`.** Solo esa. El resto del segmento de
   iteradores dice lo mismo que el libro, y el libro lo dice con más ejemplos; la
   página de `IntoIterator` es la que explica algo que el libro deja implícito.
4. **Cuando aparezca el primer aviso de Clippy que no se entienda:
   [Compiler Lints and Clippy](https://google.github.io/comprehensive-rust/testing/lints.html).**
   No hace falta antes.
5. **Unsafe: leer `Unsafe` y las dos páginas de cambios recientes, y aparcar el
   resto.** Las cinco capacidades, `static mut` bajo la edición 2024 y los bloques
   `unsafe extern` de Rust 1.82 son información que el libro, según su edición,
   puede no tener actualizada. El resto del segmento no hace falta hasta que haya
   un motivo real para escribir `unsafe`, y ese motivo no va a aparecer en los
   primeros capítulos.

Lo que se puede **saltar sin perder nada**: `Motivation`, `Iterator Trait`,
`Helper Methods`, `Unit Tests`, `Other Types of Tests`, `Panics` y `Result`. No
están mal — están cubiertos igual o mejor en los
[capítulos del libro](/LibroRustAprender/capitulos/), que además tienen espacio
para desarrollarlos. Este día del curso vale por cinco o seis páginas concretas,
no por las cuarenta.

El inventario transversal, ordenado por utilidad profesional y no por capítulo,
está en [lo que el libro no da](/LibroRustAprender/comprehensive-rust/lo-que-el-libro-no-da/).
Los días anteriores: [Día 1](/LibroRustAprender/comprehensive-rust/dia-1/),
[Día 2](/LibroRustAprender/comprehensive-rust/dia-2/), [Día 3](/LibroRustAprender/comprehensive-rust/dia-3/).
Lo que viene después de los fundamentos, en
[profundizaciones](/LibroRustAprender/comprehensive-rust/profundizaciones/).
