---
title: "Las profundizaciones: Android, Chromium, Bare-metal, Concurrency, Idiomatic y Unsafe"
description: "Los seis bloques opcionales del curso de Google más allá de los cuatro días de fundamentos, y cuáles merecen de verdad el tiempo de alguien que apunta a trabajar como Rust Engineer."
sidebar:
  order: 8
---

Los [cuatro días de fundamentos](/LibroRustAprender/comprehensive-rust/dia-1/) son el
tronco del curso: cubren el mismo terreno que los primeros capítulos del libro oficial,
en formato de clase. Lo que viene después es otra cosa. Son bloques independientes,
pensados para impartirse por separado, con público distinto y requisitos distintos:
algunos exigen un checkout de código ajeno de decenas de gigabytes, otro exige una
placa física, y dos de ellos no tienen equivalente en el libro oficial ni de lejos.

Esta página los recorre uno a uno y dice, sin simetría forzada, cuáles importan para el
objetivo de Pablo —trabajar como Rust Engineer— y cuáles no. Toda la información viene
de descargar las páginas reales del curso en inglés; cuando una página no dice lo que
cabría esperar, aquí se dice que no lo dice.

El contexto general de la fuente, sus licencias y el aviso sobre la traducción está en
[la página de la fuente](/LibroRustAprender/comprehensive-rust/); la correspondencia
capítulo del libro ↔ segmento del curso, en [el mapa](/LibroRustAprender/comprehensive-rust/mapa/).

:::caution[Los ejercicios del curso no son los ejercicios de este repositorio]
Todos los bloques de abajo traen ejercicios, y todos publican su solución a un clic. Por
eso aquí se leen como **"qué tipo de problema plantea este tema"**, nunca como el
ejercicio de un capítulo. El ejercicio de cada capítulo lo define un contrato Gherkin
aprobado por Pablo y lo implementa Pablo. La regla completa, en
[el método](/LibroRustAprender/metodo/limites/).
:::

## Tabla de prioridad

| Bloque | Duración declarada | ¿Merece la pena para el objetivo de Pablo? | Por qué |
| --- | --- | --- | --- |
| **Idiomatic Rust** | ~14 h 10 min con descansos de 10 min | **Sí, máxima prioridad** | Es lo que separa "sé Rust" de "escribo Rust que otro revisa sin dolor". Diseño de API, newtype, RAII, typestate, token types. El libro oficial no cubre casi nada de esto. |
| **Concurrency (mañana)** | 3 h 20 min con descansos | **Sí, máxima prioridad** | Hilos, canales, `Send`/`Sync`, `Mutex`. Materia de entrevista y de trabajo diario. El libro lo toca en el capítulo 16, pero aquí está mejor estructurado. |
| **Concurrency (tarde, async)** | 3 h 30 min con descansos | **Sí, alta** | `async`/`await`, Tokio, `select!`, y sobre todo los *pitfalls*: bloquear el executor, `Pin`, cancelación. El libro oficial no tiene un capítulo de async equivalente. |
| **Unsafe Rust Deep Dive** | No declarada en su página de bienvenida | **Sí, pero más tarde** | Enseña a *revisar* `unsafe`, no a escribirlo alegremente. Muy útil en equipo. Su propia página avisa de que está en estado inicial de desarrollo. |
| **Android** | No declarada en las páginas consultadas | **Solo si trabajas en Android** | Requiere un checkout de AOSP. Fuera de ese ecosistema, lo transferible (FFI con C, C++ y Java) se aprende mejor en otro sitio. |
| **Chromium** | No declarada en las páginas consultadas | **Solo si trabajas en Chromium** | Requiere poder compilar Chromium entero. La única parte con valor general es la política de auditoría de crates de terceros. |
| **Bare Metal** | "a standalone one-day course" | **Solo si apuntas a embebido** | Un día completo, con placa física recomendada (BBC micro:bit v2). Sin intención de hacer embebido, el retorno es bajo. |

