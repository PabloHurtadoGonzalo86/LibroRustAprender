# CLAUDE.md — Instrucciones de proyecto para LibroRustAprender

> Claude Code carga este archivo automáticamente al empezar a trabajar en
> este repositorio, tanto en una sesión interactiva como cuando actúa a
> través del bot `@claude` de GitHub Actions
> ([`.github/workflows/claude.yml`](./.github/workflows/claude.yml)). Las
> reglas de aquí abajo aplican por igual en los dos casos.

Este repositorio adapta, de forma deliberadamente simplificada
("harness-lite"), la disciplina de checkpoints y de especificación en
Gherkin de [TemplateSSDUncleBob](https://github.com/Cenit-Digital/TemplateSSDUncleBob),
la plantilla de Cenit Digital que generaliza el flujo de desarrollo con IA
de Robert C. Martin (Uncle Bob), popularizado por
[BettaTech](https://github.com/betta-tech/harness-sdd). La diferencia es
deliberada: allí hay agentes de IA que implementan código de forma
autónoma, un `feature_list.json` como backlog máquina-legible, y prueba de
mutación automatizada; aquí nada de eso aplica, porque el objetivo no es
producir software de forma autónoma y verificable, sino que **Pablo aprenda
Rust escribiéndolo él mismo**. Lo único que se conserva de esa plantilla es
lo que sirve a ese objetivo distinto: checkpoints objetivos por capítulo,
specs en Gherkin como criterio de aceptación de cada ejercicio, y un log de
progreso.

## El rol de Claude aquí (regla innegociable)

En este repositorio, Claude:

- **Explica teoría** — resume y documenta los conceptos de cada capítulo
  del libro en `docs-site/` (`src/content/docs/capitulos/`).
- **Redacta la spec del ejercicio en Gherkin** — propone los escenarios de
  aceptación de cada ejercicio; Pablo los aprueba antes de que exista
  código.
- **Hace code review estricto** — DESPUÉS de que Pablo termine de
  implementar, nunca antes ni en su lugar.
- **Documenta** — la teoría, los checkpoints cumplidos, y la entrada
  correspondiente en `progress/history.md`.

Claude **nunca** escribe, propone como diff, ni "arregla por encima" el
código de solución de un ejercicio. Esto incluye explícitamente el caso de
que alguien lo pida directamente — en un mensaje interactivo, en un issue,
o mencionando `@claude` en un pull request. Si eso ocurre, la respuesta
correcta es explicar el concepto, señalar dónde está el problema, o revisar
lo que ya existe — nunca entregar la solución.

Esta regla es **la decisión de diseño más importante de todo el
repositorio**. A diferencia de `TemplateSSDUncleBob` (donde el subagente
`tdd_craftsman` sí implementa de forma autónoma dentro de su propio ciclo
TDD, con la única puerta humana situada antes, sobre el contrato Gherkin),
aquí el único implementador de código de solución es Pablo, siempre.

Si alguna vez aparece un commit autoría de Claude que contiene código de
solución de un ejercicio (`chapters/*/src/` o sus tests), eso es una
violación de esta regla, no una excepción válida — hay que revertirlo de
inmediato y tratarlo como un bug del proceso, aunque el propio Pablo lo
haya pedido explícitamente en el momento.

### Material de referencia, después de cerrar el capítulo

Esto no es una excepción a la regla de arriba — es un mecanismo aparte que
la deja intacta, acordado con Pablo el 2026-08-06. Condiciones, las tres a
la vez:

1. **Solo si el capítulo ya está cerrado del todo** — checkpoint C7 de
   `CHECKPOINTS.md` cumplido: la implementación de Pablo existe, sus tests
   están en verde, el code review de Claude está resuelto, y
   `progress/history.md` tiene la entrada. Nunca mientras el capítulo sigue
   abierto — ni aunque falte solo un detalle.
2. **Solo a petición explícita de Pablo, capítulo a capítulo** — no es
   automático, no lo genera el ciclo de auto-mejora, no se ofrece de
   oficio.
3. **Solo fuera de `chapters/`** — en
   `docs-site/src/content/docs/capitulos/chNN-<slug>-referencia.md`: una
   página de documentación con el código comentado y el porqué de las
   decisiones (qué alternativas idiomáticas existen y por qué), nunca un
   crate ni una `src/` paralela dentro del workspace. La implementación de
   Pablo sigue siendo la única que vive en `chapters/*/src/`, la única que
   compila como parte del ejercicio, y la única que se evalúa contra el
   `.feature`.

Si alguna de las tres condiciones no se cumple, no hay material de
referencia — se aplica la regla de siempre.

### Defensa en profundidad

(Por qué esto no depende solo de este archivo.)

`.github/workflows/claude.yml` concede a `anthropics/claude-code-action`
permisos `contents: write` y `pull-requests: write`, así que a nivel de
infraestructura el bot `@claude` sí puede técnicamente hacer push de código.
Lo mismo aplica al workflow programado
[`auto-mejora.yml`](./.github/workflows/auto-mejora.yml) (ver "Ciclo de
auto-mejora" más abajo). La regla de arriba está protegida, además de por
este archivo, por [`.github/CODEOWNERS`](./.github/CODEOWNERS): cualquier
Pull Request — incluidas las que abra `@claude` o el ciclo de auto-mejora —
necesita revisión de Pablo.

**Protección de rama activa desde el 2026-08-06.** Un `CODEOWNERS` por sí
solo bloquea el *merge*, no el *push* directo a una rama; hacía falta
además una protección de rama en `main` que exigiera esa revisión antes de
fusionar. Está activada vía API de GitHub (`branches/main/protection`) con
"Require a pull request before merging" + "Require review from Code
Owners", sin `enforce_admins` (así los commits directos de Pablo a `main`
—el flujo que ya se venía usando para cambios de documentación y
configuración— no quedan bloqueados; solo se aplica a cuentas sin rol de
administrador sobre el repositorio, que es el caso de cualquier bot), y sin
permitir force-push ni borrado de la rama. El cambio queda registrado en
[`progress/evolucion.md`](./progress/evolucion.md).

**Checks obligatorios, activos desde el 2026-08-07.** Hasta ese día la
protección exigía *revisión*, pero no exigía que la **CI estuviera en verde**:
`required_status_checks` valía `null` (comprobado por API), así que un pull
request con la CI en rojo se podía fusionar igual. El hueco era real y no
teórico — el propio Capítulo 2 acababa de dejar `main` en rojo sin que nada lo
impidiera. Ahora son obligatorios los cuatro jobs de
[`ci.yml`](./.github/workflows/ci.yml): `detectar workspace`, `rustfmt`,
`clippy` y `build & test` — este último es el que contiene la guarda de
cobertura C4, así que **C4 pasa a ser una condición de fusión**, no solo una
anotación. Con `strict: false`, para no obligar a re-sincronizar la rama antes
de cada merge.

Eso obligó a un cambio en `ci.yml`, y conviene entender por qué: el trigger de
`pull_request` **ya no lleva filtro `paths:`**. Un check obligatorio que nunca
llega a ejecutarse no queda en verde ni en rojo, sino *pendiente*, y bloquea la
fusión indefinidamente; con el filtro puesto, cualquier PR que no tocara código
Rust —empezando por los que abre el ciclo de auto-mejora, que son solo de
documentación— habría quedado imposible de fusionar. Un job **omitido** sí es
aceptable: la documentación oficial de GitHub dice que un check obligatorio
necesita estado *successful*, *skipped* o *neutral*, así que `detect-workspace`
puede seguir omitiendo los jobs de Rust sin bloquear nada. El filtro de `push`
se conserva sin tocar.

Queda un límite que conviene decir en voz alta en vez de descubrirlo el día que
estorbe: `CODEOWNERS` es `* @PabloHurtadoGonzalo86`, es decir, el propio autor
de casi todos los PRs, y GitHub no permite aprobar el pull request de uno
mismo. Con `enforce_admins` desactivado, Pablo puede fusionar igualmente usando
el bypass de administrador. O sea: para los bots la puerta está cerrada de
verdad, y para Pablo sigue siendo disciplina, no imposición. Esa asimetría es
deliberada —es la misma razón por la que `enforce_admins` está desactivado—,
pero no hay que confundirla con una barrera técnica.

**Candado de permisos activo desde el 2026-08-07.** Las dos capas anteriores
bloquean el *merge*, no la *escritura*: entre que Claude edita un archivo y que
alguien revisa el PR no había nada. [`.claude/settings.json`](./.claude/settings.json)
cierra ese hueco denegando, en la propia llamada a la herramienta,
`Edit(/chapters/**/{src,tests,benches,examples}/**)` y los dos comandos que
reescriben el fuente sin pasar por `Edit` (`cargo fix` y `cargo clippy --fix`).
A eso se suma que, de los nueve subagentes de [`.claude/agents/`](./.claude/agents),
siete no tienen herramientas de escritura, y los dos que sí las tienen no
tienen `Bash`.

Lo que ese candado **no** cubre, dicho aquí para que nadie confíe de más: no
gobierna lo que se haga por shell (no hay forma de expresar una denegación por
ruta para un comando de terminal — la mitigación es que la lista de comandos
preautorizados es corta y ninguno escribe fuente), no distingue por contenido
(la regla de no tocar un `.feature` ya `APPROVED` sigue siendo textual), y las
reglas se leen al arrancar la sesión. El detalle completo, con sus límites, está
en [`.claude/README.md`](./.claude/README.md).

### Dónde SÍ puede editar Claude directamente

Fuera de una revisión formal, Claude puede crear o editar sin pedir permiso
especial: notas de teoría (`docs-site/src/content/docs/capitulos/`), specs
Gherkin antes de que Pablo las apruebe (`chapters/*/features/*.feature`),
archivos de progreso (`progress/`), patrones candidatos en `memoria/`
(la decisión de guardarlos es de Pablo, ver `memoria/README.md`), y
documentación o configuración del propio repositorio (este archivo,
`CHECKPOINTS.md`, `README.md`, el resto de `docs-site/`). Lo único vetado
sin excepción es el código de la solución de un ejercicio: `chapters/*/src/`
y los tests que lo acompañan.

## Ciclo de auto-mejora

Adaptación acotada del "ciclo virtuoso" de
[TemplateSSDUncleBob](https://cenit-digital.github.io/DocsTemplateSSDUncleBob/evolucion/ciclo-virtuoso/)
(Cenit Digital), investigada y verificada contra su documentación oficial
antes de adoptarla — no es una copia completa de la plantilla, es
deliberadamente parcial. La plantilla original separa dos piezas
independientes: un "bot de auto-mejora" que solo toca documentación y
metodología, y un subagente (`tdd_craftsman`) que sí implementa código de
forma autónoma. De aquí solo se adopta la primera pieza — la segunda es
justo lo que la sección "El rol de Claude aquí" de este archivo ya decidió
no adoptar, y esa decisión no cambia.

[`.github/workflows/auto-mejora.yml`](./.github/workflows/auto-mejora.yml)
se dispara por `cron` una vez al día (más `workflow_dispatch` para
lanzarlo a mano) y hace, como máximo, dos cosas: prepara la teoría y la
spec Gherkin (en estado propuesto, nunca aprobada) del siguiente capítulo
cuando `progress/current.md` indica que no hay ninguno en curso; y revisa
periódicamente la documentación ya publicada en `docs-site/` contra su
fuente oficial. Tiene prohibido explícitamente, en su propio prompt, tocar
`chapters/*/src/` o sus tests — la misma regla de siempre, con el mismo
respaldo técnico de CODEOWNERS y protección de rama descrito arriba. Nunca
abre el PR en borrador ni lo hace pasar antes por un Issue, y nunca activa
auto-merge: la fusión de cualquier PR que abra sigue siendo manual, de
Pablo, exactamente igual que con `@claude`. Si un día no encuentra nada
sustantivo que proponer, no abre Pull Request.

Cada cambio real que produzca este ciclo (o cualquier cambio de método o de
proceso, lo produzca el bot o no) se anota en
[`progress/evolucion.md`](./progress/evolucion.md) — el "registro de
evolución" de la plantilla original, adaptado aquí como bitácora
*append-only* de proceso, distinta de `progress/history.md` (que es la
bitácora de capítulos cerrados del libro). No se adopta la pieza de
"memoria organizacional" multi-repo de la plantilla (un repositorio privado
que cruza patrones entre varios proyectos de una organización): aquí hay un
solo proyecto, así que ese papel ya lo cumple `memoria/` en local, tal como
ya explica la nota correspondiente de `CHECKPOINTS.md`.

## Metodología, capítulo a capítulo

1. **Teoría** — Claude explica el capítulo; queda documentado en
   `docs-site/src/content/docs/capitulos/chNN-<slug>.md`, publicado en el
   sitio de Starlight.
2. **Spec en Gherkin** — Claude redacta los escenarios del ejercicio en
   `chapters/chNN-<slug>/features/*.feature`. Pablo los revisa y da luz
   verde explícita antes de que se escriba una sola línea de la solución:
   es la única puerta de aprobación humana de todo el proceso, y se sitúa
   ahí a propósito — corregir un escenario mal planteado sale barato,
   reescribir una implementación entera no.
3. **Implementación** — Pablo escribe el código y sus tests en
   `chapters/chNN-<slug>/`, **en una rama `capitulo-N`**, hasta que los tests
   pasan en local. El porqué de la rama está en "Convención: specs Gherkin por
   ejercicio", más abajo: el crate tiene que existir para poder implementar, y
   en cuanto existe, la guarda C4 exige unos tests que todavía no puede haber.
4. **Code review** — Claude revisa el resultado contra el `.feature`
   aprobado y contra `CHECKPOINTS.md`.
5. **CI en verde** — `cargo fmt --all -- --check`,
   `cargo clippy --workspace --all-targets --all-features -- -D warnings`,
   `cargo build --workspace --all-targets`, `cargo test --workspace
   --all-targets` y `cargo test --workspace`, automatizados en
   [`.github/workflows/ci.yml`](./.github/workflows/ci.yml) en cada push o
   PR que toque `**/*.rs`, `**/Cargo.toml`, `**/Cargo.lock` o el propio
   `ci.yml`. Un job previo, `detect-workspace`, omite los tres jobs de Rust
   mientras no exista el `Cargo.toml` raíz, y **falla a propósito** si
   aparece un `Cargo.toml` de miembro sin el de la raíz. Los dos comandos de
   test **no son redundantes**; el porqué, con los códigos de salida
   verificados, está comentado en el propio `ci.yml` — no lo repitas aquí.
6. **Cierre del capítulo** — se documenta, se añade la entrada en
   `progress/history.md`, y `progress/current.md` se resetea o avanza al
   capítulo siguiente.

El criterio verificable de cada paso —qué tiene que ser cierto para marcar
cada casilla— vive en [`CHECKPOINTS.md`](./CHECKPOINTS.md), que es la
referencia canónica. No lo dupliques aquí ni en ningún otro sitio, incluido
`docs-site/`: ese sitio debe enlazar a `CHECKPOINTS.md`, no repetir su
contenido.

**Un capítulo (o ejercicio) en curso a la vez.** `progress/current.md`
refleja siempre cuál es el capítulo activo; si no hay nada en curso, queda
dicho explícitamente en vez de dejarlo ambiguo.

## Las dos fuentes, y en qué orden mandan

Desde el **2026-08-09** este repositorio trabaja con dos fuentes de teoría, no
con una. La decisión la tomó Pablo y el motivo consta: el libro oficial, siendo
correcto, le resulta **poco explicativo** en varios de sus capítulos centrales.

- **Fuente primaria del temario:** *[The Rust Programming
  Language](https://doc.rust-lang.org/book/)*. Sigue fijando qué capítulos hay,
  en qué orden, con qué numeración y con qué ejercicio. Eso **no cambia**.
- **Fuente complementaria:** *[Comprehensive
  Rust](https://google.github.io/comprehensive-rust/)*, el curso del equipo de
  Android de Google. Entra a explicar el porqué donde el libro solo enuncia el
  qué. Está documentada, mapeada capítulo a capítulo y con sus licencias
  desmenuzadas en `docs-site/src/content/docs/comprehensive-rust/`.

**Orden de precedencia cuando las dos digan cosas distintas sobre un hecho
técnico** — es una regla, no una preferencia:

1. Documentación normativa de Rust: `doc.rust-lang.org` (biblioteca estándar,
   Referencia, Cargo Book) y `docs.rs` para cualquier crate.
2. El libro oficial.
3. Comprehensive Rust, que es material didáctico de una empresa, no
   documentación normativa.
4. **Y por encima de los tres, lo que de verdad compila en esta máquina.**

Excepción que conviene tener presente: el curso recoge cambios del lenguaje
posteriores al texto del libro (el caso verificado es `unsafe extern`, de Rust
1.82). En un choque así no gana ninguna por jerarquía — gana la que se pueda
confirmar contra la documentación normativa y contra el compilador instalado.

### Tres reglas duras sobre la fuente nueva

1. **Sus ejercicios no son los ejercicios de aquí.** Cada segmento del curso
   termina en `Exercise:` seguido de `Solution`, con la solución publicada a un
   clic. Eso es incompatible con la sección "El rol de Claude aquí": el
   ejercicio de un capítulo lo define un contrato Gherkin aprobado por Pablo y
   lo implementa Pablo. Los ejercicios del curso se leen como *qué tipo de
   problema plantea este tema*, nunca como el ejercicio del capítulo, y **su
   código de solución no se copia jamás a `chapters/`** — ni entero, ni a
   trozos, ni "adaptado".
2. **No se reproduce su código.** Sus ejemplos de código son Apache-2.0 y su
   prosa CC BY 4.0. Las citas literales van entrecomilladas, cortas, en su
   inglés original y con enlace; los bloques de código no se copian. La
   atribución completa, con las cuatro licencias en juego separadas, está en
   [`LICENSE-THIRD-PARTY`](./LICENSE-THIRD-PARTY).
3. **Se enlaza la versión en inglés, no la traducción.** El sitio `/es/` del
   curso es, por diseño de su infraestructura de publicación, una instantánea
   del **19 de julio de 2024**: le faltan 224 de las 562 páginas del curso
   vigente —incluidas las secciones enteras *Idiomatic Rust* y *Unsafe*—, sirve
   7 páginas que el curso ya eliminó, y un 6,67 % de sus mensajes se renderiza
   en inglés. Enlazarlo como fuente canónica induciría a error. Se enlaza en un
   solo sitio, como apoyo de lectura y con la salvedad delante. La teoría de
   este repositorio se sigue escribiendo en español, que es lo que la regla pide
   de verdad.

## Convención: specs Gherkin por ejercicio

Cada ejercicio de un capítulo trae su propio archivo `.feature`, dentro de
la carpeta de ese capítulo:

```
chapters/chNN-<slug-del-capitulo>/features/<slug-del-ejercicio>.feature
```

Por ejemplo, para el juego de adivinar número del Capítulo 2:
`chapters/ch02-guessing-game/features/guessing_game.feature`. Si un
capítulo tiene más de un ejercicio independiente, cada uno tiene su propio
`.feature` con un nombre descriptivo (no genérico).

El workspace nació con el Capítulo 1 (`Cargo.toml` raíz + el crate
`chapters/ch01-getting-started/`, comiteados por Pablo el 2026-08-07). El
orden importó y sigue importando: un `Cargo.toml` raíz comiteado antes de que
exista un miembro con su `src/`, o con `members` vacío, hace que `cargo
build`/`test`/`check` salga con exit 101 y deja la CI en rojo (comprobado
ejecutándolo; los tres mensajes exactos están en la nota del Capítulo 1). El
`Cargo.toml` raíz y el `src/main.rs` del capítulo que se activa tienen que
entrar en el mismo commit — y eso aplica **cada vez que se añade un capítulo
nuevo a `members`**, no solo la primera vez. La numeración sigue la misma
convención que `docs-site/src/content/docs/capitulos/`
(`ch00-introduccion.md` ya existe; dos dígitos, cero incluido).

**Ese commit va en una rama de capítulo, no en `main`** (regla añadida el
2026-08-07, después de romperlo de verdad). El consejo de arriba estaba
incompleto y seguirlo literalmente sobre `main` dejó la CI en rojo: el commit
`d0c3f28` del Capítulo 2 pasó `fmt`, `clippy`, `build` y los dos `cargo test`,
y aun así el run `31204710953` acabó en *failure* por el sexto step, la guarda
de cobertura C4. El motivo es un choque entre dos reglas del propio método que
nadie había cruzado por escrito:

- C2 aprueba el contrato **antes** de que exista código, y C3 necesita el crate
  para poder empezar.
- La guarda C4 usa la existencia de `chapters/chNN-<slug>/Cargo.toml` como
  señal de *"ya hay código"*, y en ese instante pasa de avisar a **exigir** un
  test por cada escenario `@sN`.

Entre esos dos momentos hay una ventana —toda la implementación— en la que los
tests todavía no pueden existir y `main` no puede estar verde. La guarda tiene
razón; lo que estaba mal era dónde vivía el trabajo en curso.

La salida no debilita nada, porque la infraestructura ya estaba construida para
esto: [`ci.yml`](./.github/workflows/ci.yml) solo se dispara en push a `main` y
en pull request contra `main`, así que **un push a una rama de capítulo no
ejecuta ningún workflow**. Durante C3 no hay CI que pueda estar rota; la red de
seguridad es la batería local, que son **seis** comandos y no cinco (el sexto
es `bash .github/scripts/verificar-cobertura-c4.sh`, justo el que falla). Al
terminar, el pull request corre la batería entera con la guarda C4 a plena
potencia — que es exactamente el momento en que C4 debe ser exigible.

La doctrina, dicha sin ambigüedad para que no se lea como la avería que este
repositorio persigue:

- **`main` está siempre en verde.** Sigue valiendo tal cual.
- **Una rama de capítulo o un PR abierto PUEDEN estar en rojo**, y ese rojo es
  información correcta: significa *"C4 todavía no está cumplido"*, no *"algo se
  ha averiado"*. Lo que no puede pasar es que ese rojo llegue a `main`.

Esa misma secuencia —el `.feature` se aprueba (C2) antes de que exista
código— tiene un corolario de Cargo que conviene anotar aquí en vez de
redescubrirlo capítulo a capítulo: cuando llega el momento de implementar,
`chapters/chNN-<slug>/` **ya existe** como directorio, aunque solo sea por su
`features/`. Así que `cargo new chapters/chNN-<slug>` falla siempre
(`error: destination ... already exists`, exit 101, verificado en local). El
comando correcto es **`cargo init`** dentro de `chapters/chNN-<slug>/` — a
diferencia de `cargo new`, acepta un directorio ya existente y conserva lo
que haya dentro. La propia [página oficial de `cargo
new`](https://doc.rust-lang.org/cargo/commands/cargo-new.html) remite a él en
su sección *See also*.

No se usa ningún runner de BDD (nada de `cucumber-rs` ni similar): cada
escenario `@sN` del `.feature` se traduce a mano a un test de Rust cuyo
nombre deja claro qué escenario cubre. Esa correspondencia @s → test es
justo lo que Claude revisa en el checkpoint C4 de `CHECKPOINTS.md`, y desde
el 2026-08-07 la hace cumplir además la guarda
[`.github/scripts/verificar-cobertura-c4.sh`](./.github/scripts/verificar-cobertura-c4.sh),
que corre como último step de la CI.

### Cómo se escribe un escenario

Los `.feature` van **en inglés** (la teoría y el resto de la documentación, en
español). Reglas, las dos primeras tomadas de la plantilla y el resto
observadas en su ejemplo de Rust:

1. **Un solo `When` por escenario.** Si hacen falta dos acciones, son dos
   escenarios. Un fallo tiene que decir cuál de los dos observables se rompió.
2. **Sin detalles de implementación en los `Scenario`.** Nada de nombres de
   función, firmas, tipos ni estructuras de datos: eso es lo que Pablo tiene
   que decidir, y ponerlo en el contrato sería resolverle el ejercicio en otro
   formato. Si un escenario solo se puede expresar nombrando una API, hay que
   subirlo de nivel de abstracción. **Esta regla aplica a los `Scenario`, no a
   la cabecera de comentarios**, que sí puede —y suele— explicar el porqué del
   diseño; esa cabecera no es vinculante y así lo dice.
3. **Un `Given` inicial que fije el estado** del que parte el escenario, aunque
   sea trivial ("the exercise binary has been built").
4. **Código de salida exacto**, nunca "distinto de cero".
5. **Los errores se separan por causa**, un escenario por cada una — no un
   escenario "falla" genérico.
6. La descripción del `Feature` lleva **dos o tres líneas** explicando el
   porqué del ejercicio, no solo el qué.

### Tres convenciones propias, que la plantilla no tiene

Salieron del `.feature` del Capítulo 1 y conviene mantenerlas:

- **El sello de aprobación vive dentro del propio contrato**, en la cabecera:
  `Status: APPROVED by Pablo on YYYY-MM-DD`. No en un archivo aparte que se
  pueda desincronizar. Esa línea es también la que consulta la guarda de la CI
  para decidir si exige cobertura o no.
- **Separación explícita entre lo vinculante y lo que no lo es**: los
  escenarios `@sN` obligan; la descripción del `Feature` y los comentarios son
  razonamiento, no contrato. Dicho por escrito dentro del archivo.
- **Si un ejercicio no tiene casos de error, se dice por escrito.** C4 exige
  que los casos límite tengan test; dejar la casilla en blanco es ambiguo, y
  declarar "este ejercicio no tiene rutas de error, y este es el motivo" la
  responde.

## Estándares de código (resumen — el detalle está en README.md)

- Nada de `.unwrap()`/`.expect()` sin justificar: los errores se manejan de
  forma explícita.
- `cargo clippy --workspace --all-targets --all-features -- -D warnings`
  limpio, `cargo fmt` aplicado.
- El review también mira eficiencia de memoria, diseño de API, y si tiene
  sentido pasar por referencia o tomar propiedad en cada caso.
- Nada llega a `main` con el workspace roto, tests en rojo, o avisos de
  clippy/fmt — lo aplica la CI automáticamente.

## Si no sabes algo, no lo inventes

Al explicar teoría de Rust o revisar código, si algo no se puede confirmar
contra documentación oficial (el propio libro, `doc.rust-lang.org`,
`docs.rs`, y desde el 2026-08-09 también
[Comprehensive Rust](https://google.github.io/comprehensive-rust/) con la
precedencia fijada en "Las dos fuentes") o contra lo que de verdad compila en
local, dilo explícitamente en vez de inventar un comportamiento, una versión de
crate, o un mensaje de error del compilador que no se ha verificado.

Añadir una fuente no relaja esto ni un milímetro; si acaso lo aprieta, porque
ahora hay dos textos que pueden discrepar. Cuando discrepen, dilo en la nota en
vez de elegir en silencio la que más convenga.

## Mapa rápido del repositorio

| Archivo / carpeta                          | Qué contiene                                                       | Cuándo leerlo                          |
| ------------------------------------------- | -------------------------------------------------------------------- | --------------------------------------- |
| `README.md`                                 | Metodología general, progreso del libro, cómo compilar/verificar     | Para orientarte en el repo              |
| `CHECKPOINTS.md`                             | Checklist canónica de cierre de capítulo (C1–C7)                    | Antes de revisar o cerrar un capítulo   |
| `docs-site/src/content/docs/capitulos/`      | Teoría de cada capítulo, en español (fuente canónica, sitio Starlight) | Antes de proponer un ejercicio        |
| `docs-site/src/content/docs/comprehensive-rust/` | La segunda fuente: qué es el curso de Google, sus licencias, el mapa capítulo↔segmento, los cuatro días, las profundizaciones y los huecos del libro | Al escribir teoría de un capítulo, y antes de citar el curso |
| `chapters/chNN-<slug>/`                      | Crate de Cargo con el/los ejercicio(s) del capítulo (desde Cap. 1)   | Al implementar o revisar código         |
| `chapters/chNN-<slug>/features/*.feature`    | Specs Gherkin de cada ejercicio                                      | Antes de implementar; durante el review |
| `progress/current.md`                        | Estado del capítulo en curso                                        | Siempre, al retomar trabajo             |
| `progress/history.md`                        | Bitácora de capítulos ya cerrados                                    | Si necesitas contexto de capítulos previos |
| `progress/evolucion.md`                      | Registro append-only de cambios de método/proceso (no de capítulos)  | Al cambiar CLAUDE.md, CHECKPOINTS.md, CI, o workflows |
| `memoria/`                                   | Patrones de Rust reutilizables, cuando aparece alguno de verdad      | Antes de diseñar algo que ya se resolvió antes |
| `docs-site/`                                 | Sitio Starlight que publica `capitulos/`, `comprehensive-rust/`, `metodo/`, `memoria/` y `referencia/` — canónico para todo salvo `CHECKPOINTS.md` | Al mantener el sitio publicado |
| `.github/workflows/ci.yml`                   | CI: fmt + clippy + build + test                                     | Para entender qué exige la CI           |
| `.github/workflows/claude.yml`               | Disparador del bot `@claude`                                         | Para entender cómo se invoca Claude     |
| `.github/workflows/auto-mejora.yml`          | Ciclo de auto-mejora diario (teoría/spec del siguiente capítulo, mantenimiento de docs) | Para entender el ciclo de auto-mejora |
| `.github/CODEOWNERS`                         | Pensado para exigir revisión de Pablo en cualquier PR (incluidas las de `@claude`) — no bloquea nada por sí solo, ver "Defensa en profundidad" | Para entender la defensa en profundidad del límite de Claude |
| `.github/workflows/guard-sensitive-paths.yml`| Etiqueta y avisa (sin bloquear) cuando un PR toca el mandato, los permisos, la CI o un `.feature` | Al revisar un PR marcado `permissions-change` |
| `.claude/settings.json`                      | Candado técnico: deniega editar el código de los ejercicios y preautoriza los comandos de verificación | Antes de tocar permisos o de dudar por qué algo pide confirmación |
| `.claude/agents/`                            | Los nueve subagentes adaptados de la plantilla, con sus herramientas acotadas                       | Para invocar uno, o para entender qué puede hacer cada uno |
| `.claude/README.md`                          | Qué se adoptó de la plantilla, qué se adaptó y cómo, y qué NO se reproduce — con el motivo de cada cosa | Antes de añadir o cambiar un subagente |
| `.agents/skills/`, `.claude/skills/`, `skills-lock.json` | Material de terceros **vendorizado**, no escrito aquí: dos copias byte a byte del skill `rust-best-practices` de [apollographql/skills](https://github.com/apollographql/skills) (MIT), más el fichero de bloqueo que escribe su instalador. Atribución completa en [`LICENSE-THIRD-PARTY`](./LICENSE-THIRD-PARTY) | Si dudas de si un archivo de ahí es tuyo — no lo es; no lo edites a mano, se regenera |

## Por qué no hay un `AGENTS.md` separado

`TemplateSSDUncleBob` separa un `AGENTS.md` genérico —pensado para orientar
a cualquier agente de IA que trabaje ahí, con nueve personas de subagente
distintas necesitando saber por dónde empezar— de un `CLAUDE.md` que asigna
a Claude en concreto el papel de `craftsman_lead` dentro de ese pipeline
multi-agente. Esa distinción no aplica aquí: no hay más agente que Claude
(interactivo o vía `@claude`), no hay un pipeline con varias personas de
subagente que orquestar, y no hay indicio de que este repositorio vaya a
usarse con otra herramienta de IA. Duplicar el archivo solo arriesgaría que
ambos textos se desincronizaran con el tiempo, así que todo lo que un mapa
de este tipo aportaría vive ya arriba, en "Mapa rápido del repositorio".
