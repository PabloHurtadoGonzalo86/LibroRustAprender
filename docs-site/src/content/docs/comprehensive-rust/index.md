---
title: Comprehensive Rust (Google)
description: "La segunda fuente de este repositorio: qué es el curso de Google, qué licencias tiene, cómo se usa aquí y por qué su versión en español no puede ser la referencia canónica."
sidebar:
  order: 1
---

Desde el **9 de agosto de 2026**, este repositorio trabaja con **dos fuentes**, no
con una. La primera sigue siendo *[The Rust Programming
Language](https://doc.rust-lang.org/book/)*, el libro oficial: es la que marca el
temario, la numeración de capítulos y el orden de los ejercicios. La segunda es
**[Comprehensive Rust](https://google.github.io/comprehensive-rust/)**, el curso
de Rust del equipo de Android de Google, y entra con un papel muy concreto:
**explicar el porqué donde el libro solo enuncia el qué**.

El motivo de incorporarla lo puso Pablo, y conviene dejarlo escrito porque
justifica todo lo que hay en esta sección: el libro oficial, siendo correcto,
resulta *poco explicativo* en varios de sus capítulos centrales. Esta sección
existe para medir esa afirmación en vez de repetirla — el
[mapa capítulo a capítulo](/LibroRustAprender/comprehensive-rust/mapa/) dice, uno
por uno, qué añade el curso a cada capítulo del libro, y
[lo que el libro no da](/LibroRustAprender/comprehensive-rust/lo-que-el-libro-no-da/)
recoge los huecos ordenados por lo que valen para trabajar de Rust Engineer.

## Qué es exactamente

Es un curso presencial de varios días, publicado como libro de mdBook. Lo dice su
propio repositorio, literal:

> This repository has the source code for Comprehensive Rust 🦀, a multi-day Rust
> course developed by the Android team.

No es documentación normativa de Rust. Es material didáctico de una empresa, y esa
diferencia importa para el orden de precedencia que se fija más abajo. Su
estructura real, descargada de su
[`src/SUMMARY.md`](https://raw.githubusercontent.com/google/comprehensive-rust/main/src/SUMMARY.md)
el 9 de agosto de 2026, tiene **579 entradas** repartidas así:

| Bloque | Qué es | Dónde está aquí |
| --- | --- | --- |
| **Rust Fundamentals** | Cuatro días, cada uno partido en mañana y tarde | [Día 1](/LibroRustAprender/comprehensive-rust/dia-1/) · [Día 2](/LibroRustAprender/comprehensive-rust/dia-2/) · [Día 3](/LibroRustAprender/comprehensive-rust/dia-3/) · [Día 4](/LibroRustAprender/comprehensive-rust/dia-4/) |
| **Android** | Media jornada: AOSP, AIDL, interoperabilidad con C, C++ y Java | [Profundizaciones](/LibroRustAprender/comprehensive-rust/profundizaciones/) |
| **Chromium** | Media jornada: Rust dentro de un monorepo C++ con `gn`/`ninja` | [Profundizaciones](/LibroRustAprender/comprehensive-rust/profundizaciones/) |
| **Bare-metal** | Jornada completa: `no_std`, microcontroladores, procesadores de aplicación | [Profundizaciones](/LibroRustAprender/comprehensive-rust/profundizaciones/) |
| **Concurrency** | Jornada completa: hilos y canales por la mañana, `async` por la tarde | [Profundizaciones](/LibroRustAprender/comprehensive-rust/profundizaciones/) |
| **Idiomatic Rust** | Diseño de API, sistema de tipos y polimorfismo | [Profundizaciones](/LibroRustAprender/comprehensive-rust/profundizaciones/) |
| **Unsafe** | Precondiciones de seguridad, *soundness*, `MaybeUninit`, `Pin`, FFI | [Profundizaciones](/LibroRustAprender/comprehensive-rust/profundizaciones/) |

Cada segmento de los días de fundamentos termina en un **ejercicio con solución
publicada**. Eso tiene una consecuencia directa para el método de este
repositorio, y está dicha sin rodeos en
[Cómo se usa aquí](#cómo-se-usa-aquí-y-cómo-no).

## Qué asume de quien lo lee

El curso declara su público y sus no-objetivos por escrito, cosa que conviene
saber antes de usarlo como material de estudio. Está pensado para ingenieros con
experiencia previa —hace comparaciones con C, C++, Python y JavaScript— y para
impartirse en clase, no para autoestudio. Y uno de sus no-objetivos remite
justamente al libro:

> Learning how to develop macros: please see the Rust Book and Rust by Example
> instead

O sea: la relación entre las dos fuentes no la inventa este repositorio. El propio
curso reconoce que hay material para el que el libro es la fuente correcta.

## Orden de precedencia entre las dos fuentes

Esta es la parte operativa, y es una regla, no una preferencia estética. Cuando
las dos fuentes digan cosas distintas sobre un hecho técnico:

1. **Manda la documentación normativa de Rust** — `doc.rust-lang.org` (la
   biblioteca estándar, la Referencia, el Cargo Book) y `docs.rs` para cualquier
   crate. Esto no cambia.
2. **Después, el libro oficial**, que es el que fija el temario de este
   repositorio.
3. **Después, Comprehensive Rust**, como material didáctico de terceros.
4. **Y por encima de los tres, lo que de verdad compila en esta máquina.** La
   regla de `CLAUDE.md` sigue intacta: si algo no se puede confirmar contra
   documentación oficial o contra una ejecución real, se dice que no se pudo
   confirmar en vez de inventarlo.

Hay un caso en el que el curso gana por antigüedad de la información, y merece la
pena tenerlo presente: el curso recoge cambios del lenguaje posteriores al texto
del libro. El ejemplo verificado es `unsafe extern`, donde el curso dice literal
que *«Rust used to consider all extern functions unsafe, but this changed in Rust
1.82 with `unsafe extern` blocks»*. En un choque así no gana ninguna de las dos
por jerarquía: gana la que se pueda confirmar contra la documentación normativa y
contra el compilador instalado.

## Licencias, dichas con precisión

Esta parte se investigó a fondo porque es fácil equivocarse, y de hecho **el
propio curso se contradice a sí mismo**. Todo lo que sigue está descargado y
verificado el 9 de agosto de 2026.

El `README.md` del repositorio declara una mezcla de dos licencias, literal:

> This project is licensed under a mix of the Apache License 2.0 and the Creative
> Commons Attribution 4.0 International License.

Y reparte así:

- **Código** — `Apache-2.0`. Incluye, y esto es lo que sorprende, **los ejemplos
  de código incrustados dentro de los `.md`**: *«All source code files and code
  examples embedded in the documentation»*. Un mismo archivo `.md` llega a llevar
  dos identificadores SPDX distintos: `CC-BY-4.0` en su cabecera y `Apache-2.0` en
  el bloque de código de dentro.
- **Contenido** — `CC-BY-4.0`. Los `.md`, la documentación y las imágenes.

El titular es **Google LLC**. No figura en el archivo `LICENSE`, que conserva sin
rellenar el marcador de posición del apéndice estándar de Apache
(`Copyright [yyyy] [name of copyright owner]`); aparece en las cabeceras de los
archivos concretos, y con año variable — 2023 en unos, 2022 en otros. No hay
archivo `NOTICE` (404 comprobado), así que la condición 4(d) de la Apache-2.0 no
se activa.

:::caution[Tres avisos que no se ven leyendo el sitio publicado]
**1. El reparto de licencias es reciente.** El relicenciamiento a CC BY 4.0 son
commits del **17 de febrero de 2026** (*«Relicense documentation and content to CC
BY 4.0»*). Antes de esa fecha todo el curso, documentación incluida, era solo
Apache-2.0. Cualquier copia o cita anterior se rige por Apache-2.0.

**2. El propio curso se contradice.** La página de créditos, `src/credits.md`,
sigue afirmando que *todo* el material es Apache 2.0, sin mencionar CC BY — y esa
es **la única declaración de licencia que ve quien lee el sitio publicado**, en
inglés y en español. La cadena «Creative Commons» aparece cero veces en las
páginas publicadas. Ironía documental: ese mismo archivo lleva `CC-BY-4.0` en su
propia cabecera SPDX.

**3. Hay más de dos licencias.** El directorio `third_party/` segrega material
ajeno: `third_party/cxx` es de dtolnay bajo MIT o Apache-2.0 a elección, y
`third_party/mdbook` contiene `book.js` e `index.hbs` bajo **Mozilla Public
License 2.0**, que es copyleft débil por archivo. Eso afecta a quien replique el
sitio renderizado, no a quien lo cite. La API de GitHub, por cierto, detecta el
repositorio como una sola licencia, `Apache-2.0`, y no refleja la mezcla.
:::

### Qué obliga eso a este repositorio

Distinguir lo que la licencia **exige** de lo que es **buena práctica**, porque no
es lo mismo:

- **Lo que no dispara ninguna obligación.** Enlazar el curso y explicar sus ideas
  con palabras propias no es *Share* en el sentido de la CC BY 4.0, que define ese
  acto como proveer material *«by any means or process that requires permission
  under the Licensed Rights»*. Resumir un concepto de Rust con redacción propia no
  requiere permiso de copyright. Ahí no hay obligación legal que cumplir.
- **Lo que sí la dispara.** Reproducir literalmente su prosa o sus ejemplos de
  código. Las citas literales de esta sección van entrecomilladas, en su inglés
  original y con enlace a su página; los ejemplos de código del curso **no se
  copian aquí**, ni siquiera parcialmente.
- **Un error frecuente que conviene no cometer.** CC BY 4.0 **no exige el
  título**. El esquema TASL (*Title, Author, Source, License*) es una
  recomendación de buenas prácticas de Creative Commons, no el texto de la
  licencia; el título dejó de ser obligatorio precisamente en la versión 4.0. Lo
  que la 4.0 exige (§3(a)(1)) son cinco elementos *«if it is supplied by the
  Licensor»*, más indicar si se modificó el material y bajo qué licencia está.
- **Lo que hace este repositorio de todos modos.** La atribución completa está en
  [`LICENSE-THIRD-PARTY`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/LICENSE-THIRD-PARTY),
  con las cuatro licencias en juego separadas. Se hace aunque estrictamente no
  haga falta, por el mismo criterio que ya se aplicó al material de Cenit Digital
  y de Apollo: es más barato atribuir de más que descubrir tarde que faltaba.

Nada de esto es asesoramiento legal: es la lectura literal de los archivos
descargados el 9 de agosto de 2026 de la rama `main`, que puede cambiar.

## La versión en español: por qué no es la fuente canónica

Este apartado corrige, sobre evidencia medida, la decisión inicial de enlazar el
español como fuente principal. **La traducción existe y es buena, pero no es el
curso actual.**

El mecanismo lo documenta el propio proyecto: al publicar una traducción,
*«we `git restore` the `src/` and `third_party/` directories at the repository
root back to the date listed in the POT-Creation-Date header of the
translation»*. Y el `POT-Creation-Date` del catálogo español es
**`2024-07-19T19:45:30Z`**. Es decir, el sitio en español no es una versión
retrasada por descuido: **por diseño sirve el curso tal como estaba el 19 de julio
de 2024.**

Lo medido, descargando las páginas una a una:

| Hecho | Dato verificado |
| --- | --- |
| Cobertura de páginas | **338 de 562** páginas del curso vigente (60,1 %) |
| Secciones enteras ausentes | **Idiomatic Rust** y **Unsafe** — las dos más valiosas para empleabilidad |
| Mensajes que se renderizan en inglés | **241 de 3.614** (6,67 %): 116 sin traducir y 125 marcados `fuzzy` |
| Páginas obsoletas aún servidas | **7** responden 200 en `/es/` y 404 en el sitio inglés actual |
| Páginas con el cuerpo íntegro en inglés | Al menos 8, con el **título traducido**, que es lo que engaña |

El informe oficial del propio curso confirma la cifra: para `es` da 3.614
mensajes totales, 3.372 traducidos, 125 *fuzzy* y 116 sin traducir — **93,3 %**.
Y las entradas `fuzzy` **no se publican**: se renderizan en inglés. Lo dice
`TRANSLATIONS.md` del propio proyecto.

Agravante: el español **no** figura en la lista de «Traducciones incompletas» del
sitio, así que se presenta como completa. La única advertencia que sí existe es la
de su propia portada, que remite al inglés como la versión más reciente.

:::note[Cómo se enlaza aquí, en consecuencia]
- **Los enlaces a segmentos concretos van al sitio en inglés.** Es el único que
  garantiza que la página existe y que dice lo que el curso dice hoy.
- **El español se enlaza como apoyo de lectura, en un solo sitio y con la
  salvedad delante** — el enlace es
  <https://google.github.io/comprehensive-rust/es/>. Sirve, y muy bien, para los
  días 1 a 4 de fundamentos, que es donde la traducción está más completa; no
  sirve para Idiomatic Rust ni para Unsafe, que sencillamente no están.
- **Toda la teoría de este repositorio se sigue escribiendo en español**, que es
  lo que la regla del repositorio pide de verdad. Que la fuente se lea en inglés
  no cambia eso.
:::

## Cómo se usa aquí, y cómo no

El curso **no** cambia el método. Cambia el material de lectura, y en un solo
sentido: da más explicación donde el libro es escueto.

Lo que sí:

- La teoría de cada capítulo puede citar y contrastar las dos fuentes. El
  checkpoint **C1** de [`CHECKPOINTS.md`](/LibroRustAprender/metodo/checkpoints/)
  pasa a admitir Comprehensive Rust como fuente verificable, con el orden de
  precedencia de arriba.
- Esta sección documenta el curso entero, mapeado contra el temario del libro.

Lo que no, y esto es lo importante:

:::danger[Los ejercicios del curso traen la solución publicada. Aquí no se usan como ejercicio.]
Cada segmento de los días de fundamentos termina en `Exercise:` seguido de
`Solution`. Ese formato es incompatible con
[la regla no negociable de este repositorio](/LibroRustAprender/metodo/limites/):
el código de los ejercicios lo escribe Pablo, y un ejercicio cuya solución está a
un clic no enseña lo que este repositorio quiere enseñar.

Así que los ejercicios del curso se tratan como **material de lectura sobre qué
tipo de problema plantea cada tema**, nunca como el ejercicio del capítulo. El
ejercicio del capítulo lo sigue definiendo un contrato Gherkin aprobado por
Pablo, y lo sigue implementando él. Si alguna vez un ejercicio del curso inspira
un contrato de aquí, el contrato se redacta desde cero y se dice de dónde salió la
idea — nunca se copia el enunciado ni, mucho menos, su solución.
:::

## Qué NO cubre el curso

Dicho para no buscar en el sitio equivocado:

- **Definir macros.** El propio curso lo remite al libro: *«The course does not
  cover defining macros»*. Solo enseña a usar `println!`, `format!`, `dbg!` y
  `todo!`.
- **El Capítulo 2 del libro.** No hay ningún tutorial guiado tipo «construye un
  programa completo desde cero». Para el juego de adivinanza, la mejor fuente es
  el libro, y por bastante margen.
- **Publicar en crates.io**, los perfiles de release personalizados y los
  workspaces como tema propio.
- **El proceso de RFC** y la mecánica de `nightly` que sí desarrolla el Apéndice G.

## Fuentes de esta página

Todo lo anterior se descargó y verificó el **9 de agosto de 2026**:
[repositorio](https://github.com/google/comprehensive-rust) ·
[`src/SUMMARY.md`](https://raw.githubusercontent.com/google/comprehensive-rust/main/src/SUMMARY.md) ·
[`README.md`](https://raw.githubusercontent.com/google/comprehensive-rust/main/README.md) ·
[`LICENSE`](https://raw.githubusercontent.com/google/comprehensive-rust/main/LICENSE) ·
[`LICENSE-CC-BY`](https://raw.githubusercontent.com/google/comprehensive-rust/main/LICENSE-CC-BY) ·
[`TRANSLATIONS.md`](https://raw.githubusercontent.com/google/comprehensive-rust/main/TRANSLATIONS.md) ·
[`third_party/README.md`](https://raw.githubusercontent.com/google/comprehensive-rust/main/third_party/README.md) ·
[informe de traducción](https://google.github.io/comprehensive-rust/translation-report.html) ·
[sitio publicado](https://google.github.io/comprehensive-rust/) ·
[sitio en español](https://google.github.io/comprehensive-rust/es/).