La tabla es deliberadamente desigual: rellenar las siete filas con el mismo entusiasmo
sería más simétrico y menos útil.

:::note[La traducción al español no cubre estos bloques]
Comprobado en esta sesión, descargando esas rutas del sitio del curso: `/es/idiomatic/welcome.html`
devuelve **HTTP 404 Not Found**, y `/es/unsafe-deep-dive/welcome.html`
devuelve también **HTTP 404 Not Found**. En cambio `/es/concurrency/welcome.html` sí
existe, con el título "Te damos la bienvenida" y el encabezado "Te Damos la Bienvenida a
Concurrencia en Rust", aunque con partes del cuerpo todavía en inglés.

O sea: los dos bloques más valiosos de esta página **solo existen en inglés**. Es una
razón más para que todos los enlaces de aquí apunten al sitio en inglés.
:::

## Idiomatic Rust

El bloque más largo del curso entero y el más relevante aquí. Su página de bienvenida
declara un total aproximado de **14 horas y 10 minutos** incluyendo descansos de 10
minutos, repartidas en tres segmentos:

| Segmento | Duración declarada |
| --- | --- |
| [Foundations of API Design](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design.html) | 3 h 15 min |
| [Leveraging the Type System](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system.html) | 7 h 30 min |
| [Polymorphism](https://google.github.io/comprehensive-rust/idiomatic/polymorphism.html) | 3 h 5 min |

El público al que apunta está declarado explícitamente: "Engineers with at least 2-3
years of coding experience in C, C++11 or newer, Java 7 or newer, Python 2 or 3, Go or
any other similar imperative programming language"
([welcome](https://google.github.io/comprehensive-rust/idiomatic/welcome.html)).

**Foundations of API Design** se desglosa en una introducción de 2 minutos,
[Meaningful Doc Comments](https://google.github.io/comprehensive-rust/idiomatic/foundations-api-design/meaningful-doc-comments.html)
(1 h 25 min) y Predictable API (1 h 50 min, con las páginas de convenciones de nombres y
de traits comunes que lista el `SUMMARY.md`). Su tesis está dicha en una frase:
"prioritize clarity and readability at the callsite. People will spend much more time
reading the call sites than declarations". La página de doc comments insiste en que
"Doc comments are the most common form of documentation developers engage with" y que
"Good doc comments provide information that the code, names, and types cannot, without
restating the obvious information" — y lo enseña al revés, mostrando tres ejemplos de
documentación insuficiente o redundante y pidiendo que el alumno diga qué falta.

**Leveraging the Type System** es el corazón del bloque: 7 h 30 min. Arranca con
"Rust's type system is _expressive_: you can use types and traits to build abstractions
that make your code harder to misuse", y se reparte así:

| Sub-tema | Duración declarada |
| --- | --- |
| Introducción | 5 min |
| Newtype Pattern | 20 min |
| RAII | 1 h 50 min |
| Extension Traits | 1 h 5 min |
| Typestate Pattern | 1 h 5 min |
| Borrow checking invariants | 1 h 30 min |
| Token Types | 1 h 35 min |

Dos páginas concretas dan la medida del nivel. La que el `SUMMARY.md` registra como
`parse-don-t-validate.md` se titula en realidad
["Enforce Invariants at Construction"](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/newtype-pattern/parse-don-t-validate.html):
envuelve un `String` en un tipo propio cuyo campo no es público, valida en el
constructor, y expone la lectura con un método que devuelve `&str`. La idea que se
lleva el alumno es que "The newtype pattern, combined with Rust's module and visibility
system, can be used to _guarantee_ that instances of a given type satisfy a set of
invariants": se valida una vez en la frontera y el resto del programa deja de comprobar.

La de [Typestate Pattern](https://google.github.io/comprehensive-rust/idiomatic/leveraging-the-type-system/typestate-pattern.html)
parte de un serializador cuyos métodos se pueden llamar en orden inválido, y explica por
qué rastrear el estado a mano devolviendo `Result` no vale: "It is easy to get wrong as
an implementer. Rust's type system cannot help enforce the correctness of our state
transitions", y además carga al usuario con `Result` de operaciones que son errores de
código fuente, no de ejecución. La conclusión: "A better solution is to model the valid
state transitions directly in the type system".

**Polymorphism** cierra con 3 h 5 min. Su página de entrada dice que "Rust has plenty of
mechanisms for writing and using polymorphic code, but they're somewhat different from
other popular languages!", y recorre enums, traits, composición, genéricos y macros como
sustitutos de la herencia que Rust no tiene.

:::caution[Material en desarrollo activo]
La propia página de bienvenida avisa: "This course is under **active development**. The
material may change frequently and there might be errors that have not yet been spotted".
Conviene contrastar cualquier cosa que se lea ahí contra la documentación oficial antes
de darla por buena — que es exactamente la misma regla que aplica en este repositorio.
:::

**Veredicto: primera prioridad, por delante de todo lo demás de esta página.** Es el
único bloque del curso cuyo contenido no está en el libro oficial y que además se nota
directamente en cómo se lee el código de uno. Encaja además con la parte del code review
de este repositorio que mira diseño de API y decisiones de propiedad.

## Concurrency

Son dos bloques distintos que se imparten el mismo día: sincronía por la mañana, async
por la tarde.

### Mañana: hilos, canales, `Send`/`Sync`, estado compartido

[Su bienvenida](https://google.github.io/comprehensive-rust/concurrency/welcome.html)
declara **3 horas y 20 minutos** incluyendo descansos de 10 minutos: Threads 30 min,
Channels 20 min, Send and Sync 15 min, Shared State 30 min y Exercises 1 h 10 min. La
premisa es que "Rust has full support for concurrency using OS threads with mutexes and
channels" y que "The Rust type system plays an important role in making many concurrency
bugs compile time errors" — la *fearless concurrency* de siempre.

El segmento de [Send and Sync](https://google.github.io/comprehensive-rust/concurrency/send-sync.html)
está partido en cuatro trozos muy cortos (marker traits 2 min, `Send` 2 min, `Sync` 2
min, ejemplos 10 min): casi todo el tiempo va a los ejemplos, que es la parte que
realmente cuesta.

La página de [`Mutex`](https://google.github.io/comprehensive-rust/concurrency/shared-state/mutex.html)
(14 min) es un buen ejemplo de por qué este bloque está bien construido. En vez de
explicar qué es un mutex, explica en qué se diferencia el de Rust: `Mutex<T>` "ensures
mutual exclusion _and_ allows mutable access to `T` behind a read-only interface", se
parece a "a collection with just one element — the protected data", y de ahí sale la
propiedad que en C++ no se tiene: "It is not possible to forget to acquire the mutex
before accessing the protected data". Añade los detalles que luego aparecen en cualquier
revisión real: `lock()` devuelve `Result` porque el mutex puede quedar *poisoned* si un
hilo entra en pánico mientras lo tiene, el guard garantiza que el `&mut T` no sobreviva
al bloqueo, `Mutex<T>` es `Send` y `Sync` si y solo si `T` es `Send`, y existe `RwLock`
como contrapartida de lectura-escritura.

El ejercicio de la mañana es un
[comprobador de enlaces multihilo](https://google.github.io/comprehensive-rust/concurrency/sync-exercises/link-checker.html):
partiendo de una web, validar sus enlaces y seguir recursivamente los del mismo dominio,
usando `reqwest` en modo bloqueante, `scraper` y `thiserror`. Las dos tareas son
"send the URLs to be checked to a channel and let a few threads check the URLs in
parallel" y limitar el rastreo a unas 100 páginas. El propio enunciado admite que es un
ejercicio grande y que el objetivo es "getting stuck on some 'real' issue and
work[ing] through it".

### Tarde: async

[Su bienvenida](https://google.github.io/comprehensive-rust/concurrency/welcome-async.html)
declara **3 horas y 30 minutos** con descansos: Async Basics 40 min, Channels and Control
Flow 20 min, Pitfalls 55 min y Exercises 1 h 10 min. Define async como "a concurrency
model where multiple tasks are executed concurrently by executing each task until it
would block, then switching to another task that is ready to make progress", con futures
que un runtime *poll*ea hasta completarlas, y compara explícitamente con `asyncio` de
Python y con las `Promise` de JavaScript.

Casi una hora entera va a los *pitfalls*, y ahí está el valor real: bloquear el executor,
`Pin` y cancelación. La página de [`Pin`](https://google.github.io/comprehensive-rust/concurrency/async-pitfalls/pin.html)
(20 min) explica el problema por su origen —una función o bloque async crea un tipo que
contiene sus variables locales, y algunas se referencian entre sí, así que la future no
puede moverse de sitio— y define la herramienta: "`Pin` is a wrapper around a reference
that disallows all operations that would move the instance it points to into a different
memory location". De ahí sale por qué `poll` recibe `Pin<&mut Self>` y no `&mut Self`.

El ejercicio de la tarde es una
[aplicación de chat con difusión](https://google.github.io/comprehensive-rust/concurrency/async-exercises/chat-app.html):
un canal *broadcast* en el servidor y `tokio-websockets` para la comunicación, con dos
binarios en el mismo proyecto de Cargo. Las dos mitades —servidor y cliente— se resuelven
con la misma técnica, `tokio::select!` en un bucle continuo atendiendo dos tareas a la vez.

**Veredicto: prioridad máxima junto con Idiomatic Rust.** La mañana solapa con el
capítulo 16 del libro oficial, pero está mejor secuenciada y llega antes a `Send`/`Sync`.
La tarde no tiene equivalente en el libro: es la vía más corta para tener una idea
honesta de qué es `async` en Rust y por qué duele. Cuando llegue el momento, esa parte
irá anotada en [lo que el libro no da](/LibroRustAprender/comprehensive-rust/lo-que-el-libro-no-da/).

## Android

[La bienvenida](https://google.github.io/comprehensive-rust/android.html) se titula
"Welcome to Rust in Android" y establece el alcance: "Rust is supported for system
software on Android. This means that you can write new services, libraries, drivers or
even firmware in Rust (or improve existing code as needed)". Cita cuatro ejemplos reales
—DNS over HTTP como servicio, la interfaz gráfica virtual Rutabaga como biblioteca,
Binder como driver de kernel y el firmware de pKVM—. **No declara duración** en esa
página, y tampoco la declaran las otras que se consultaron; no se pudo verificar.

La barrera está en [el setup](https://google.github.io/comprehensive-rust/android/setup.html):
hace falta acceso a un checkout de AOSP y montar un dispositivo virtual Cuttlefish, que
el curso describe como "a reference Android device designed to work on generic Linux
desktops", con soporte de macOS todavía en desarrollo.

El resto del bloque son las reglas de compilación de AOSP, AIDL, testing, logging e
interoperabilidad. La página de
[Interoperability](https://google.github.io/comprehensive-rust/android/interoperability.html)
es la más transferible: parte de que "Rust has excellent support for interoperability
with other languages", distingue las dos direcciones (llamar a Rust desde otro lenguaje y
al revés), y apoya todo en que "Rust can be compiled to the same ABI (application binary
interface) as C code". El `SUMMARY.md` continúa con páginas específicas de C, C++ y Java.

**Veredicto: solo si trabajas en Android.** Sin un checkout de AOSP no se puede seguir
nada, y el 90 % del contenido es específico del sistema de compilación de Android. Lo
único de valor general —FFI— se aprende antes en el Rustonomicon o en la documentación de
`bindgen` y `cxx`.

## Chromium

[La bienvenida](https://google.github.io/comprehensive-rust/chromium.html) acota el
alcance de forma parecida: "Rust is supported for third-party libraries in Chromium, with
first-party glue code to connect between Rust and existing Chromium C++ code". El hilo
conductor del taller es modesto y lo dice sin adornos: "Today, we'll call into Rust to do
something silly with strings". Tampoco declara duración en las páginas consultadas.

[El setup](https://google.github.io/comprehensive-rust/chromium/setup.html) exige poder
compilar y ejecutar Chromium, con el código relativamente reciente ("commit position
1223636 onwards, corresponding to November 2023"), y avisa de lo obvio: "Be warned:
setting up to build Chromium takes time". Los ejercicios son secuenciales y se van
haciendo a lo largo del curso, no al final.

La pieza con valor fuera de Chromium es
[Reviews and Audits](https://google.github.io/comprehensive-rust/chromium/adding-third-party-crates/reviews-and-audits.html):
la lista de comprobación que aplican antes de incorporar un crate de terceros. Entender
por qué se usa cada crate y qué relación tienen entre sí, ver si `build.rs` o las macros
procedurales encajan con su sistema de compilación, comprobar que el crate está
razonablemente mantenido, pasar `cargo audit` para vulnerabilidades conocidas, revisar
todo el `unsafe` contra su "Rule of Two", buscar cualquier uso de las APIs de `fs` o
`net`, y leer el código lo bastante como para detectar algo insertado maliciosamente —
coordinándose con revisores de `security@chromium.org`. El curso menciona que la
intención a futuro es apoyarse en `cargo vet`.

**Veredicto: solo si trabajas en Chromium.** Compilar Chromium entero para seguir un
taller no sale a cuenta. Esa única página de auditoría de dependencias, en cambio, se
puede leer en diez minutos y aplica a cualquier proyecto que consuma crates ajenos.

## Bare Metal

[Su página](https://google.github.io/comprehensive-rust/bare-metal.html) lo declara
sin ambigüedad: "a standalone one-day course about bare-metal Rust, aimed at people who
are familiar with the basics of Rust", idealmente con experiencia previa de programación
bare-metal en C. Cubre cuatro cosas: qué es `no_std`, firmware para microcontroladores,
código de bootloader y kernel para procesadores de aplicación, y crates útiles del
ecosistema.

El hardware de referencia es la BBC micro:bit v2, "a development board based on the
Nordic nRF52833 microcontroller with some LEDs and buttons, an I2C-connected
accelerometer and compass, and an on-board SWD debugger". La página incluye además la
instalación completa de utillaje para Linux/Debian y macOS.

Un aviso sobre el material: la página de
[`no_std`](https://google.github.io/comprehensive-rust/bare-metal/no_std.html) es
prácticamente un diagrama —tres cajas anidadas con lo que aporta `core`, `alloc` y
`std`— con apenas dos notas ("`std` re-exports the contents of both `core` and `alloc`",
y que `HashMap` depende de un generador de aleatoriedad). Sin el profesor delante, esa
página sola explica poco.

Donde sí se sostiene por escrito es en
[The Type State Pattern](https://google.github.io/comprehensive-rust/bare-metal/microcontrollers/type-state.html),
aplicado a los pines GPIO: "Pins don't implement `Copy` or `Clone`, so only one instance
of each can exist", reconfigurar un pin consume la instancia anterior, y así "Illegal
state transitions are caught at compile time". El curso remata señalando que "Many HAL
crates follow this pattern", o sea que no es un ejercicio académico sino la convención
del ecosistema embebido. Es, además, la misma idea que Idiomatic Rust enseña en abstracto.

**Veredicto: solo si apuntas a embebido.** Un día completo y una placa física para un
terreno que no es el objetivo. La excepción barata es la página de type state, que se
puede leer suelta como segundo ejemplo del patrón.

## Unsafe Rust Deep Dive

[Su bienvenida](https://google.github.io/comprehensive-rust/unsafe-deep-dive/welcome.html)
empieza con un aviso en mayúsculas: "IMPORTANT: THIS MODULE IS IN AN EARLY STAGE OF
DEVELOPMENT". Conviene señalar una diferencia con lo que suele decirse por ahí: la página
se refiere a sí misma como *module* y como *class* dentro de Comprehensive Rust, no como
un curso separado; no se pudo verificar que se distribuya de forma independiente. **No
declara duración.**

Lo interesante es cómo plantea el objetivo, que no es el habitual: "The goal of this
class is to teach you enough Unsafe Rust for you to be able to review easy cases
yourself, and distinguish difficult cases that need to be reviewed by more experienced
Unsafe Rust engineers". Es decir, forma revisores antes que autores — que es la postura
correcta para casi todo el mundo. El método declarado es un modelo en espiral: "we
revisit the same topic multiple times with increasing depth".

El vocabulario central lo fija la página de
[Safety Preconditions](https://google.github.io/comprehensive-rust/unsafe-deep-dive/safety-preconditions.html):
son "conditions on an action that must be satisfied before that action will be safe", o
dicho de otro modo, "conditions on code that must be satisfied to maintain Rust's safety
guarantees". El resto del bloque, según el `SUMMARY.md`, recorre las reglas del juego, el
ciclo de vida de la memoria, inicialización, *pinning* y FFI.

**Veredicto: sí, pero después de Idiomatic y Concurrency.** El enfoque de "aprende a
revisarlo" vale mucho en un equipo, y encaja con el estándar de este repositorio de no
usar `.unwrap()` sin justificar y de manejar los errores de forma explícita. Pero está en
desarrollo temprano y no cubre nada que bloquee el avance por
[los capítulos del libro](/LibroRustAprender/capitulos/).

## Y el glosario

Aparte de los seis bloques, el curso cierra con unas páginas finales (`thanks.md`,
`glossary.md`, `other-resources.md`, `credits.md`) de las que dos merecen un enlace.

El [glosario](https://google.github.io/comprehensive-rust/glossary.html) hace algo que el
libro oficial no hace en ningún sitio: recopilar los términos del lenguaje con una
definición corta cada uno. Se presenta así: "The following is a glossary which aims to
give a short definition of many Rust terms. For translations, this also serves to connect
the term back to the English original" — y esa segunda función es justo la que interesa
aquí, donde la teoría se escribe en español pero los nombres propios del lenguaje se
dejan en inglés. Entradas como *borrow checker* ("The part of the Rust compiler which
checks that all borrows are valid"), *associated type*, *channel* o *slice* resuelven en
una línea la duda de si dos textos están hablando de lo mismo.

[Other Resources](https://google.github.io/comprehensive-rust/other-resources.html) es una
lista comentada de material gratuito, partida en oficial y no oficial. De lo oficial
nombra el propio libro ("the canonical free book about Rust"), Rust By Example, la
documentación de la biblioteca estándar, The Rust Reference ("an incomplete book which
describes the Rust grammar and memory model"), las Rust API Guidelines
("recommendations on how to design APIs"), el Rustonomicon, el libro de async y The
Embedded Rust Book. De lo no oficial, entre otros, Rust on Exercism con "100+ exercises",
"Learn Rust With Entirely Too Many Linked Lists", The Little Book of Rust Macros, y un
taller de testing avanzado que cubre "googletest, snapshot testing, mocking".

Dos de esas referencias son directamente pertinentes para este repositorio: las **Rust
API Guidelines**, que son la versión normativa de lo que Idiomatic Rust enseña como
taller, y el material de testing, que es donde se apoya la traducción de cada escenario
`@sN` de un `.feature` a un test de Rust.
