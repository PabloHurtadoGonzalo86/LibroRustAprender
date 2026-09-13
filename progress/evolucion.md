# Registro de evolución

Bitácora **append-only** de cambios de método y de proceso en este
repositorio — no de capítulos del libro (eso es `progress/history.md`).
Aquí se anotan cosas como: cambios en `CLAUDE.md` o `CHECKPOINTS.md`,
ajustes de la CI o de los workflows de GitHub Actions, o propuestas del
ciclo de auto-mejora (`.github/workflows/auto-mejora.yml`).

Formato de cada entrada: `fecha — resumen del cambio — enlace al PR`. Las
entradas se ordenan de más reciente a más antigua, la más nueva arriba.
Nunca se borran ni se reescriben entradas anteriores; una corrección se
añade como entrada nueva.

## Entradas

- **2026-09-13** — **Cuarta corrección de la misma atribución en la nota del
  Capítulo 1, y esta vez completa.** Tarea 2 de auto-mejora: con el Capítulo 2
  en curso (excluido de revisión, ver `progress/current.md`), tocaba revisar
  `ch00-introduccion.md` y `ch01-getting-started.md`, los dos capítulos que
  llevaban desde el 2026-08-09 sin pasar por esta tarea. `ch00` se comprobó
  íntegro contra `Benefits of Rust` y `What is Rust?` de Comprehensive Rust
  (fetch directo): sin cambios. `ch01` sí tenía un problema real, y no era
  nuevo: el párrafo "3. Por qué `println!` es macro y no función" atribuía a
  la página [Macros](https://google.github.io/comprehensive-rust/control-flow-basics/macros.html)
  del curso la razón de que Rust no admite sobrecarga, argumentos por defecto
  ni parámetros variádicos — algo que esa página no dice.
  **Este mismo párrafo ya se había "corregido" tres veces antes**, en tres
  ramas que nunca se fusionaron a `main` (siguen ahí, sin PR fusionada):
  `auto-mejora/2026-08-11-revision-docs` (commit `b9b27a7`),
  `auto-mejora/2026-08-16-revision-docs` (commit `e88be8b`) y
  `auto-mejora/2026-09-07` (commit `08924da`). Las tres llegaron a la misma
  conclusión a medias: que la razón no está en ninguna página del curso y hay
  que marcarla entera como aportación propia de la nota. **Es una conclusión
  incompleta** — ninguna de las tres comprobó la página
  [Functions](https://google.github.io/comprehensive-rust/control-flow-basics/functions.html),
  que sí contiene la frase, literal: *"Overloading is not supported"* y
  *"Default arguments are not supported. Macros can be used to support
  variadic functions."* Verificado con `WebFetch` en esta pasada. La
  corrección de hoy cita `Functions` para el hecho y `Macros` para la vía de
  escape (incluida su nota para instructores, *"is not especially critical"*,
  que las tres ramas anteriores sí habían encontrado), y dice explícitamente
  que el hilo que conecta ambas páginas es de esta nota, no del curso.
  **Aviso para Pablo, no solo para el registro:** que la misma corrección se
  proponga cuatro veces sin fusionarse ninguna sugiere que conviene revisar
  qué está pasando con esas tres Pull Requests — si siguen abiertas, se
  perdieron, o se cerraron sin fusionar — antes de que la quinta pasada
  vuelva a tropezar con lo mismo. PR de esta entrada: por confirmar al
  abrirse.

- **2026-08-09** — **Un service worker huérfano de otro sitio del mismo dominio
  llevaba meses sirviendo este sitio desde su caché.** El síntoma que lo destapó
  era doméstico: había que pulsar Ctrl+F5 *cada vez* para ver un cambio
  publicado. La hipótesis obvia era la caché HTTP —GitHub Pages sirve todo con
  `Cache-Control: max-age=600`, medido— y **era falsa**: Astro pone hash en el
  nombre de cada asset, así que un HTML nuevo apunta a archivos que el navegador
  no tiene y está obligado a pedirlos. La causa real solo se vio inspeccionando
  el navegador de Pablo con la extensión de Chrome: un service worker **activo y
  controlando** estas páginas, con script `https://pablohurtadogonzalo86.github.io/sw.min.js`
  y ámbito **`/`** —la raíz del dominio—, sirviendo desde una caché
  `chirpy-1762188518` con 135 URLs, 26 de ellas de `/LibroRustAprender/`. No es
  de este sitio: es del blog personal de Pablo, hecho con `jekyll-theme-chirpy`,
  que registra su worker en la raíz. **El ámbito de un service worker es un
  prefijo de ruta, no un sitio**, así que se tragaba un proyecto sin relación
  alguna con él. Y lo que lo volvía eterno: `sw.min.js` ya devolvía **404** desde
  hacía meses, pero borrar el archivo **no desinstala** un worker registrado —la
  especificación solo borra el registro si no había worker previo, así que con
  uno activo la actualización simplemente fracasa y el registro sobrevive.
  Arreglado desregistrándolo y vaciando su caché, con medición antes y después:
  el documento pasó de **0 bytes transferidos** (todo de caché) a 25.357 desde la
  red, y de 18 de 19 subrecursos servidos de caché a **0 de 19**, con recarga
  normal. **Lecciones que quedan documentadas** en la página nueva
  `docs-site/.../referencia/cache-y-service-workers.md`: (1) el `max-age=600` de
  GitHub Pages **no se puede cambiar** —un ingeniero de GitHub lo confirmó en su
  foro en 2023 y 2024, y la única forma soportada de fijar cabeceras está
  documentada solo para Enterprise Server—; (2) **Ctrl+F5 ni siquiera vence al
  CDN**: medido, una petición normal, una con `no-cache` y una con `no-store`
  devolvieron las tres la misma copia de Fastly con el mismo `Age` y `X-Cache:
  HIT`, porque el RFC 9111 define el `no-cache` de petición como una *preferencia*
  del cliente; (3) F5 normal **sí basta**, porque el origen responde 304 y la
  recarga normal revalida el recurso principal, que es el único que importa con
  assets con hash; (4) el bfcache es otra cosa y ni F5 ni desactivar la caché lo
  evitan; (5) el flujo correcto es `npm run dev`, no mirar el sitio publicado.
  **Prevención, investigada leyendo el código de Chirpy v7.4.1 y refutada antes
  de darla por buena:** la premisa inicial era errónea — `pwa.cache.deny_paths`
  **no impide interceptar**, solo impide cachear (`event.respondWith()` es
  incondicional y `caches.match()` va antes de que `verifyUrl()` se evalúe). El
  plan corregido son cuatro pasos con su orden justificado, el valor exacto
  (`"/LibroRustAprender"`, con barra inicial, **sin** barra final porque la ruta
  sin barra responde 301, y respetando mayúsculas porque es un `startsWith()`), y
  la verificación por `curl` sin la cual el primer paso es inerte. Se descartó
  explícitamente añadir un service worker propio a este sitio para aislarlo:
  funcionaría —ganaría por prefijo más largo— pero reintroduce justo la clase de
  problema que causó todo esto. **De regalo, dos hallazgos**: el blog de Pablo
  está mal desplegado (Pages en «Deploy from a branch» con `.nojekyll`, sirviendo
  el código fuente en crudo y publicando su `_config.yml` entero, mientras el
  workflow de Chirpy se ejecuta con éxito sin que nadie use su salida), y el pie
  «Última actualización» de este sitio mentía en todas las páginas — ver la
  entrada siguiente. **El blog es otro repositorio y no se ha tocado**: la receta
  queda escrita para que la aplique Pablo. PR #3.

- **2026-08-09** — **El pie «Última actualización» mostraba la fecha del último
  despliegue en todas las páginas, no la de cada archivo.** Medido sobre el sitio
  publicado: la Introducción, «Los límites de Claude» y el Glosario declaraban
  las tres exactamente `2026-08-09T13:03:02.000Z` —el instante del merge del
  PR #1— cuando `limites.md` no se tocaba desde el 2026-08-07. Causa:
  `actions/checkout` clona con `fetch-depth: 1` por defecto, y Starlight saca esa
  fecha del historial de git; con un solo commit en el clon, git solo puede
  atribuir ese commit a todos los archivos. Su documentación avisa del choque:
  *«this feature relies on your repository's Git history and may not be accurate
  on some deployment platforms performing shallow clones»*. Arreglado con
  `fetch-depth: 0` en `docs-deploy.yml`. No es cosmético: como el `max-age=600`
  de GitHub Pages no se puede cambiar, esa fecha es la única señal fiable dentro
  de la propia página para distinguir «esto no ha cambiado» de «estoy viendo una
  copia vieja». PR #2.

- **2026-08-09** — **El repositorio pasa a tener dos fuentes de teoría: se
  incorpora [Comprehensive Rust](https://github.com/google/comprehensive-rust)
  (Google) junto al libro oficial.** Lo pidió Pablo, y el motivo consta porque
  justifica el alcance: el libro, siendo correcto, le resulta *poco explicativo*
  en varios capítulos centrales. **El libro no pierde nada**: sigue fijando el
  temario, la numeración y los ejercicios. El curso entra a explicar el porqué
  donde el libro enuncia el qué. **Se fija un orden de precedencia como regla, no
  como preferencia** (`CLAUDE.md`, sección nueva "Las dos fuentes"):
  (1) documentación normativa de Rust, (2) el libro, (3) el curso —que es
  material didáctico de una empresa, no documentación normativa—, y por encima de
  los tres, lo que de verdad compila en la máquina. **Cambio en el método:** el
  checkpoint **C1 gana tres casillas** — consultar la fuente complementaria y
  recoger lo que aporte **o decir por escrito que no aporta nada**, y resolver
  explícitamente las discrepancias entre fuentes en vez de elegir una en
  silencio. Que «no aporta nada» sea una respuesta válida no es una escapatoria:
  es literalmente el caso del Capítulo 2, cuya nota ahora lo dice y lo argumenta
  con cuatro cosas que el libro enseña y el curso no. **Investigación previa:**
  12 agentes, 877k tokens y 411 llamadas de herramienta, con una fase adversarial
  cuyo único trabajo era refutar a la anterior. Produjo tres correcciones que
  cambian el resultado, y las tres importan:
  **(1)** *La traducción al español no se puede usar como fuente canónica*, en
  contra de lo que Pablo había elegido de partida. No es una versión retrasada
  por descuido: la infraestructura de publicación del curso retrocede el fuente a
  la fecha del `POT-Creation-Date` del catálogo antes de compilar cada idioma, y
  el del español es `2024-07-19`. Medido descargando las páginas una a una: cubre
  **338 de 562** páginas del curso vigente, le faltan las secciones enteras
  *Idiomatic Rust* y *Unsafe*, sirve **7 páginas que el curso ya eliminó**, y el
  6,67 % de sus mensajes se renderiza en inglés (116 sin traducir + 125 marcados
  `fuzzy`, que **no se publican**). Agravante: el español **no** figura en la
  lista de "traducciones incompletas" del sitio, así que se presenta como
  completa. Decisión: los enlaces a segmentos van al sitio **en inglés**; el
  español se enlaza en **un solo sitio**, como apoyo de lectura y con la salvedad
  delante. La teoría de aquí se sigue escribiendo en español, que es lo que la
  regla pedía de verdad.
  **(2)** *Las licencias son cuatro, no una, y el propio curso se contradice.*
  Su `README` reparte Apache-2.0 para el código —incluidos **los ejemplos
  incrustados dentro de los `.md`**, de modo que un mismo archivo lleva dos
  identificadores SPDX— y CC BY 4.0 para el contenido. Pero su página de
  créditos, `src/credits.md`, sigue afirmando que **todo** es Apache 2.0, y esa
  es la única declaración de licencia que ve quien lee el sitio publicado, en
  inglés y en español. Además su `third_party/` trae material de dtolnay
  (MIT/Apache-2.0) y de mdBook (**MPL-2.0**, copyleft débil), y la API de GitHub
  reporta el repositorio como una sola licencia, `Apache-2.0`. El
  relicenciamiento a CC BY es reciente: commits del **2026-02-17**; antes todo era
  Apache-2.0. Todo eso queda en `LICENSE-THIRD-PARTY`, con las cuatro licencias
  separadas.
  **(3)** *Un error de atribución que estuvo a punto de colarse:* CC BY 4.0 **no
  exige el título**. El esquema TASL (título, autor, fuente, licencia) es una
  recomendación de buenas prácticas de Creative Commons, no el texto de la
  licencia — el título dejó de ser obligatorio precisamente en la 4.0. Lo que
  exige la 4.0 son cinco elementos *«if it is supplied by the Licensor»*, más
  indicar modificaciones y la licencia. Y, más de fondo: enlazar y resumir con
  palabras propias **no es "Share"** en el sentido de esa licencia, así que no
  dispara obligación ninguna; la atribución se hace igualmente, por el mismo
  criterio que ya se aplicó a Cenit Digital y a Apollo Graph.
  **Frontera nueva, que es la de siempre aplicada a una tentación más cercana:**
  cada segmento del curso termina en un ejercicio **con la solución publicada a
  un clic**. Eso es incompatible con "El rol de Claude aquí", así que sus
  ejercicios se leen como *qué tipo de problema plantea este tema* y **nunca**
  como el ejercicio de un capítulo; su código de solución no se copia a
  `chapters/` ni entero, ni a trozos, ni "adaptado". La regla queda escrita en
  `CLAUDE.md`, en el prompt de `auto-mejora.yml` y en tres páginas del sitio.
  **Lo que se añadió:** una sección nueva de ocho páginas en
  `docs-site/src/content/docs/comprehensive-rust/` (la fuente y sus licencias, el
  mapa capítulo↔segmento para los 21 capítulos y los apéndices, los cuatro días
  de fundamentos, las profundizaciones, y *Lo que el libro no da* con 25 huecos
  ordenados por prioridad profesional), un grupo nuevo en el sidebar de
  `astro.config.mjs`, una segunda tabla de progreso en `README.md`, y la sección
  de fuente complementaria en las notas de los Capítulos 0, 1 y 2. Las seis
  páginas nuevas las escribieron seis agentes en paralelo y las revisó un séptimo
  de forma independiente: **0 bloques de código del curso copiados**, 0 enlaces
  `/es/`, 41 enlaces internos comprobados contra lista blanca, y 28 de las 203
  URLs del curso descargadas como muestra sin un solo 404. **También se redactó**,
  a petición de Pablo, `progress/specs/ch02-guessing-game-revision-contrato.md`:
  una propuesta —**no aplicada**— para hacer exigible el rango `1..=100` mediante
  dos escenarios que lo fijan *desde fuera* (un intento de `0` siempre es "Too
  small!" y uno de `101` siempre es "Too big!", sea cual sea el secreto), lo que
  esquiva el problema de que el rango no es observable sin revelar el secreto. El
  `.feature` sigue `APPROVED` y **no se ha tocado**; la recomendación es no
  aplicarlo ahora, a mitad de C3. PR abierta contra `main`; sin auto-merge, como
  siempre.

- **2026-08-07** — **El trabajo de cada capítulo pasa a hacerse en una rama
  `capitulo-N`, y los jobs de la CI pasan a ser checks obligatorios.** Lo
  desencadenó un fallo real, no una revisión teórica: el commit `d0c3f28`
  —andamiaje del Capítulo 2, `cargo init` + `rand 0.10.2` + miembro nuevo del
  workspace— se comiteó a `main` y dejó la CI en rojo (run `31204710953`).
  Pasaron `fmt`, `clippy`, `build` y los dos `cargo test`; falló **solo** el
  sexto step, la guarda de cobertura C4, con `exit 1` y seis anotaciones, una
  por escenario `@sN` sin test. La causa es un choque entre dos reglas propias
  que nadie había cruzado por escrito: C2 aprueba el contrato *antes* de que
  exista código, C3 necesita el crate para empezar, y la guarda usa la
  existencia de `chapters/chNN/Cargo.toml` como señal de "ya hay código" — así
  que durante **toda** la ventana de implementación `main` no podía estar
  verde. Es la avería que la propia cabecera del script dice querer evitar
  ("una CI que falla por una razón que no es el código entrena a ignorarla").
  **La guarda no se tocó: es correcta.** Se corrigió dónde vive el trabajo en
  curso. `d0c3f28` se revirtió de `main` (`5572c30`) y se conserva íntegro en
  la rama `capitulo-2`; tras el revert los seis pasos vuelven a `exit 0` y la
  guarda entra por su rama prevista ("aprobada, pero aún no hay `Cargo.toml`.
  Se avisa, no se bloquea"). La salida no debilita nada porque la
  infraestructura ya estaba construida para esto: `ci.yml` solo dispara en push
  a `main` y en PR contra `main`, así que **un push a una rama de capítulo no
  ejecuta ningún workflow**. Doctrina, dicha sin ambigüedad para que no se lea
  como la misma avería: `main` siempre verde; una rama o un PR abierto **pueden**
  estar en rojo, y ese rojo significa "C4 todavía no está cumplido", que es
  información correcta. Se descartaron a propósito tres alternativas: un estado
  `IMPLEMENTING` que apagara la guarda (es literalmente la segunda mitad de la
  avería —"una CI que pasa sin haber comprobado nada"— y además el interruptor
  no tendría salida forzada), detectar heurísticamente el `src/main.rs` recién
  salido de `cargo init` (cubre el primer minuto de la ventana, no la ventana),
  y no comitear hasta terminar (deja sin control de versiones justo la fase
  donde más valor tiene). En el mismo cambio, **`required_status_checks`
  pasa de `null` a exigir los cuatro jobs** (`detectar workspace`, `rustfmt`,
  `clippy`, `build & test`): hasta hoy la protección de rama exigía revisión
  pero **no** que la CI estuviera verde, así que un PR en rojo se podía
  fusionar igual — comprobado por API. Como `build & test` es el job que
  contiene la guarda, **C4 pasa a ser condición de fusión**. Eso obligó a
  quitar el filtro `paths:` del trigger `pull_request` de `ci.yml`: un check
  obligatorio que nunca llega a ejecutarse no queda verde ni rojo sino
  *pendiente*, y habría dejado imposibles de fusionar los PR solo-documentación
  que abre `auto-mejora.yml`. Un job **omitido** sí vale — la documentación
  oficial de GitHub exige estado *successful*, *skipped* o *neutral* —, así que
  `detect-workspace` sigue pudiendo omitir los jobs de Rust. Límite anotado sin
  adornos: `CODEOWNERS` es `* @PabloHurtadoGonzalo86`, el propio autor de casi
  todos los PR, y GitHub no permite auto-aprobarse; con `enforce_admins`
  desactivado Pablo puede fusionar con el bypass de administrador. Para los
  bots la puerta está cerrada; para Pablo sigue siendo disciplina, no
  imposición. Commit directo, sin PR.

- **2026-08-07** — **Auditoría multi-agente del repositorio** (44 agentes, cada
  hallazgo sometido a un refutador independiente antes de darlo por bueno; 17
  sobrevivieron). Cambios que salieron de ahí, además del anterior:
  **(1)** La guarda C4 solo medía "de contrato hacia test", así que **borrar**
  un `.feature` aprobado la devolvía a verde — el interruptor que la apagaba
  dejaba de ser el marcador `Status:` (que sí falla cuando es ambiguo) y pasaba
  a ser `rm`, que no falla nunca. Añadido el bloque `2bis`, que exige la
  invariante contraria: ningún capítulo puede tener `Cargo.toml` sin ningún
  `.feature`. Al probarlo apareció un segundo agujero encadenado: un `exit 0`
  temprano cuando no existía **ningún** `.feature` en todo el repositorio dejaba
  esa comprobación inalcanzable; retirado. Probado con el repo real más cuatro
  fixtures (crate sin contrato → 1; `features/` vacía → 1; sin `chapters/` → 0;
  capítulo conceptual sin crate → 0): los cinco casos dan el código esperado.
  **(2)** `README.md` afirmaba listar "exactamente los comandos que ejecuta la
  CI" y listaba cinco de seis, omitiendo justo la guarda C4 — la trampa
  perfecta, y no hipotética: ese día los cinco documentados pasaban en local
  mientras la CI estaba en rojo por el sexto. Corregido, con el enlace al run.
  **(3)** La Tarea 2 de `auto-mejora.yml` no tenía la puerta de "no hay capítulo
  en curso" que sí tiene la Tarea 1, así que el cron diario podía abrir un PR
  reescribiendo la nota de teoría del capítulo que Pablo estuviera implementando.
  Añadida. **(4)** `guard-sensitive-paths.yml` no vigilaba `.github/scripts/`:
  un PR que neutralizara la propia guarda C4 no se etiquetaba. Añadido como
  prefijo de directorio, y probado contra 16 rutas, tres de ellas adversarias
  (`x/.github/scripts/evil.sh`, `CLAUDE.md.bak`, `.github/CODEOWNERS.bak`).
  **(5)** Las 15 páginas del sitio pedían un `favicon.svg` inexistente:
  `docs-site/public/` no existía y nunca estuvo versionado. Starlight define la
  *ruta* por defecto pero no aporta el archivo (verificado en el paquete
  instalado, `schemas/favicon.ts:16`), y `astro build` **no avisa** — salía
  `exit 0` igualmente, que es por lo que el fallo llevaba tiempo escondido.
  Creado el SVG, sin recursos externos. **(6)** La nota del Capítulo 2 decía que
  "el contrato fija el intervalo `1..=100`", y es falso: el rango solo aparece
  en la descripción del `Feature`, que la propia cabecera declara **no**
  vinculante; ninguno de los seis escenarios lo menciona. Corregido en la nota y
  anotado como cabo suelto en `progress/current.md` — el `.feature` no se tocó,
  está `APPROVED`. **(7)** Añadida a la nota la advertencia de que en
  `rand 0.10` `random_range` vive en el trait `RngExt`, no en `Rng`. La primera
  redacción afirmaba de más ("o el código no compila") y la revisión la refutó
  compilando: existe además una función libre homónima que no necesita ningún
  trait en ámbito. Reescrito sobre dos hechos medidos aquí con `cargo 1.94.1` —
  la función libre compila sin un solo `use` (`exit 0`); la forma de método con
  solo `use rand::Rng;` sale `exit 101` con `error[E0599]`, citado literalmente.
  **(8)** ~4.860 líneas de material de terceros (el skill `rust-best-practices`
  de Apollo Graph, en dos copias byte a byte) estaban trackeadas **sin
  atribución**, entradas en el commit `1379b15` mezcladas con código del
  Capítulo 1 y bajo un mensaje que no mencionaba que se estuviera vendorizando
  nada. Misma obligación legal que ya motivó este archivo el mismo día. Añadida
  la sección a `LICENSE-THIRD-PARTY`, con el ancla determinada **comparando
  árboles git** (`skills-lock.json` no registra commit ni versión) y con las dos
  licencias en juego separadas. **(9)** `.claude/settings.local.json` conservaba
  reglas de la suite de regresión de la guarda que preautorizaban
  `rm -rf chapters/*/tests`, `cp … chapters/*/src/main.rs` y
  `rm -f chapters/*/features/*` — escrituras dentro de justo lo que el candado
  de `.claude/settings.json` existe para denegar. Vaciadas. Commit directo,
  sin PR.

- **2026-08-07** — Creado `LICENSE-THIRD-PARTY` y añadida la referencia
  cruzada en la sección de licencia del `README.md`. **Es una obligación legal,
  no una cortesía**: la plantilla de la que deriva buena parte del material de
  metodología de este repositorio (los nueve subagentes, el guardián de rutas
  sensibles, el `.editorconfig` y el `.gitattributes`) está bajo licencia MIT,
  y esa licencia exige literalmente que *"the above copyright notice and this
  permission notice shall be included in all copies or substantial portions of
  the Software"*. El archivo lista qué parte deriva de qué, ancla la
  atribución al commit exacto del origen (`695e87e`), y reproduce el texto
  íntegro de la licencia. Añadidos también al `.gitignore` cuatro bloques que
  faltaban (`.env*` con su excepción, logs, `*.tsbuildinfo` de `docs-site/`, y
  `Thumbs.db`/`desktop.ini` de Windows). Commit directo, sin PR.

- **2026-08-07** — Añadida la **guarda de cobertura C4** como último step de
  `ci.yml` (`.github/scripts/verificar-cobertura-c4.sh`). Motivo: la CI podía
  pasar en verde sin haber comprobado nada. Ocurrió de verdad — el Capítulo 1
  tenía sus cuatro escenarios aprobados, cero tests, y `cargo test` imprimía
  `running 0 tests` saliendo con `0`. Es la misma avería que ya motivó el job
  `detect-workspace`, y que la propia nota del Capítulo 1 describe: *"una CI que
  pasa sin haber comprobado nada entrena a confiar en ella sin motivo"*. La
  guarda falla si un escenario `@sN` de un `.feature` **aprobado** no tiene
  ningún test cuyo nombre lo mencione; un `.feature` en borrador se ignora a
  propósito, porque todavía no debe existir código. Se añaden `**/*.feature` y
  el propio script al filtro `paths:` — aprobar una spec cambia lo que la CI
  tiene que exigir. **Probada con una suite de regresión de 37 casos** (los 5
  estados obligatorios, 5 de fronteras de token, 16 de estado de la spec y 11
  estructurales), que destapó tres defectos del primer diseño, los tres
  corregidos antes de instalarla: (1) una línea de prosa que contuviera
  `status:` rompía la CI —el rojo espurio que este repositorio prohíbe—,
  arreglado anclando el marcador al inicio del comentario; (2) el marcador
  `Status:` apagaba la guarda **en silencio** ante variantes como
  `Status: approved` en minúsculas o `Estado: APROBADO`, arreglado con cuatro
  estados donde el ambiguo **falla** en vez de ignorarse; (3) un módulo
  `mod s1_helpers` daría cobertura aparente a todos sus tests, documentado como
  límite conocido. **Límites anotados en `CHECKPOINTS.md`**: la guarda mide el
  *nombre* del test, no su aserción, así que cierra el agujero de "no hay
  ningún test" pero no el de "el test no comprueba nada" — eso sigue siendo
  trabajo del review C5. Al instalarla, la CI pasa a **rojo** en el Capítulo 1,
  que es el resultado correcto: C4 no está cumplido. Commit directo, sin PR.

- **2026-08-07** — Completadas las **nueve piezas de subagente** de la
  plantilla en `.claude/agents/` (commits `fda5054` y `0bee299`), ninguna
  omitida, según el criterio que fijó Pablo: *las adaptaciones modifican, pero
  nunca eliminan*. Cuatro se habían clasificado antes como "no aplica" y esa
  clasificación era perezosa: `tdd_craftsman` → `tdd-coach` (conserva las Tres
  Leyes y el ciclo; cambian las manos), `craftsman_lead` →
  `method-orchestrator` (orquesta el método en vez de subagentes),
  `mutation_tester` → `mutation-coach` (el concepto sin el mutador
  automatizado), y `a11y_seo_auditor` → `docs-site-auditor` — este último se
  había descartado con el argumento falso de que aquí no hay UI web, cuando
  `docs-site/` es un sitio Astro publicado en GitHub Pages. Las otras cinco:
  `judge` → `code-review-judge`, `mentor`, `gherkin-author`, `spec-partner` y
  `security-reviewer`, a este último con la checklist de aplicación web
  reescrita entera para Rust en vez de eliminada. 4.075 líneas de prompt
  adaptado. **El invariante, comprobado con grep y no supuesto**: siete de los
  nueve no tienen `Write` ni `Edit` en absoluto, y los dos que sí los tienen no
  tienen `Bash` — la única vía por la que un agente con permiso de escritura
  podría alcanzar `chapters/**/src/**` esquivando las reglas de ruta. Commits
  directos, sin PR.

- **2026-08-07** — Adoptadas dos piezas más de la plantilla, ambas adaptadas:
  `.github/workflows/guard-sensitive-paths.yml` y `.editorconfig` (commit
  `404ef95`). El guardián de rutas sensibles conserva íntegro el mecanismo del
  original —etiquetar el PR con `permissions-change` y dejar un aviso en el
  summary, **sin bloquear**; el bloqueo real sigue siendo CODEOWNERS más la
  protección de rama— y cambia la lista de rutas por las que gobiernan a Claude
  aquí: `.github/workflows/`, `.github/CODEOWNERS`, `.claude/`, `CLAUDE.md`,
  `CHECKPOINTS.md` y cualquier `.feature` de un capítulo. Se conserva
  `pull_request_target` del original, y por el mismo motivo: así corre siempre
  la versión que está en `main`, de forma que un PR no puede neutralizar al
  guardián desde su propia rama; no hace checkout ni ejecuta código del PR. Se
  conserva también el `previous_filename`, sin el cual un simple rename de una
  ruta sensible escaparía. El `.editorconfig` conserva el criterio del original
  (UTF-8, LF, newline final, sin espacios finales salvo en Markdown, 2 espacios
  por defecto) y cambia la parte por lenguaje: 4 espacios para Rust, que es el
  valor por defecto de rustfmt. No compite con `cargo fmt` —que sigue siendo la
  autoridad y lo que exige la CI—, solo hace que el archivo nazca cerca de lo
  que rustfmt va a dejar. Commit directo, sin PR.

- **2026-08-07** — Añadido `.gitattributes` (commit `15ff6b0`), adaptado del de
  `TemplateSSDUncleBob` (Cenit Digital, MIT): se conserva su criterio —LF por
  defecto, CRLF solo para scripts de Windows— y se cambia la lista de
  extensiones por las de aquí (Rust + sitio Astro). El problema era real y
  latente: con `core.autocrlf=true` y sin este archivo, `git ls-files --eol`
  daba `src/main.rs` en LF pero `hello_world.feature` y la nota del capítulo en
  **CRLF** en la copia de trabajo. El índice estaba en LF en los tres, así que
  la CI nunca llegó a romperse — pero por suerte, no por diseño. Motivo
  específico de este repositorio: `@s2` exige salida terminada en un solo LF, y
  el contrato que lo afirma no debería vivir en un archivo con finales
  ambiguos. `git add --renormalize .` produjo un diff **vacío** (cero churn) y
  `fmt`/`clippy`/`build` siguieron en verde. Commit directo, sin PR.

- **2026-08-07** — Creado `.claude/` con `settings.json` y `README.md` (commit
  `8255496`): **el primer candado técnico de la regla innegociable**. Hasta
  ahora "Claude nunca escribe el código de solución" vivía solo en el texto de
  `CLAUDE.md`; `CODEOWNERS` y la protección de rama bloquean el *merge*, no la
  *escritura*. Ahora hay reglas `deny` que actúan en la propia llamada a la
  herramienta: `Edit(/chapters/**/{src,tests,benches,examples}/**)` y
  `Bash(cargo fix *)` / `Bash(cargo clippy --fix *)` — estos dos porque
  reescriben el fuente **sin pasar por `Edit`** y esquivarían las reglas de
  ruta. La sintaxis está verificada contra la documentación oficial de Claude
  Code (se usa `Edit(...)` y no `Write(...)`, que se acepta pero nunca se
  consulta; el prefijo `/` ancla en la raíz del repositorio). **Limitación
  anotada sin adornos**: no cubre Bash, no distingue por contenido (la regla del
  `.feature` `APPROVED` sigue siendo de prompt), y las reglas se leen al
  arrancar la sesión — probado el mismo día con una sonda, que pasó, como era
  de esperar. Queda pendiente re-verificarlo en sesión nueva. Commit directo,
  sin PR.

- **2026-08-07** — Corregida la ficha de entorno de la nota del Capítulo 1 y de
  `progress/current.md` (commit `8807927`), tras una re-verificación empírica
  en la máquina real. La nota afirmaba "no hay ni un mensaje del compilador
  inventado" mientras declaraba un entorno falso: decía `rustc 1.97.1` sobre
  `x86_64-pc-windows-msvc` en Windows 11 Pro, y lo medido es `rustc`/`cargo`
  **1.94.1** sobre **`stable-x86_64-pc-windows-gnu`** en Windows 11 Home (más
  `rustup 1.28.2`, `clippy 0.1.94`, `rustfmt 1.8.0-stable`, y un
  `rustup home: C:\Users\User\.rustup` que era un *placeholder* genérico). Los
  mensajes del compilador **sí eran reales** y se reprodujeron byte a byte;
  lo que no se sostenía era la ficha y cuatro afirmaciones dependientes de la
  toolchain: los tres archivos con `.pdb` (con la toolchain activa salen dos),
  los tamaños del `.pdb` (irreproducibles aquí, retirados en vez de
  sustituidos por otros inventados), el error de `-C split-debuginfo=off` (que
  en GNU compila; el que falla es `packed`), y que MSVC "es la que está
  montada" — está instalada pero **no enlaza**, por falta del Windows SDK
  (`LNK1181`) y porque el `link.exe` de Git for Windows gana en el `PATH`.
  Checkpoint C1 reabierto y vuelto a cerrar sobre datos medidos. Commit
  directo, sin PR.

- **2026-08-07** — Documentado `cargo init` en `CLAUDE.md` y en
  `docs-site/.../metodo/que-es.md` (commit `bbb59d1`). Hueco real que bloqueó a
  Pablo: como el `.feature` se aprueba (C2) antes de que exista código,
  `chapters/chNN-<slug>/` ya existe cuando toca implementar, así que
  `cargo new` falla siempre (`destination ... already exists`, exit 101,
  verificado en local) y hace falta `cargo init`. No estaba en ningún sitio de
  `docs-site/`. Se anota generalizado a todos los capítulos, no solo al
  primero. Commit directo, sin PR.

- **2026-08-06** — Probado en vivo `auto-mejora.yml` (run `31105761148`,
  disparado a mano con `workflow_dispatch`): terminó en éxito, sin tocar el
  repositorio (correcto, con el Capítulo 1 en curso), pero con
  `permission_denials_count: 4` y sin comportamiento de apertura de PR
  verificable. Investigado contra la documentación oficial de
  `anthropics/claude-code-action`: por defecto la acción **no** abre el
  Pull Request sola (solo comitea a una rama y da un enlace para que un
  humano la cree), lo que no cumplía lo pedido. Corregido: `claude_args`
  ahora fija explícitamente las herramientas permitidas (incluida
  `WebFetch`, necesaria para verificar contra fuentes oficiales), y un
  nuevo paso de workflow abre la PR de forma determinista usando el
  `branch_name` que expone la acción, solo si esa rama tiene cambios
  reales — ya no depende de que el modelo recuerde ejecutar `gh pr
  create`. Commit directo, sin PR.

- **2026-08-06** — Acordado con Pablo un mecanismo de "material de
  referencia después de cerrar": Claude puede escribir una implementación
  alternativa comentada de un capítulo, pero solo si (1) el capítulo ya
  está cerrado del todo (checkpoint C7), (2) Pablo lo pide explícitamente
  para ese capítulo, y (3) vive fuera de `chapters/`, como página de
  `docs-site/` — nunca como crate ni `src/` paralela. No es una excepción a
  la regla de "Pablo implementa, Claude nunca" de `CLAUDE.md`: esa regla no
  se ha tocado. Documentado en `CLAUDE.md` (nueva sección "Material de
  referencia, después de cerrar el capítulo") y en
  `docs-site/.../metodo/limites.md`. Commit directo, sin PR.

- **2026-08-06** — Activada la protección de rama en `main` (require pull
  request + revisión de CODEOWNERS antes de fusionar, sin
  `enforce_admins` para no bloquear los commits directos de Pablo, sin
  force-push ni borrado de rama) — cerraba el hueco de "Defensa en
  profundidad" que `CLAUDE.md` ya señalaba como pendiente. Añadido
  `.github/workflows/auto-mejora.yml`: ciclo de auto-mejora diario
  adaptado del concepto de Cenit Digital
  ([`ciclo-virtuoso`](https://cenit-digital.github.io/DocsTemplateSSDUncleBob/evolucion/ciclo-virtuoso/)),
  deliberadamente sin la pieza de implementación autónoma de código
  (`tdd_craftsman`) que sí tiene la plantilla original — aquí el bot solo
  toca documentación, specs Gherkin en estado propuesto, y este mismo
  registro. Creado este archivo. Commit inicial de este archivo hecho
  directamente por decisión de Pablo, sin PR — no hay enlace de PR para
  esta entrada.
