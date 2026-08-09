---
title: Capítulo 2 — Programming a Guessing Game
description: "Teoría del Capítulo 2: entrada estándar, String y referencias mutables, Result, conversión de texto, match, bucles, dependencias y aleatoriedad."
sidebar:
  order: 4
---

> Fuentes oficiales verificadas el **7 de agosto de 2026**: [Capítulo 2 del
> libro](https://doc.rust-lang.org/book/ch02-00-guessing-game-tutorial.html),
> [`std::io::Stdin::read_line`](https://doc.rust-lang.org/stable/std/io/struct.Stdin.html#method.read_line),
> [`std::cmp::Ordering`](https://doc.rust-lang.org/stable/std/cmp/enum.Ordering.html),
> [`str::trim`](https://doc.rust-lang.org/stable/std/primitive.str.html#method.trim)
> y [`FromStr`](https://doc.rust-lang.org/stable/std/str/trait.FromStr.html),
> [Cargo Book: dependencias](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html),
> [API actual de `rand`](https://docs.rs/rand/latest/rand/) y el
> [Rand Book](https://rust-random.github.io/book/quick-start.html).
>
> Esta página explica conceptos y alcance. No contiene la solución del juego:
> el código del ejercicio lo escribe Pablo después de aprobar el contrato
> Gherkin, como exige el método del repositorio.

El Capítulo 2 reúne variables, tipos, entrada/salida y Cargo en un programa
que conversa con una persona. El flujo final es sencillo: genera un entero
secreto entre `1` y `100`, pide intentos, indica si son bajos o altos y termina
al acertar. Lo importante no es el juego: cada paso hace explícita una decisión
de Rust sobre mutabilidad, errores y tipos.

## El contrato antes del código

La spec aprobada vive en
[`chapters/ch02-guessing-game/features/guessing_game.feature`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/chapters/ch02-guessing-game/features/guessing_game.feature).
Pablo la aprobó el **7 de agosto de 2026**: el checkpoint C2 está cerrado y
los seis escenarios son vinculantes. La implementación puede empezar, pero el
código y sus tests los escribe Pablo; Claude revisará el resultado después.

El contrato separa seis observables:

1. Arranque y primer *prompt*, sin revelar el secreto.
2. Respuesta para un intento menor y repetición del *prompt*.
3. Respuesta para un intento mayor y repetición del *prompt*.
4. Victoria y terminación con código de salida `0`.
5. Entrada no numérica: se ignora y se sigue jugando, sin *panic*.
6. EOF en la entrada estándar: el proceso termina de forma finita y limpia.

EOF no está especificado por el recorrido didáctico del libro, pero importa en
un binario real y en sus tests. Tras EOF una lectura puede seguir devolviendo
texto vacío; si cada fallo de conversión ejecuta `continue`, el programa puede
preguntar indefinidamente sin que nadie pueda responder. Definir una salida
normal evita ese bloqueo sin prescribir la estructura del código.

## 1. La entrada estándar entrega texto, no números

`stdin` produce texto. El libro empieza con un `String` mutable que se entrega
a la operación de lectura mediante una referencia mutable. Ahí aparecen tres
ideas que se profundizarán después:

- `String` es texto UTF-8 que puede crecer; la entrada no tiene tamaño fijo.
- El *binding* necesita mutabilidad porque la lectura modifica el búfer.
- La referencia mutable permite escribir en ese mismo `String` sin transferir
  su propiedad ni copiarlo.

La documentación de [`read_line`](https://doc.rust-lang.org/stable/std/io/struct.Stdin.html#method.read_line)
precisa que añade lo leído al búfer existente —incluido el salto de línea— y
devuelve `Result<usize>`. Si se reutiliza el mismo búfer entre intentos, hay
que decidir cuándo se vacía. Y como devuelve `Result`, ignorarlo no es una
opción: Rust avisará de que un posible error no se ha gestionado.

## 2. `Result`: fallo esperado frente a fallo inesperado

Una lectura tiene dos resultados: `Ok`, que contiene la cantidad de bytes, y
`Err`, con información del problema. El libro usa `expect` al principio para
enseñar el tipo `Result` y posponer la recuperación. Esa explicación es válida,
pero no autoriza a silenciar errores en este repositorio.

El diseño de la solución debe diferenciar tres casos:

| Situación | Naturaleza | Comportamiento final esperado |
| --- | --- | --- |
| Error al leer del sistema | Excepcional / externo | No ocultarlo; conservar contexto y finalizar de forma controlada. |
| Texto que no representa un número | Entrada normal de usuario | No hacer *panic*; solicitar otro intento. |
| EOF normal | Fin de la conversación | Terminar sin bucle ni *panic*. |

La primera decisión se revisará en C5; el contrato fija las otras dos porque
son observables desde el binario. Un `.unwrap()` o `.expect()` fuera de una
justificación clara no supera el estándar de este repositorio.

## 3. De `String` a un entero comparable

Un `String` y un entero no son comparables. Por eso el recorrido convierte el
texto a un tipo numérico antes de comparar. El libro aprovecha el *shadowing*:
el mismo nombre puede referirse primero a la cadena leída y después al entero
producido. No se transforma la cadena en el sitio; se crea un nuevo *binding*
con un tipo distinto.

Antes de convertir hay que retirar el final de línea introducido por el
terminal. `trim` elimina el espacio Unicode de ambos extremos, incluido LF en
Unix y CRLF en Windows. La conversión posterior usa `parse`, que puede devolver
`Err`: letras, una línea vacía o un número fuera del tipo elegido no son números
comparables y deben seguir la ruta de entrada inválida.

El secreto y el intento deben usar tipos compatibles. El libro ilustra un
entero sin signo para el intento; la implementación decide el tipo concreto,
pero C5 comprobará que no haya conversiones implícitas o rangos contradictorios.

## 4. Las tres comparaciones posibles

[`Ordering`](https://doc.rust-lang.org/stable/std/cmp/enum.Ordering.html)
representa exactamente tres resultados: `Less`, `Greater` y `Equal`. Un
`match` convierte cada resultado en una acción del juego: comunicar bajo,
comunicar alto o declarar victoria.

`match` no es solo una preferencia estética. Expresa que las tres variantes se
han considerado y el compilador exige cubrirlas. El caso de igualdad también
debe acabar el bucle: imprimir victoria y seguir solicitando entradas no cumple
el comportamiento final del juego.

## 5. Repetición, continuación y finalización

El ciclo de juego es «pedir → leer → convertir → comparar». Tiene tres rutas de
control distintas:

- Un intento menor o mayor vuelve a pedir otro número.
- Texto no numérico evita la comparación y vuelve a pedir otro número.
- El acierto, y también EOF por decisión explícita de esta spec, finalizan el
  proceso.

No mezcles texto inválido con EOF. Ambos pueden hacer fallar la conversión, pero
solo el primero tiene sentido como otro intento. Esta distinción evita el bucle
infinito típico de una ejecución con entrada redirigida y finalizada.

## 6. `rand`: el libro y la versión actual no usan el mismo API

El listado actual del libro fija `rand = "0.8.5"` y sus nombres de API. La
documentación publicada de `rand` es ahora `0.10.2`; expone `rng()` y métodos
como `random_range`. Esta diferencia es real y hay que elegir una sola línea
de compatibilidad antes de implementar.

| Objetivo | Fuente de verdad | API que se debe seguir |
| --- | --- | --- |
| Reproducir literalmente los listados del libro | Capítulo 2 del libro | La rama `rand 0.8.5` descrita allí |
| Usar la dependencia actual | API y Rand Book actuales | `rand 0.10.2`, `rng()` y `random_range` |

**Aviso sobre la segunda fila, del tipo que cuesta una tarde entera:** en
`rand 0.10`, `random_range` **no** es un método del trait `Rng`, sino del trait
`RngExt`. Está declarado como `pub trait RngExt: Rng` en `src/rng.rs` del propio
crate y publicado como
[`rand::RngExt`](https://docs.rs/rand/0.10.2/rand/trait.RngExt.html) (verificado
el 7 de agosto de 2026 por partida doble: contra la copia de `rand-0.10.2` del
registro local de Cargo y contra docs.rs). `Rng`, en cambio, ya no se define en
`rand`: se reexporta desde `rand_core`.

El crate incluye `impl<R: Rng + ?Sized> RngExt for R {}`, así que cualquier
generador cumple `RngExt` sin que haya que hacer nada. Pero en Rust un método de
trait solo se puede invocar con el trait **en ámbito**, y ahí está la trampa:
importar únicamente `rand::Rng` no habilita `random_range` como método. Hay que
traer también `RngExt` — `rand::prelude` reexporta los dos a la vez.

Conviene precisar que el problema es **solo** el de la forma de método, porque
`rand 0.10.2` ofrece las dos: además del método de `RngExt`, hay una función
libre homónima en la raíz del crate (declarada en su `src/lib.rs` bajo la
*feature* `thread_rng`, que viene activada por defecto) que no necesita ningún
trait en ámbito. Dicho de otro modo: no es cierto que "sin `RngExt` no compila";
lo que no compila es la llamada **como método** sin el trait importado.

Las dos afirmaciones se comprobaron compilándolas de verdad el 7 de agosto de
2026, con `cargo 1.94.1` y `rand 0.10.2`. La forma de función libre compila sin
un solo `use` (`exit 0`). La forma de método con solo `use rand::Rng;` sale con
`exit 101` y este error, citado literalmente:

```text
error[E0599]: no method named `random_range` found for struct `ThreadRng`
              in the current scope
    |
163 |     fn random_range<T, R>(&mut self, range: R) -> T
    |        ------------ the method is available for `ThreadRng` here
```

Es un mensaje amable: el compilador señala que el método *existe* para ese tipo,
que es exactamente la pista de que falta el trait en ámbito y no la dependencia.
Cuál de las dos formas usar es una decisión de diseño de Pablo, no de esta nota.

No se deben mezclar ambas columnas. La spec no nombra una API porque describe
comportamiento, no una receta de implementación. Antes de crear el crate,
elige una versión, consulta su documentación oficial y conserva coherentes
`Cargo.toml`, código, tests y explicaciones.

Cargo interpreta una versión normal como requisito *caret*, con actualizaciones
compatibles según sus reglas. Tras resolver dependencias, `Cargo.lock` registra
las versiones elegidas para que la construcción sea reproducible. El [Cargo
Book](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html)
explica los rangos y `cargo update` es la operación explícita para actualizar
la resolución.

## 7. Aleatoriedad que se puede comprobar

El juego necesita un secreto aleatorio, pero una prueba no debe depender de que
la suerte genere un valor concreto ni de que dos ejecuciones salgan distintas:
ambas son propiedades probabilísticas y dan tests frágiles.

Conviene ser exacto sobre qué obliga aquí el contrato, porque es fácil dar de
más por hecho. El intervalo inclusivo `1..=100` viene del libro, y dentro del
`.feature` aparece solo en la cabecera de comentarios y en la descripción del
`Feature`: ninguno de los seis escenarios `@s1`–`@s6` lo menciona. Y esa
distinción no es una interpretación, la hace por escrito el propio archivo
(«BINDING: the @sN scenarios below» / «NOT BINDING: this header and the Feature
description»).

La consecuencia, dicha sin adornos: tal y como está aprobado, el contrato **no**
exige `1..=100`. Una implementación que usara otro rango pasaría igualmente los
seis escenarios. Si Pablo quiere que el rango sea exigible, eso se decide en una
revisión del contrato —un escenario nuevo, aprobado como tal en un C2
posterior—, no dándolo por supuesto en esta página.

El contrato tampoco obliga a una técnica para controlar la aleatoriedad. La
[guía oficial de `rand`](https://rust-random.github.io/book/quick-start.html)
documenta generadores con semilla fija para reproducibilidad. Usarlos o no, y
dónde separar lógica comprobable de I/O, son decisiones de diseño de Pablo que
el review evaluará después de C2. Publicar el secreto para facilitar una prueba
rompería el propio juego.

## 8. Fuente complementaria: aquí el libro gana

> Añadido el **9 de agosto de 2026**, cuando el repositorio incorporó una
> [segunda fuente](/LibroRustAprender/comprehensive-rust/). Este apartado es
> **aditivo**: no corrige ni reescribe nada de lo de arriba, que sigue siendo el
> material sobre el que Pablo está implementando. Existe porque el checkpoint C1
> pasa a exigir que cada nota responda qué aporta el curso — y **«no aporta
> nada» es una respuesta válida**. Para este capítulo, es la respuesta correcta.

Comprehensive Rust **no tiene equivalente de este capítulo**. En su índice no
existe ningún tutorial guiado del tipo «construye un programa completo desde
cero»: lo que hay son piezas sueltas del mismo material —`match`, `loop`,
`Result`— repartidas por cuatro días distintos. El propio curso aplaza el trabajo
con dependencias hasta su último día.

Y hay cuatro cosas que el libro enseña en este capítulo y que **no se encontraron
en ninguna página del curso**:

| Lo que enseña el libro aquí | Por qué importa para el ejercicio |
| --- | --- |
| Que `0.8.5` en `Cargo.toml` es en realidad `^0.8.5` | Es la razón de que Cargo actualice a `0.8.6` pero no a `0.9.0` — y lo que hay que entender antes de fijar la línea de `rand`. |
| El papel de `Cargo.lock` en construcciones reproducibles | Cargo usa las versiones fijadas hasta que le digas otra cosa; es lo que hace que la CI compile lo mismo que la máquina de Pablo. |
| El ciclo de lectura de la entrada estándar | El eje entero del ejercicio: leer, recortar, convertir, comparar. |
| El *shadowing* para reconvertir un `String` en un entero conservando el nombre | La técnica que el §3 de esta nota ya explica, y que el curso no presenta en este contexto. |

:::tip[Conclusión operativa, sin rodeos]
**Para el Capítulo 2, la fuente es el libro.** No hay que abrir el curso, ni
buscar en él refuerzo que no está. Cambiar de fuente aquí solo cuesta tiempo.

El curso empieza a compensar —y mucho— a partir del Capítulo 3, y sobre todo en
el 4, el 9, el 10, el 16 y el 17. El veredicto capítulo a capítulo está en el
[mapa entre las dos fuentes](/LibroRustAprender/comprehensive-rust/mapa/).
:::

Un único apunte del curso que sí es aplicable ya, y que no cambia nada del
contrato: su sección de manejo de errores enseña `thiserror` y `anyhow`, que el
libro **no menciona en ningún capítulo**. No hacen falta para este ejercicio —una
dependencia más sería alcance que el contrato no pide— pero sí explican qué se usa
de verdad en producción para lo que aquí se resuelve a mano. Queda anotado para
el Capítulo 9, que es donde toca:
[lo que el libro no da](/LibroRustAprender/comprehensive-rust/lo-que-el-libro-no-da/).

## Plan de implementación después de C2

C2 ya está cerrado, así que el punto de partida es el contrato aprobado tal
cual: los cambios de requisito, si los hubiera, van por una revisión del
contrato, no por el código.

Una advertencia antes de la lista, aprendida a base de romperlo. La versión
anterior de esta página decía «crear el crate y añadirlo al workspace junto con
su primer `src/main.rs` en el mismo commit, para no dejar la CI con un miembro
incompleto». Eso es cierto, pero está incompleto, y seguirlo directamente sobre
`main` dejó la CI en rojo de verdad (run `31204710953`). El motivo es la guarda
C4: mientras el capítulo no tiene `Cargo.toml`, la guarda ve la spec aprobada,
avisa y no bloquea; en cuanto ese `Cargo.toml` existe, pasa a exigir un test por
cada escenario `@sN` —y en ese primer commit esos tests todavía no existen—.
El andamiaje se revirtió de `main` y vive ahora en la rama `capitulo-2`.

1. Trabajar en una **rama de capítulo** (`capitulo-2`), nunca directamente sobre
   `main`. El commit que activa el crate deja el capítulo a medias por
   definición, y `main` tiene que quedarse en verde.
2. En esa rama, crear el crate con `cargo init` dentro de
   `chapters/ch02-guessing-game/` —el directorio ya existe por su `features/`,
   así que `cargo new` fallaría— y añadirlo a los `members` del `Cargo.toml`
   raíz junto con su primer `src/main.rs` en el mismo commit, para no dejar el
   workspace con un miembro incompleto.
3. Añadir una sola dependencia `rand` y su `Cargo.lock` resuelto.
4. Implementar tú el juego y sus tests, manteniendo comprobables los seis
   escenarios aprobados.
5. Pasar la batería completa **en local** antes de publicar nada: `cargo fmt`,
   Clippy, build, los dos grupos de tests y la guarda C4
   (`.github/scripts/verificar-cobertura-c4.sh`). Es el paso que evita descubrir
   en la CI lo que ya se podía saber en la propia máquina.
6. Abrir el Pull Request de `capitulo-2` a `main`, dejar que la CI lo verifique
   en limpio (C6) y pedir sobre él el review estricto C5.

## Contrato aprobado: qué se mantiene fijo

- Los mensajes observables se conservan en inglés, como en el libro.
- La entrada no numérica no muestra feedback de comparación y permite seguir.
- EOF termina con código `0`, en vez de producir un bucle o un *panic*.
- La spec no fuerza un API de `rand` ni una técnica de aleatoriedad.
- **El rango `1..=100` no es exigible por el contrato**, aunque la teoría y el
  libro lo den por supuesto: solo aparece en la descripción del `Feature`, que
  la propia cabecera declara no vinculante. Queda anotado como cabo suelto en
  `progress/current.md`, para decidirlo a propósito en vez de por descuido.

El siguiente hito es C3: la implementación de Pablo y sus tests, en la rama
`capitulo-2`. Después se hará la revisión estricta C5 y la verificación C6 en
GitHub Actions, sobre el pull request que cierra el capítulo.
