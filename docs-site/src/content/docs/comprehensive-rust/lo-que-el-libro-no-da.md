---
title: Lo que el libro no da
description: "Los huecos reales del libro oficial de Rust que Comprehensive Rust sí cubre, ordenados por lo que valen para trabajar profesionalmente como Rust Engineer."
sidebar:
  order: 3
---

Pablo incorporó [Comprehensive Rust](/LibroRustAprender/comprehensive-rust/) porque el libro oficial le resulta poco explicativo. Esa frase, por sí sola, no sirve para decidir nada: es una impresión. Esta página existe para convertirla en una lista concreta y comprobable.

El método fue el mismo en los veinticinco casos: primero se descargó el capítulo del libro que debería cubrir el tema y se comprobó la ausencia; después se descargó la página del curso que sí lo cubre y se leyó entera. **Todo lo que se afirma aquí sobre el curso viene de haber abierto su página.** Donde una página no dice lo que se esperaba, esta página lo dice también — hay tres casos, recogidos en [Lo que no se pudo verificar](#lo-que-no-se-pudo-verificar).

El orden no es el del temario del curso ni el del libro: es por utilidad profesional. Un hueco de prioridad máxima es algo que te encuentras la primera semana en un puesto de Rust y que el libro no te ha nombrado nunca. La numeración de capítulos se refiere a la edición actual del libro en línea, la misma que sigue [la teoría de este repositorio](/LibroRustAprender/capitulos/).

:::note[Los enlaces van al sitio en inglés, a propósito]
La traducción al español del curso es una instantánea de julio de 2024 y le faltan 224 de sus 562 páginas. Enlazarla induce a error, así que aquí no hay ni una URL con `/es/`. El detalle, con las licencias, está en [la página de la fuente](/LibroRustAprender/comprehensive-rust/).
:::

## Tabla resumen

| Hueco | Prioridad | Capítulo del libro afectado | Enlace |
| --- | --- | --- | --- |
| 1. `thiserror` | Máxima | 9 — Manejo de errores | [thiserror](https://google.github.io/comprehensive-rust/error-handling/thiserror.html) |
| 2. `anyhow` | Máxima | 9 — Manejo de errores | [anyhow](https://google.github.io/comprehensive-rust/error-handling/anyhow.html) |
| 3. Tokio de verdad | Máxima | 17 — Async y await | [Tokio](https://google.github.io/comprehensive-rust/concurrency/async/runtimes/tokio.html) |
| 4. Cancelación de futures | Máxima | 17 — Async y await | [Cancellation](https://google.github.io/comprehensive-rust/concurrency/async-pitfalls/cancellation.html) |
| 5. `serde` | Máxima | Ninguno: no aparece | [Serialize/Deserialize](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design/predictable-api/common-traits/serde.html) |
| 6. Rust idiomático como disciplina | Máxima | Transversal | [Idiomatic Rust](https://google.github.io/comprehensive-rust/idiomatic/welcome.html) |
| 7. Hilos con ámbito | Alta | 16 — Concurrencia | [Scoped Threads](https://google.github.io/comprehensive-rust/concurrency/threads/scoped.html) |
| 8. Casting con `as` | Alta | 3 — Conceptos comunes | [Casting](https://google.github.io/comprehensive-rust/std-traits/casting.html) |
| 9. `Read` y `Write` como abstracción | Alta | 12 — Proyecto de E/S | [Read and Write](https://google.github.io/comprehensive-rust/std-traits/read-and-write.html) |
| 10. Patrón typestate | Alta | 18 — Orientación a objetos | [Typestate](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/typestate-pattern.html) · [Type State](https://google.github.io/comprehensive-rust/bare-metal/microcontrollers/type-state.html) |
| 11. Newtype como diseño | Alta | 20 — Características avanzadas | [Newtype](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/newtype-pattern.html) |
| 12. Invariantes en la construcción | Alta | 9 y 20 | [Enforce Invariants](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/newtype-pattern/parse-don-t-validate.html) |
| 13. Convenciones de nombres | Alta | Transversal | [Naming Conventions](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design/predictable-api/naming-conventions.html) |
| 14. RAII y los límites de `Drop` | Alta | 15 — Punteros inteligentes | [RAII](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/raii.html) |
| 15. `pub(crate)` y `pub(super)` | Alta | 7 — Módulos y visibilidad | [Visibility](https://google.github.io/comprehensive-rust/modules/visibility.html) |
| 16. Doc comments con criterio | Alta | 14 — Cargo y crates.io | [Meaningful Doc Comments](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design/meaningful-doc-comments.html) |
| 17. `Cell` junto a `RefCell` | Media | 15 — Punteros inteligentes | [Cell](https://google.github.io/comprehensive-rust/borrowing/interior-mutability/cell.html) |
| 18. Extension traits | Media | 10 y 20 | [Extension Traits](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/extension-traits.html) |
| 19. `core` / `alloc` / `std` | Media | Ninguno: no se desglosa | [`no_std`](https://google.github.io/comprehensive-rust/bare-metal/no_std.html) |
| 20. Auditoría de dependencias | Media | 14 — Cargo y crates.io | [Reviews and Audits](https://google.github.io/comprehensive-rust/chromium/adding-third-party-crates/reviews-and-audits.html) |
| 21. Build systems que no son Cargo | Media | 1 y 14 | [Cargo en Chromium](https://google.github.io/comprehensive-rust/chromium/cargo.html) |
| 22. Token types | Media | Ninguno | [Token Types](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/token-types.html) |
| 23. `PhantomData` para recursos externos | Media | 20 — Características avanzadas | [PhantomData y lifetimes](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/borrow-checker-invariants/phantomdata-03-lifetimes.html) |
| 24. Glosario | Media | Ninguno: el libro no tiene | [Glossary](https://google.github.io/comprehensive-rust/glossary.html) |
| 25. El Playground | Media | 1 — Empezando | [Playground](https://google.github.io/comprehensive-rust/hello-world/playground.html) |

:::caution[Los ejercicios del curso no son ejercicios de este repositorio]
Comprehensive Rust publica la solución de cada ejercicio a un clic — comprobado: la página del ejercicio de Fibonacci enlaza su [solución](https://google.github.io/comprehensive-rust/types-and-values/solution.html) como "Next chapter". Por eso aquí sus ejercicios se leen solo como *qué tipo de problema plantea este tema*, nunca como el ejercicio del capítulo. El ejercicio del capítulo lo define un contrato Gherkin que aprueba Pablo y lo implementa Pablo, según [los límites del método](/LibroRustAprender/metodo/limites/).
:::

## Prioridad máxima

### 1. `thiserror`

El capítulo 9 llega hasta `Box<dyn Error>` y ahí se detiene. No menciona `thiserror`, que es el estándar de facto para el tipo de error de una biblioteca.

El curso lo describe como macros derive que reducen el repetitivo: "assist in implementing `From<T>`, `Display`, and the `Error` trait" ([thiserror](https://google.github.io/comprehensive-rust/error-handling/thiserror.html)). Su ejemplo define un enum que distingue el fallo de E/S del contenido vacío, y el atributo `#[error]` es el que genera `Display`. Añade una precisión que evita una confusión real: el derive `thiserror::Error` tiene el efecto de implementar `std::error::Error`, pero no es lo mismo — "traits and macros do not share a namespace".

Importa porque en un crate de biblioteca el tipo de error es parte de la API pública, y escribir a mano `Display`, `Error` y las conversiones `From` de cada variante es justo el trabajo que nadie hace a mano desde hace años.

### 2. `anyhow`

Mismo capítulo, mismo hueco. `anyhow` es la otra mitad de la convención: `thiserror` para bibliotecas, `anyhow` para aplicaciones.

El curso lo define como "a rich error type with support for carrying additional contextual information, which can be used to provide a semantic trace of what the program was doing leading up to the error" ([anyhow](https://google.github.io/comprehensive-rust/error-handling/anyhow.html)). Dice también que `anyhow::Error` "is essentially a wrapper around `Box<dyn Error>`" — justo donde el libro se queda — y que `anyhow::Result<V>` es un alias de `Result<V, anyhow::Error>`.

El detalle práctico que el libro no puede dar: para usar `.context()` y `.with_context()` sobre un `Result` o un `Option` hay que importar el trait `anyhow::Context`. Es el tipo de fricción que cuesta media hora la primera vez.

### 3. Tokio de verdad

El capítulo 17 enseña async a través de un crate envoltorio propio que reexporta lo necesario. Aprendes el modelo, pero no escribes el código que se escribe en producción.

El curso va directo: "Tokio provides: A multi-threaded runtime for executing asynchronous code. An asynchronous version of the standard library. A large ecosystem of libraries" ([Tokio](https://google.github.io/comprehensive-rust/concurrency/async/runtimes/tokio.html)). Explica que el atributo `tokio::main` permite declarar `main` como asíncrona montando el runtime, y que `tokio::spawn` toma un future directamente — sin `.await` sobre la llamada — y devuelve un handle que se puede esperar.

Su ejemplo tiene un remate que vale por sí solo: la tarea lanzada no llega a terminar, porque `main` acaba antes y el programa sale. La propia página lo señala como un caso de cancelación, que es el hueco siguiente.

### 4. Cancelación de futures

El capítulo 17 no discute cancelación ni *cancellation safety*. Es probablemente el hueco más caro de la lista, porque produce un fallo que no se manifiesta como error.

El curso lo define en una frase: "Dropping a future implies it can never be polled again. This is called cancellation and it can occur at any `await` point" ([Cancellation](https://google.github.io/comprehensive-rust/concurrency/async-pitfalls/cancellation.html)). Y avisa de lo que más duele: "The compiler doesn't help with cancellation-safety. You need to read API documentation and consider what state your `async fn` holds". La cancelación, insiste, es flujo de control normal, no manejo de errores.

Su ejemplo lee líneas de un stream a la vez que corre un temporizador dentro de `tokio::select!`; cuando gana el temporizador, el future de lectura se descarta con el búfer a medias y se pierde parte de la cadena. La salida que muestra es mover el búfer de la pila al struct. Clasifica además tres casos: `Interval::tick` es cancellation-safe porque lleva cuenta de si el tick ya se entregó, `AsyncReadExt::read` también, y `AsyncBufReadExt::read_line` **no** lo es.

### 5. `serde`

El libro no menciona `serde` en ningún capítulo. Está en prácticamente todo proyecto Rust profesional.

La página del curso es corta y honesta sobre por qué existe: "The standard library doesn't have serialization functionality built-in, but the serde crate is the community standard interface for doing serialization" ([Serialize/Deserialize](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design/predictable-api/common-traits/serde.html)). Los traits `Serialize` y `Deserialize` se derivan con `#[derive()]` para cualquier struct cuyos campos también lo sean.

Lo interesante es dónde está colocada: dentro del bloque de *traits comunes* del curso idiomático, tratada como decisión de diseño de API y no como tutorial. De ahí su única advertencia: no los derives en tipos con datos sensibles que no deberían acabar en disco o en la red por accidente. Conviene saber que esto es una diapositiva, no un manual: para usar `serde` de verdad hace falta su documentación oficial.

### 6. Rust idiomático como disciplina

El libro enseña qué existe en el lenguaje. No enseña qué se considera buen gusto al diseñar una API con esas piezas. Ese es el hueco de fondo del que cuelgan casi todos los demás.

El curso tiene un temario entero para eso: unas 14 horas y 10 minutos en tres bloques — Foundations of API Design (3 h 15 min), Leveraging the Type System (7 h 30 min) y Polymorphism (3 h 5 min) ([Idiomatic Rust](https://google.github.io/comprehensive-rust/idiomatic/welcome.html)). Su principio rector, dicho en la propia portada, es "prioritize clarity and readability at the callsite".

Dos avisos que da la página y conviene repetir. Está "under active development" y puede cambiar de una semana a otra. Y su público son ingenieros con dos o tres años en lenguajes imperativos — C, C++11 o posterior, Java 7 o posterior, Python, Go —, no alguien que empieza. Leerlo antes de tiempo no rinde.

## Prioridad alta

### 7. Hilos con ámbito

El libro no menciona `thread::scope`, estable desde Rust 1.63. Su capítulo 16 resuelve el préstamo entre hilos con `move`, clonado y `Arc`.

El curso plantea el problema tal cual: los hilos normales no pueden tomar prestado de su entorno, y por eso no acceden a variables locales. Los hilos con ámbito sí, y la razón es una garantía: "when the `thread::scope` function completes, all the threads are guaranteed to be joined, so they can return borrowed data" ([Scoped Threads](https://google.github.io/comprehensive-rust/concurrency/threads/scoped.html)). De ahí las dos propiedades que enumera: al cerrarse el bloque todos los hilos han terminado, y dentro de él valen las reglas de préstamo de siempre — o un préstamo mutable, o varios compartidos.

Importa porque evita meter datos en `Arc` solo para contentar al compilador, y un `Arc` innecesario es a la vez coste en ejecución y ruido al leer.

### 8. Casting con `as`

El truncamiento silencioso al convertir entre enteros es un fallo de producción clásico. El libro no le dedica una sección propia.

El curso sí, y es de las páginas más útiles del temario base. Recuerda que Rust no tiene conversiones implícitas y que `as` "follows C semantics where those are defined", pero lo califica sin rodeos: "a relatively sharp tool that is easy to use incorrectly" ([Casting](https://google.github.io/comprehensive-rust/std-traits/casting.html)). El resultado siempre está definido y es igual en todas las plataformas, pero al reducir tamaño o cambiar el signo "might not match your intuition".

La regla que propone se aplica mañana mismo: usa `as` solo cuando la intención sea truncar de forma incondicional — quedarte con los 32 bits bajos de un `u64`, o convertir a `usize` para indexar —; usa `From` o `Into` cuando la conversión sea infalible, para que el compilador lo confirme; y `TryFrom` o `TryInto` cuando quieras tratar aparte el caso que no cabe. Cualquier otro uso "is generally discouraged, or at least deserves an explanatory comment".

### 9. `Read` y `Write` como abstracción

El capítulo 12 construye un CLI y lo hace testeable separando lógica de E/S, pero no llega a parametrizar por el destino de escritura.

El curso lo dice en una línea por cada lado: "Using `Read` and `BufRead`, you can abstract over `u8` sources" y "similarly, `Write` lets you abstract over `u8` sinks" ([Read and Write](https://google.github.io/comprehensive-rust/std-traits/read-and-write.html)). Su ejemplo cuenta líneas con una función que acepta cualquier tipo que implemente `Read`, y funciona igual con un slice de bytes en memoria que con un fichero abierto.

Importa por una razón concreta: una función que recibe `impl Write` en vez de escribir a `stdout` se prueba pasándole un `Vec<u8>` y comparando el resultado. Es la diferencia entre un CLI con tests de verdad y uno que solo se prueba a mano — y aquí se exige un test por escenario Gherkin, así que la diferencia es operativa.

### 10. Patrón typestate

El libro llega al patrón State con los estados representados en tiempo de ejecución (capítulo 18). El curso da el paso siguiente: mover los estados al sistema de tipos.

Parte de un serializador cuyos métodos hay que llamar en cierto orden, y muestra lo fácil que es olvidar el cierre. Sobre la alternativa de llevar la cuenta a mano y devolver `Result`, es tajante: "It is easy to get wrong as an implementer. Rust's type system cannot help enforce the correctness of our state transitions" ([Typestate](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/typestate-pattern.html)). Añade un argumento que no se suele oír: obliga al usuario a manejar un `Result` cuyo error no es un fallo en ejecución, sino código mal escrito.

La versión embebida del mismo patrón es más gráfica: "the type of a value indicates the state it is in", los pines GPIO no implementan `Copy` ni `Clone` para que solo exista una instancia de cada uno, reconfigurar un pin consume la instancia anterior, y de ahí sale que puedas llamar `is_high` sobre un pin de entrada y `set_high` sobre uno de salida pero no al revés ([Type State](https://google.github.io/comprehensive-rust/bare-metal/microcontrollers/type-state.html)). Las transiciones ilegales se detectan al compilar, sin coste en ejecución.

### 11. Newtype como diseño

El libro presenta el newtype sobre todo como el truco para sortear la regla del huérfano. El curso lo trata como decisión de diseño de primer orden.

Su definición es mínima — "a newtype is a wrapper around an existing type, often a primitive" — y el punto está en la comparación con los alias: "Unlike type aliases, newtypes aren't interchangeable with the wrapped type" ([Newtype](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/newtype-pattern.html)). Un `u64` no entra donde se espera un `UserId`.

Lo que cambia la forma de usarlo es que la restricción alcanza también a los métodos y operadores del tipo envuelto: no los heredas. El curso lo presenta como ventaja, no como molestia — "newtypes, out of the box, have no behaviour attached to them" —, porque obliga a elegir a mano qué operaciones tienen sentido. Comparar dos identificadores de usuario, sí; sumarlos, no.

### 12. Invariantes en la construcción

Este era el hueco que se buscaba bajo el nombre "parse, don't validate". Hay que decir lo que se encontró: la página existe en esa ruta, pero **se titula "Enforce Invariants at Construction" y la frase "parse, don't validate" no aparece en su texto** ([Enforce Invariants](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/newtype-pattern/parse-don-t-validate.html)). La idea sí es la misma, expresada en términos de invariantes.

Lo que dice: el newtype combinado con el sistema de módulos y visibilidad sirve para "guarantee that instances of a given type satisfy a set of invariants". Si el `String` que hay dentro de un `Username` no es `pub`, nadie de fuera construye uno saltándose `new`, y `new` es quien valida; un método de lectura que devuelva `&str` permite consultarlo sin modificarlo.

El argumento de segundo orden es el que justifica la prioridad: "The input is validated once, at the boundary, and the rest of the program can rely on the invariants being upheld". Se elimina la programación defensiva repetida por todo el programa. El libro enseña las piezas — structs, `pub`, `Result` — pero no las junta en esta regla.

### 13. Convenciones de nombres

El libro usa `new`, `is_`, `try_`, `with_`, `into_`, `as_` y `to_` constantemente, sin explicarlos nunca como una convención con reglas.

El curso dedica a esto un bloque de unos 107 minutos dentro de *Predictable API*, cuya tesis es que una API predecible es aquella donde "users can make assumptions about a part of the API based on surface-level details like names, types, and signatures" ([Predictable API](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design/predictable-api.html)). La entrada de las convenciones lo formula bien: una convención aplicada de forma consistente "lets developers treat names like a domain-specific language" ([Naming Conventions](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design/predictable-api/naming-conventions.html)).

Esa entrada es solo la introducción; cada convención vive en su propia subpágina. Se comprobaron dos. La de `new` aclara que Rust no tiene palabra clave para construir y que `new` "is conventional for the 'default' constructor function for a type", sin significado sintáctico especial. La de `is_` cubre las comprobaciones booleanas — `is_empty`, `is_nan`, `is_power_of_two` — y da una regla concreta: la biblioteca estándar no tiene ningún método `is_not_`; se niega la llamada con `!`.

### 14. RAII y los límites de `Drop`

El libro explica el mecanismo de `Drop` en el capítulo 15. El curso explica el mecanismo y además dónde se rompe, que es lo que duele en producción.

Su marco es RAII: atar "the lifetime of a resource to the lifetime of a value", entendiendo por recurso no solo memoria, sino descriptores de fichero y cerrojos ([RAII](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/raii.html)). Hasta ahí coincide con el libro.

Las dos limitaciones son la aportación real. Primera: "Note that `Drop::drop()` cannot return a `Result`" — cualquier fallo al liberar hay que tratarlo dentro o descartarlo en silencio, y el curso observa que la propia biblioteca estándar ignora los errores de cierre. Segunda: `Drop` "is not `async`", así que no puedes esperar dentro de un destructor, lo que deja abierto cómo cerrar limpiamente una conexión de base de datos o un socket que exigen avisar al otro extremo. Son justo los dos casos en los que quien viene de C++ da por supuesto que RAII le cubre.

### 15. `pub(crate)` y `pub(super)`

El libro no menciona los especificadores `pub(...)` restringidos. La página del curso dura cinco minutos y los resuelve.

Recuerda el punto de partida — "Module items are private by default (hides implementation details)" —, la regla de que los elementos padre y hermanos siempre son visibles, y que lo visible en un módulo lo es en todos sus descendientes ([Visibility](https://google.github.io/comprehensive-rust/modules/visibility.html)).

Sobre los especificadores dice lo justo: `pub(crate)` es "a common pattern", mientras que `pub(super)` y `pub(in path)` son menos habituales. Y añade la restricción que la gente descubre a golpes: la visibilidad hay que concederla a un módulo ancestro, y entonces alcanza a todos sus descendientes. Importa porque `pub(crate)` es la diferencia entre una API pública mínima y un crate que expone su interior entero por descuido.

### 16. Doc comments con criterio

El libro enseña la sintaxis de `///` y `//!` y cómo se convierten en tests. No enseña qué escribir dentro.

El curso le dedica unos 85 minutos y arranca con la premisa correcta: los comentarios de documentación son "the most common form of documentation developers engage with", y uno bueno "provides information that the code, names, and types cannot, without restating the obvious information" ([Meaningful Doc Comments](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design/meaningful-doc-comments.html)).

Enseña por contraste, con tres malos ejemplos: un comentario de módulo que solo dice "API for the client"; una función descrita como que convierte de A a B, que es lo que ya dice la firma; y una función "Connects to the database" sin decir cuándo falla. La diapositiva siguiente es "Who are you writing for?", que da la pista de por dónde sigue.

## Prioridad media

### 17. `Cell` junto a `RefCell`

El capítulo 15 trata la mutabilidad interior a través de `RefCell` y no importa `Cell`.

El curso le da su propia página: `Cell` "wraps a value and allows getting or setting the value using only a shared reference to the `Cell`", y su restricción es que "does not allow any references to the inner value" ([Cell](https://google.github.io/comprehensive-rust/borrowing/interior-mutability/cell.html)). Ahí está la razón de que sea seguro sin comprobaciones: si nadie puede tener una referencia al interior, no hay reglas de préstamo que romper.

El compromiso lo dice la propia página: "This needs no runtime check, but requires moving values, which can have its own cost". Frente a `RefCell`, que sí comprueba en ejecución y puede entrar en pánico. Queda en prioridad media porque `RefCell` cubre la mayoría de los casos.

### 18. Extension traits

El libro explica la regla del huérfano; el curso nombra y desarrolla el patrón que la rodea.

El problema de partida es que no puedes añadir métodos inherentes a un tipo definido en otro crate. El curso explica el porqué, que es la parte que suele faltar: si se pudiera, "different crates in your dependency tree might end up defining different methods on the same foreign type with the same name" ([Extension Traits](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/extension-traits.html)). Rust prefiere prohibirlo a tener que desambiguar, que es lo que sí les toca resolver a Kotlin, C# o Swift con sus métodos de extensión.

La salida es declarar un trait propio e implementarlo sobre el tipo ajeno. La página fija además el vocabulario que hace falta para leer los errores del compilador: *foreign* es lo que no está definido en tu crate, *local* lo que sí.

### 19. `core` / `alloc` / `std`

El libro habla de "la biblioteca estándar" como un bloque. Nunca la desglosa en sus tres capas.

La página de `no_std` lo hace de forma explícita y con listas ([`no_std`](https://google.github.io/comprehensive-rust/bare-metal/no_std.html)). En `core` están slices, `&str`, `CStr`, los `NonZero`, `Option` y `Result`, `Display`, `Debug`, `Iterator`, el trait `Error`, `panic!` y `assert_eq!`, `NonNull`, `Future` con `async`/`await`, los atómicos y `Duration`. En `alloc`, que ya necesita un asignador: `Box`, `Cow`, `Arc`, `Rc`, `Vec`, `BinaryHeap`, `BTreeMap`, `LinkedList`, `VecDeque`, `String`, `CString` y `format!`. Y `std` reexporta las dos anteriores y añade lo que depende del sistema operativo: `HashMap` — que necesita aleatoriedad —, `Mutex`, `Condvar`, `Barrier`, `Once`, `RwLock`, `mpsc`, ficheros, red, procesos y tiempo.

Importa aunque no vayas a hacer embebido, porque explica de golpe por qué `HashMap` no está en `alloc` y por qué ciertos crates presumen de ser `no_std`.

### 20. Auditoría de dependencias

El libro enseña a publicar en crates.io. No enseña la cara opuesta: qué mirar antes de meterte una dependencia ajena en casa.

El curso lo cubre desde el temario de Chromium, con su lista de comprobación: entender por qué se usa cada crate y qué relación hay entre ellos, revisar los `build.rs` y las macros procedurales, comprobar que esté razonablemente mantenido, pasar `cargo audit` por él y por sus dependencias transitivas, examinar el código `unsafe` y buscar usos sospechosos de las APIs de ficheros o de red ([Reviews and Audits](https://google.github.io/comprehensive-rust/chromium/adding-third-party-crates/reviews-and-audits.html)).

Lo más honesto de la página es que admite el límite: revisar el 100% del código no siempre es realista, así que el objetivo es acordar con el revisor de seguridad qué nivel de confianza toca en cada caso. Y anuncia la dirección: "Over time Chromium aims to move to a process based around cargo vet". Queda en media por contexto, no por importancia: el material es específico de Chromium y de su *Rule of Two*.

### 21. Build systems que no son Cargo

El libro presenta Cargo como el entorno natural y único. Muchas empresas grandes no lo usan en producción.

El curso lo expone sin dramatismo: Chromium usa `gn` y `ninja` con dependencias curadas y toolchains auditadas, mientras que la comunidad Rust usa `cargo` y crates.io ([Cargo en Chromium](https://google.github.io/comprehensive-rust/chromium/cargo.html)). Plantea tres opciones concretas: `gn` y `ninja` con la toolchain auditada; `cargo` limitado a los crates ya auditados; o `cargo` con toolchain y bibliotecas descargadas de internet.

El eje del análisis es la frontera de confianza. Cargo contra crates.io da acceso a un ecosistema enorme — la página nombra `clap`, `serde` e `itertools` — pero amplía a quién tienes que creerle; el enfoque curado centraliza la auditoría a cambio de fricción. Importa porque, si acabas en una empresa grande, la respuesta a "¿cómo compilo esto?" puede no ser `cargo build`.

### 22. Token types

Patrón que el libro no nombra. El curso lo explica en una página y se entiende de una lectura.

La idea es que "types with private constructors can be used to act as proof of invariants" ([Token Types](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/token-types.html)). El problema que resuelve: "We want to be able to restrict user's access to functionality until they've performed a specific task", sin comprobaciones en ejecución ni confiar en que alguien lea la documentación.

El mecanismo depende de la visibilidad: el tipo vive tras una frontera de módulo y lleva un campo privado; sin ese campo, cualquiera podría construirlo. Con él, la única forma de obtener un token es una función de la propia API, y quien recibe el token puede dar por satisfecha la precondición. La página cierra con la trampa: cuidado con abrir sin querer una puerta trasera vía `Default`, una función de parseo, o una implementación de deserialización.

### 23. `PhantomData` para recursos externos

El libro presenta `PhantomData` en su capítulo de características avanzadas. El curso le da un caso de uso completo con APIs externas de C.

El escenario: una transacción debe tomar prestada la conexión de base de datos que la creó, pero no queremos que guarde una referencia real — "We want the transaction to borrow the database connection that created it, but we don't want the `Transaction` object to store a real reference" ([PhantomData y lifetimes](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/borrow-checker-invariants/phantomdata-03-lifetimes.html)).

La solución sustituye la referencia mutable por un `PhantomData` parametrizado con esa misma referencia. El invariante que se codifica es el mismo — la transacción queda atada a su conexión y no puede sobrevivirla —, pero el campo pasa a ser de tamaño cero, así que el struct mide lo mismo que el manejador crudo en vez de cargar con un puntero. Solo aparece cuando envuelves una API externa; cuando aparece, no hay alternativa.

### 24. Glosario

El libro no tiene glosario. El curso sí, con más de ochenta entradas alfabéticas ([Glossary](https://google.github.io/comprehensive-rust/glossary.html)).

El formato es de una línea por término, a menudo con enlace a la sección correspondiente: "borrow checker: The part of the Rust compiler which checks that all borrows are valid", "ownership: The concept in Rust that defines which part of the code is responsible for managing memory", "allocate: Dynamic memory allocation on the heap".

Su introducción declara un segundo propósito que aquí viene bien: "For translations, this also serves to connect the term back to the English original". Está pensado para el caso de quien estudia en un idioma y trabaja con los términos en inglés, que es la convención de [la teoría de este repositorio](/LibroRustAprender/capitulos/).

### 25. El Playground

El libro menciona el Playground de pasada. El curso lo apoya entero en él: es "the basis for the examples and exercises in this course" ([Playground](https://google.github.io/comprehensive-rust/hello-world/playground.html)).

Lo que la página enseña de verdad son tres controles que se usan poco y valen mucho: `rustfmt` para formatear al estilo estándar; el selector de perfil entre Debug — "extra runtime checks, less optimization" — y Release — "fewer runtime checks, lots of optimization" —; y la opción ASM para ver el ensamblador generado.

Ese selector conecta con el hueco del desbordamiento: es la forma más rápida de ver con los propios ojos que el mismo programa entra en pánico en Debug y da la vuelta al contador en Release.

## Donde el libro sigue ganando

Esta sección no es cortesía. Es lo que hace creíble el resto de la página: si el curso fuera mejor en todo, no habría dos fuentes, habría un cambio de fuente.

### El Capítulo 2 entero

El curso no tiene ningún tutorial guiado. Su [estructura](https://google.github.io/comprehensive-rust/running-the-course/course-structure.html) son cuatro días de fundamentos organizados por tema — Hello World, tipos y valores, control de flujo, tuplas y arrays, referencias, tipos propios, patrones, métodos y traits, genéricos, cierres, biblioteca estándar, gestión de memoria, préstamos, lifetimes, iteradores, módulos, tests, manejo de errores y `unsafe` — más las profundizaciones. Cada segmento acaba en un ejercicio corto y aislado.

Lo que no hay en ninguna parte es un programa que se construya de principio a fin introduciendo conceptos según hacen falta. El juego de adivinanza del capítulo 2 del libro hace exactamente eso: dependencias externas, entrada por teclado, parseo, `match`, bucle y manejo de errores, todo en un programa que funciona. El curso no tiene equivalente.

### El desbordamiento de enteros

Aquí la comparación es medible. La [página de aritmética](https://google.github.io/comprehensive-rust/types-and-values/arithmetic.html) del curso dura, según ella misma, unos tres minutos. Dice lo esencial — en C y C++ el desbordamiento con signo es comportamiento indefinido, en Rust está definido; cambia un `i32` por un `i16` y verás que "panics (checked) in a debug build and wraps in a release build" — y despacha el resto en una frase: "There are other options, such as overflowing, saturating, and carrying. These are accessed with method syntax". Ni siquiera nombra `checked_` ni `wrapping_` como familias de métodos.

El libro le dedica una sección con las cuatro familias completas — `wrapping_*`, `checked_*`, `overflowing_*` y `saturating_*` — explicando qué devuelve cada una y cuándo se elige. La diferencia se nota también en el ejercicio de Fibonacci del curso, cuya [solución](https://google.github.io/comprehensive-rust/types-and-values/solution.html) usa el desbordamiento hacia `n = 48` como comentario de pasada y no como tema.

### Por qué no se puede indexar un `String`

Conviene ser preciso en vez de exagerar el hueco: la página del curso sobre [`String`](https://google.github.io/comprehensive-rust/std-types/string.html) sí toca los tres niveles. Explica que `String::len` devuelve el tamaño en bytes, "which can be different from its length in characters"; que `String::chars` itera sobre los caracteres reales; y que un `char` puede no coincidir con lo que una persona considera un carácter por culpa de los grupos de grafemas, con enlace a la documentación de segmentación Unicode. Su ejemplo con la bandera suiza lo demuestra comparando `len()` con `chars().count()`.

Lo que la página **no** da son las razones de fondo: por qué el indexado por entero está prohibido de entrada, y no solo desaconsejado. El libro sí las desarrolla — la garantía de tiempo constante que Rust no querría romper, y que un índice de byte puede caer en medio de un carácter. El curso enseña a comprobar la diferencia; el libro enseña por qué existe.

### Definir macros

Este caso no admite discusión, porque lo dice el propio curso. Entre sus [no-objetivos](https://google.github.io/comprehensive-rust/) declara explícitamente que no cubre el desarrollo de macros, y remite a otros materiales empezando por el propio libro oficial y Rust by Example.

Así que para `macro_rules!` y las macros procedurales, el capítulo 20 del libro no es la mejor opción disponible: es la única de las dos fuentes que hay.

## Lo que no se pudo verificar

Tres cosas, dichas para que nadie las dé por buenas leyendo entre líneas.

- **La ruta `parse-don-t-validate.html` no contiene esa frase.** La página se titula "Enforce Invariants at Construction" y desarrolla la idea en términos de invariantes de tipo. El nombre del hueco número 12 se mantiene por reconocible, pero el curso no lo llama así.
- **De las convenciones de nombres solo se comprobaron dos subpáginas**, `new` e `is_`. La página de entrada es solo una introducción y no enumera ninguna convención. Que existan `try_`, `with_`, `into_`, `as_` o `to_` como subpáginas del curso es plausible por la estructura, pero no está verificado.
- **La página del Playground no habla de compartir código ni de permalinks.** Se abrió buscando eso y no está: cubre `rustfmt`, los perfiles Debug y Release, y la vista de ensamblador. Usar el Playground para compartir reproducciones mínimas en issues y pull requests es práctica común del ecosistema, pero esa página no lo menciona.

---

Para ver dónde encaja cada segmento respecto al capítulo del libro que estés estudiando, el [mapa](/LibroRustAprender/comprehensive-rust/mapa/) hace la correspondencia capítulo a capítulo. Los temas que no corresponden a ningún capítulo — el curso idiomático, Chromium, bare-metal — están recogidos en [profundizaciones](/LibroRustAprender/comprehensive-rust/profundizaciones/).
