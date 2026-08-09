# CHECKPOINTS — Cierre de capítulo

> Checklist adaptada de la de [TemplateSSDUncleBob](https://github.com/Cenit-Digital/TemplateSSDUncleBob)
> (Cenit Digital) al contexto de este repositorio: aquí no hay agentes
> autónomos que implementen código ni prueba de mutación automatizada — solo
> un implementador humano (Pablo) y un revisor (Claude). **Este archivo es la
> referencia única de checkpoints del repositorio.** Ningún otro documento
> —incluido el sitio publicado en `docs-site/`— debe repetir esta lista;
> que enlace aquí.

Un capítulo del libro no está terminado porque "ya funciona" o porque "ya lo
probé a mano": está terminado cuando se puede marcar cada casilla de abajo.
Estos checkpoints existen para que Claude aplique el mismo criterio de
revisión capítulo tras capítulo, y para que Pablo tenga una lista de
comprobación objetiva antes de dar un capítulo por cerrado y pasar al
siguiente.

## C1 — La teoría del capítulo está explicada

- [ ] Existe `docs-site/src/content/docs/capitulos/chNN-<slug>.md` con la
      teoría del capítulo, en español, sin relleno.
- [ ] La nota está verificada contra la fuente primaria
      (`doc.rust-lang.org/book` / el repositorio `rust-lang/book`) — no se ha
      dado por buena ninguna afirmación que no se pueda confirmar ahí.
- [ ] Se ha consultado la **fuente complementaria** para este capítulo —
      [Comprehensive Rust](https://google.github.io/comprehensive-rust/), ver
      `CLAUDE.md`, sección "Las dos fuentes" — y la nota recoge lo que aporte,
      **o dice por escrito que para este capítulo no aporta nada**. Las dos
      respuestas valen; dejar la casilla en blanco, no. El
      [mapa capítulo↔segmento](./docs-site/src/content/docs/comprehensive-rust/mapa.md)
      ya tiene el veredicto de partida para los 21 capítulos y los apéndices.
- [ ] Si las dos fuentes discrepan en algún hecho técnico, la nota lo dice y
      resuelve según el orden de precedencia de `CLAUDE.md`, en vez de elegir
      una en silencio.
- [ ] El capítulo aparece reflejado en la tabla de progreso de `README.md`.

## C2 — La spec del ejercicio es un contrato Gherkin aprobado por Pablo

- [ ] El ejercicio tiene su archivo
      `chapters/chNN-<slug>/features/<ejercicio>.feature` (convención
      completa en `CLAUDE.md`).
- [ ] Los escenarios usan tags estables (`@s1`, `@s2`, …) y cada `Then`
      afirma algo comprobable — una salida concreta, una variante de
      `Result`/`Option`, un código de salida — nunca algo tan vago como
      "funciona bien".
- [ ] Pablo ha aprobado explícitamente los escenarios ANTES de que exista
      una sola línea de código de la solución. Esta es la única puerta de
      aprobación humana obligatoria de todo el proceso: corregir un
      escenario mal planteado sale barato; reescribir una implementación ya
      terminada no.

## C3 — Pablo implementó el ejercicio, no Claude

- [ ] El código de `chapters/chNN-<slug>/src/` (y los tests que lo
      acompañan) lo ha escrito Pablo. Claude no ha propuesto, escrito, ni
      "arreglado por encima" ni una línea de la solución — tampoco al ser
      invocado con `@claude` en un issue o un pull request.
- [ ] Si en algún momento se le pidió a Claude que implementara el
      ejercicio, lo que quedó registrado es una explicación o una revisión,
      nunca un diff de solución.

## C4 — Los tests están en verde

- [ ] `cargo test` pasa en verde para el crate del capítulo.
- [ ] Cada escenario `@sN` del `.feature` tiene al menos un test de Rust que
      lo cubre, con un nombre que deja claro qué escenario prueba (no hay
      runner de BDD: la traducción de Gherkin a test es manual, uno a uno).
- [ ] Los casos límite y de error que describe el Gherkin tienen su propio
      test — no solo el camino feliz.

> **La segunda casilla está automatizada desde el 2026-08-07, la tercera no.**
> El último step de [`ci.yml`](./.github/workflows/ci.yml) ejecuta
> `.github/scripts/verificar-cobertura-c4.sh`, que falla si un escenario `@sN`
> de un `.feature` **aprobado** no tiene ningún test cuyo nombre lo mencione.
> Existe porque los cinco comandos de cargo pueden pasar en verde sin haber
> comprobado nada: `cargo test` con cero tests imprime `running 0 tests` y sale
> con `0` — y eso ocurrió de verdad aquí.
>
> **Desde el 2026-08-07 comprueba también la dirección contraria**: que ningún
> capítulo tenga crate (`Cargo.toml`) sin ningún `.feature`. Sin eso, la guarda
> medía solo "de contrato hacia test", y **borrar** un contrato aprobado la
> devolvía a verde: sin `.feature` no había escenarios que reclamar, así que el
> interruptor que la apagaba dejaba de ser el marcador `Status:` —que sí falla
> cuando es ambiguo— y pasaba a ser `rm`, que no falla nunca. En el mismo
> arreglo desapareció un `exit 0` temprano que se disparaba cuando no existía
> **ningún** `.feature` en todo el repositorio, y que dejaba esa comprobación
> inalcanzable. Un capítulo puramente conceptual no tiene crate (ver la nota del
> final), así que no puede provocar un falso positivo.
>
> **Lo que la guarda NO comprueba, y sigue siendo trabajo del review (C5):**
> mide el *nombre* del test, no su aserción — un `fn s2_lo_que_sea() {}` vacío
> la satisface. Tampoco distingue entre varios ejercicios de un mismo capítulo,
> porque comparten el espacio de nombres del paquete. Y un módulo llamado
> `mod s1_helpers` daría cobertura aparente de `@s1` a todos los tests que
> contenga. Cierra el agujero de "no hay ningún test"; no el de "el test no
> comprueba nada". La lista completa de límites está en la cabecera del propio
> script.

## C5 — Code review estricto de Claude

- [ ] Claude ha revisado el ejercicio terminado contra el `.feature`
      aprobado y contra los estándares de código de `README.md` (manejo de
      errores explícito, sin `unwrap()`/`expect()` injustificados,
      ownership/borrowing razonados, sin clones innecesarios…).
- [ ] Claude ha señalado los problemas que encontró sin corregirlos él
      mismo: el cambio, si hace falta, lo hace Pablo.
- [ ] Las observaciones del review están resueltas, o descartadas con una
      razón explícita por escrito.

## C6 — CI en verde

- [ ] `cargo fmt --all -- --check` pasa.
- [ ] `cargo clippy --workspace --all-targets --all-features -- -D warnings`
      pasa sin avisos.
- [ ] `cargo build --workspace --all-targets`, `cargo test --workspace
      --all-targets` y `cargo test --workspace` pasan. Los dos comandos de
      test no son redundantes: `--all-targets` hace falta solo por los
      *benches* y el conjunto por defecto solo por los doc-tests. La matriz
      completa, verificada rompiendo un target de cada tipo, está comentada
      en `.github/workflows/ci.yml`.
- [ ] El workflow `.github/workflows/ci.yml` está en verde en el push o PR
      que cierra el capítulo — **y en verde de verdad**: hay que comprobar que
      los jobs `fmt`, `clippy` y `build & test` se **ejecutaron**, no que
      `detect-workspace` los omitió. Un run cuyos jobs de Rust aparecen como
      *skipped* también concluye en "success" sin haber verificado nada.

## C7 — El capítulo se cerró bien

- [ ] El capítulo queda documentado: nota de teoría publicada en
      `docs-site/` (`capitulos/chNN-<slug>.md`), enlazada desde `README.md`
      con su casilla marcada en la tabla de progreso.
- [ ] `progress/history.md` tiene una entrada nueva para este capítulo.
- [ ] `progress/current.md` no menciona más de un capítulo en curso a la
      vez, y queda reseteado (sin trabajo en curso) o ya apunta al capítulo
      siguiente.
- [ ] No quedan archivos sueltos de depuración, comentarios `TODO` sin
      contexto, ni ejercicios a medias sin reflejar en `progress/current.md`.
- [ ] Si el capítulo dejó un patrón, idiom o lección reutilizable para
      capítulos futuros, queda anotado en `memoria/` (ver nota debajo;
      carpeta opcional).

---

**Nota — capítulos sin ejercicio de código:** algunos capítulos son
puramente conceptuales (el Capítulo 0 lo es: la Introducción del libro no
trae proyecto). En esos casos no hay `.feature`, ni implementación, ni tests
que revisar — C2 a C6 no aplican, y el cierre se apoya solo en C1 y C7.
Queda dicho explícitamente en la entrada correspondiente de
`progress/history.md`.

**Nota sobre `memoria/`:** este repositorio no reproduce el sistema de
memoria organizacional multi-repo de `TemplateSSDUncleBob` (pensado para
compartir patrones validados entre varios proyectos de una organización)
porque aquí no hay otros proyectos con los que compartir nada — es un
repositorio de aprendizaje personal. Si algún capítulo deja un patrón, error
típico o decisión de diseño que de verdad valga la pena recordar para
capítulos futuros, se anota en un `memoria/` local y simple (sin bot, sin
repo privado, sin sincronización automática). La carpeta ya existe como
estructura vacía (cabecera, plantilla y categorías en `memoria/`); los
patrones concretos se añaden solo cuando aparece algo realmente
reutilizable, capítulo a capítulo, nunca por rutina.

**Cómo se usa este archivo:** Claude aplica C1, C2 y C5 de forma activa,
porque son su responsabilidad directa (explicar teoría, redactar la spec,
revisar el código). C3 y C4 dependen del trabajo de Pablo — Claude los
confirma durante el review, no los ejecuta en su lugar. C6 lo aplica
automáticamente la CI de GitHub Actions en cada push o PR que toque código
Rust. C7 lo confirma Pablo al cerrar la sesión de trabajo del capítulo,
normalmente con ayuda de Claude para redactar la entrada de
`progress/history.md`. Un capítulo no se da por cerrado con casillas sin
marcar.
