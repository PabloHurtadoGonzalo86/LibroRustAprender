# Memoria de patrones

Este directorio es la memoria local de patrones de `LibroRustAprender`: el
sitio donde queda anotada, en prosa breve y verificable, cualquier decisión
de diseño, idiom de Rust o lección que haya demostrado ser realmente
reutilizable en más de un capítulo. No es un resumen de teoría —eso vive en
[`docs-site/src/content/docs/capitulos/`](../docs-site/src/content/docs/capitulos)—
ni un diario de lo que se hizo en cada sesión —eso es
[`progress/history.md`](../progress/history.md). Es específicamente el sitio
donde queda destilado **por qué se eligió un camino y no otro**, para no
tener que reconstruir el mismo razonamiento la próxima vez que aparezca una
situación parecida.

Todavía no hay ningún patrón real documentado aquí. Esa carpeta y estos
archivos son la estructura vacía —cabecera, plantilla y categorías— lista
para cuando aparezca el primer patrón que de verdad merezca quedar anotado.
No se ha inventado ningún ejemplo relleno a propósito: un patrón inventado
sería peor que no tener memoria en absoluto.

## De dónde viene la idea

Este `memoria/` está inspirado en el sistema privado de memoria
organizacional de **[Cenit Digital](https://github.com/Cenit-Digital)**,
[`SistemaDeMemoriaUncleBob`](https://github.com/Cenit-Digital/SistemaDeMemoriaUncleBob)
(repositorio privado: el enlace solo resuelve con acceso a la
organización). Es la misma Cenit Digital cuya plantilla pública,
[`TemplateSSDUncleBob`](https://github.com/Cenit-Digital/TemplateSSDUncleBob),
ya inspira —de forma deliberadamente simplificada, como recuerda
[`CLAUDE.md`](../CLAUDE.md)— la disciplina de checkpoints y de
especificación en Gherkin de este repositorio.

En el sistema original, un bot diario recorre todos los repositorios de la
organización, lee la bitácora de cada uno y propone como Pull Request como
mucho un par de patrones por vez, con un formato fijo: una cabecera con los
campos `Origen`, `Validado en` y `Categoría`, seguida de cuatro secciones
fijas —qué problema resuelve el patrón, cómo lo resuelve, por qué se
descartaron las alternativas razonables, y en qué casos no hay que
aplicarlo—. Ningún patrón entra en esa memoria sin que una persona lo revise
y lo apruebe. Esa forma —cabecera de tres campos más cuatro secciones fijas—
es exactamente lo que este `memoria/` toma prestado, y lo único que toma
prestado: el bot, el repositorio privado y el mecanismo de Pull Request se
quedan fuera, porque no encajan con lo que es este repositorio.

## Qué es distinto aquí

`LibroRustAprender` es el repositorio de aprendizaje de una sola persona, no
una organización con varios proyectos de cliente en marcha a la vez. Eso
cambia el sistema original en tres puntos concretos:

- **No hay bot ni sincronización automática.** Nadie descubre repositorios
  por la API de GitHub ni abre Pull Requests con patrones candidatos. La
  curación es manual, entre Pablo y Claude, y ocurre solo cuando de verdad
  aparece algo reutilizable —no en cada capítulo por sistema—. El
  Capítulo 0 es el ejemplo: fue puramente teórico (la Introducción del
  libro no trae ejercicio) y no dejó ningún patrón que anotar aquí; eso es
  lo esperado, no una casilla sin marcar.
- **El campo `Validado en` significa otra cosa.** En el sistema original
  apunta a la lista de repositorios de cliente donde el mismo patrón ya
  funcionó —su señal de confianza entre proyectos distintos—. Aquí, como
  solo existe este repositorio, apunta a la lista de capítulos o ejercicios
  de `LibroRustAprender` donde el patrón ha vuelto a demostrar que merecía
  la pena —su señal de confianza dentro del propio recorrido del libro.
- **No hay conexión real con Cenit Digital.** Este `memoria/` no lee ni
  escribe en `SistemaDeMemoriaUncleBob`, no tiene acceso a él y no comparte
  nada con proyectos de cliente reales. Es una imitación deliberada de la
  *forma* de ese sistema, no una integración con él. Tampoco existe aquí un
  script de sincronización equivalente: todo el contenido de `memoria/` vive
  en este mismo repositorio, así que no hay nada remoto que pueda fallar ni
  quedar desactualizado.

## Cuándo se añade un patrón, y quién decide

Un patrón no se añade por rutina al cerrar cada capítulo: se añade solo
cuando, durante la implementación o el code review, aparece algo que
claramente se va a repetir —una forma de estructurar un tipo de error, una
decisión de ownership que costó entender, una firma de función que salió
mejor gracias a un diseño concreto—. `CHECKPOINTS.md` (checkpoint C7) ya deja
constancia de esto: si un capítulo deja un patrón realmente reutilizable,
queda anotado aquí al cerrarlo; si no deja ninguno, no se fuerza nada.

Claude puede proponer y redactar el patrón candidato —es documentación del
propio repositorio, el mismo tipo de trabajo que ya hace en `docs-site/` o en
`progress/`—, pero decidir que algo merece quedar como patrón permanente es
cosa de Pablo: es su repositorio de aprendizaje, y el criterio de "esto de
verdad se va a repetir" lo pone quien está aprendiendo, no quien revisa.

## Cómo se añade un patrón

1. Copia [`PLANTILLA.md`](./PLANTILLA.md) dentro de la carpeta de categoría
   que mejor encaje (ver más abajo).
2. Nómbralo con un slug corto, en minúsculas y con guiones, que describa el
   patrón —por ejemplo,
   `memoria/ownership/preferir-prestamo-sobre-clone.md`.
3. Rellena la cabecera (`Origen`, `Validado en`, `Categoría`) y las cuatro
   secciones. Si `Validado en` solo tiene una entrada porque el patrón
   acaba de aparecer, dilo tal cual: no hay que rellenarlo de más para que
   parezca más probado de lo que es.
4. Al cerrar el capítulo que originó el patrón, menciónalo en la entrada
   correspondiente de [`progress/history.md`](../progress/history.md)
   (checkpoint C7 de [`CHECKPOINTS.md`](../CHECKPOINTS.md)).

## Categorías

Cada carpeta agrupa patrones por el área de Rust a la que pertenecen; su
propio `README.md` explica el criterio con un poco más de detalle:

- [`ownership/`](./ownership) — ownership, *borrowing* y *lifetimes*.
- [`error-handling/`](./error-handling) — manejo y modelado de errores.
- [`concurrencia/`](./concurrencia) — hilos, canales y concurrencia sin
  *data races*.
- [`tipos-y-genericos/`](./tipos-y-genericos) — genéricos, *traits* y
  modelado de datos con el sistema de tipos.
- [`rendimiento/`](./rendimiento) — rendimiento y coste real de las
  abstracciones.
- [`testing/`](./testing) — cómo se estructuran y escriben los tests.
- [`api-design/`](./api-design) — diseño de interfaces públicas de un
  *crate*.

Ninguna carpeta tiene todavía un patrón real dentro —solo el `README.md` de
categoría, porque git no versiona carpetas vacías—. Se van a ir rellenando
capítulo a capítulo, solo cuando haya algo genuino que anotar.

## Relación con el resto del repositorio

`CHECKPOINTS.md` sigue siendo la referencia única de checkpoints: este
archivo no repite su checklist, solo enlaza al checkpoint C7, que es el que
menciona `memoria/`. El sitio de documentación (`docs-site/`) ya reserva una
sección "Memoria de patrones"
(`docs-site/src/content/docs/memoria/`) para cuando este contenido se
quiera publicar ahí; hoy esa página sigue en construcción, y este
directorio en la raíz del repositorio es la fuente canónica de los
patrones, no `docs-site/`.
