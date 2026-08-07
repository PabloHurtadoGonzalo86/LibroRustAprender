# Sesión actual

- **Capítulo en curso:** Capítulo 1 — *Getting Started*
- **Fase:** implementación (le toca a Pablo — Claude no escribe esta parte)
- **Estado:** teoría publicada; toolchain instalada y verificada; **spec
  Gherkin aprobada por Pablo el 2026-08-05, tal cual estaba redactada**,
  incluyendo que `@s2`-`@s4` requieran un test de integración (checkpoint C2
  cerrado). Ahora toca que Pablo escriba el ejercicio — Claude no toca
  `chapters/*/src/` ni sus tests bajo ninguna circunstancia, ni aunque se le
  pida explícitamente autonomía total (ver CLAUDE.md, "El rol de Claude
  aquí").

## Qué está hecho

- **Toolchain instalada y verificada en local** (Windows 11 Home, build 26200).
  Hay **dos** toolchains instaladas: `stable-x86_64-pc-windows-gnu`, que es la
  **activa y por defecto**, y `stable-x86_64-pc-windows-msvc` (el `Default host`
  que declara rustup sigue siendo `x86_64-pc-windows-msvc`, que no es lo mismo
  que la toolchain activa). Versiones, medidas el 2026-08-07:
  `rustc 1.94.1 (e408947bf 2026-03-25)`, `cargo 1.94.1 (29ea6fb6a 2026-03-24)`,
  `clippy 0.1.94 (e408947bfd 2026-03-25)`,
  `rustfmt 1.8.0-stable (e408947bfd 2026-03-25)`,
  `rustup 1.28.2 (e4f3ad6f8 2025-04-28)`. `rustup home`: `C:\Users\vhurt\.rustup`.
  Perfil `default`, así que `cargo fmt` y `cargo clippy` funcionan sin instalar
  nada más.
- **El objetivo MSVC NO enlaza en esta máquina.** Visual Studio 2022 Community
  está instalado, pero faltan piezas: el directorio
  `C:\Program Files (x86)\Windows Kits\10\Lib` no existe (→ `LINK : fatal error
  LNK1181: cannot open input file 'kernel32.lib'`) y, además, el `link.exe` que
  gana en el `PATH` es el de Git for Windows
  (`C:\Program Files\Git\usr\bin\link.exe`), que produce
  `link: extra operand …`. Lo que sí compila y ejecuta es la toolchain **GNU**,
  que es la activa y la que produjo todas las salidas de la nota del capítulo.
  Pendiente si se quiere volver a MSVC: instalar el Windows SDK y corregir el
  orden del `PATH`.
- **Teoría publicada** en `docs-site/src/content/docs/capitulos/ch01-getting-started.md`,
  verificada contra las páginas oficiales del capítulo (las cuatro de `ch01` más
  el Apéndice G) y contra la documentación oficial de `rustup`, Cargo y `rustc`
  para lo que no sale del libro. Salvo los bloques que la nota marca
  explícitamente como "salida que muestra el libro", toda la salida de terminal
  está reproducida en local.
- **Checkpoint C1 reabierto el 2026-08-07.** Una re-verificación empírica en la
  máquina real encontró que la ficha de entorno de la nota era falsa: declaraba
  `rustc 1.97.1` sobre `x86_64-pc-windows-msvc` y Windows 11 Pro, cuando lo real
  es `rustc`/`cargo` 1.94.1 sobre `stable-x86_64-pc-windows-gnu` en Windows 11
  Home. Los mensajes del compilador y de Cargo **sí eran reales** —los tres
  errores de `rustc`, el warning del resolver, las salidas de
  `cargo new`/`build`/`run`/`check`, el `Cargo.toml`, el `Cargo.lock` y los bytes
  crudos de stdout se reprodujeron byte a byte—, pero cuatro afirmaciones no se
  sostenían con la toolchain activa: el listado de tres archivos con `.pdb`, los
  tamaños del `.pdb`, el error de `-C split-debuginfo=off` (que en GNU compila) y
  el prefijo `error:` de la fila 2 de la tabla del workspace. La nota quedó
  corregida ese mismo día; C1 vuelve a estar cerrado sobre datos medidos.
- **Spec Gherkin aprobada** en
  `chapters/ch01-getting-started/features/hello_world.feature` — estado
  APPROVED, cuatro escenarios, contrato ya vinculante.
- **Dos arreglos reales en la CI** (`.github/workflows/ci.yml`):
  1. *La CI llevaba en rojo desde el commit inicial.* El filtro de rutas dispara
     el workflow cuando cambia el propio `ci.yml`, y eso pasó al crearlo, cuando
     todavía no había ningún `Cargo.toml`. Confirmado en el log de la ejecución
     `30892688502`: `error: could not find Cargo.toml in
     /home/runner/work/LibroRustAprender/LibroRustAprender or any parent
     directory`, exit 101. Se añade un job `detect-workspace` del que dependen
     los tres jobs de Rust con un `if:`, para que se **omitan** en vez de fallar
     mientras no exista el workspace.
  2. *Hueco de doc-tests.* Se ejecuta también `cargo test --workspace` además de
     `cargo test --workspace --all-targets`. Verificado en local con un doc-test
     roto a propósito: `--all-targets` **no ejecuta doc-tests** y salía `0` sin
     detectarlo. `README.md`, `CHECKPOINTS.md` (C6) y `CLAUDE.md` (paso 5) quedan
     corregidos en consecuencia.

## Qué falta, y en qué orden

1. ~~Pablo aprueba (o corrige) el `.feature`.~~ **Hecho, 2026-08-05.**
2. ~~Pablo crea el workspace y el crate.~~ **Hecho, 2026-08-07** (`f78ed5b`,
   `ae3dcee`, `2bec7f7`): `Cargo.toml` raíz con `resolver = "3"`, `Cargo.lock`,
   `chapters/ch01-getting-started/Cargo.toml` y `src/main.rs`. Compila, y
   `fmt`/`clippy`/`build` pasan.
3. ~~Pablo escribe los tests de los cuatro escenarios.~~ **Hecho,
   2026-08-07**: `tests/s1_test.rs`–`tests/s4_test.rs` cubren `@s1`–`@s4` y
   la guarda C4 los reconoce como ejecutables. También pasan localmente
   `fmt`, `clippy`, `build`, los dos comandos `cargo test` y la propia guarda.
4. **Resolver las observaciones del code review C5.** El commit `eea68de`
   corrigió la observación funcional: `print_hello` ya produce el saludo sin
   recibirlo del llamador. Quedan dos mejoras de claridad y coste que debe
   decidir Pablo:
   - `s3_greeting_is_exact` y `s4_greeting_is_exact` no describen lo que
     afirman (código de salida y `stderr`, respectivamente).
   - `print_hello` asigna un `String` nuevo en cada llamada aunque el saludo
     es fijo. Conviene elegir una interfaz prestada o dejar por escrito por
     qué se requiere propiedad.

   El `.expect(...)` de los tests de proceso es aceptable: está en test y da
   el contexto de un fallo al lanzar el binario. Claude no modifica la
   solución ni sus pruebas; registra la revisión para que Pablo la resuelva o
   descarte con una razón explícita.
5. Tras resolver C5, repetir la batería local y comprobar que los jobs `fmt`,
   `clippy` y `build & test` se ejecutaron en verde en GitHub Actions (C6).
   Entonces se podrá cerrar el capítulo (C7) y avanzar al Capítulo 2.

## Lo que ya no aplica (histórico del paso 2)

*Se conserva porque explica por qué el workspace se creó como se creó.* Dos
partes:
   - *A mano con `rustc`, fuera del repositorio* — un `main.rs` suelto en un
     directorio temporal, `rustc main.rs`, ejecutarlo. Es para ver el compilador
     desnudo y los artefactos que deja: con la toolchain activa en esta máquina
     (`stable-x86_64-pc-windows-gnu`) son **dos**, el `.rs` y el `.exe`. El
     `.pdb` que menciona el libro solo lo emite la toolchain MSVC; aquí no vas a
     verlo, y no es que hayas hecho nada mal. **No se comitea.**
   - *Con Cargo, dentro del repositorio* — el crate
     `chapters/ch01-getting-started/`, que sí se comitea y cuyo contrato es el
     `.feature` ya aprobado. La implementación actual separa la lógica en
     `src/lib.rs` y prueba los cuatro escenarios desde `tests/`; los escenarios
     que ejecutan el binario usan `std::process::Command` y
     `env!("CARGO_BIN_EXE_ch01-getting-started")`. Claude no escribe nada de
     esto — puedes pedirle que te explique un concepto o que revise lo que ya
     tengas, no que lo resuelva.

## Aviso importante para el paso 2

El `Cargo.toml` raíz del workspace y el primer crate con su `src/main.rs`
**tienen que entrar en el mismo commit**. Se comprobó ejecutándolo: un
`Cargo.toml` raíz sin miembros, o con un miembro que aún no tiene `src/main.rs`,
hace que `cargo build/test/check` salga con **exit 101** y deja la CI en rojo.
El detalle, con los tres mensajes de error exactos, está en la sección
"El orden importa: cómo NO romper la CI" de la nota del capítulo.

La raíz debe llevar `resolver = "3"` explícito: en un manifiesto virtual con
miembros en edición 2024, omitirlo produce un warning real de Cargo.

## Bitácora

- **2026-08-05** — Instalada la toolchain de Rust en la máquina de trabajo.
  Investigadas y verificadas contra documentación oficial las cuatro secciones
  del capítulo, más los detalles de workspace, perfiles, `cargo test` y las
  acciones de la CI. Publicada la teoría y redactada la spec Gherkin. Corregidos
  además **dos fallos reales de la CI**: la guarda `detect-workspace` (que
  estaba en rojo desde el commit inicial) y el hueco de doc-tests.
- **2026-08-05** — Pablo aprobó los cuatro escenarios de `hello_world.feature`
  tal cual estaban redactados, incluyendo que `@s2`-`@s4` requieran un test de
  integración. Checkpoint C2 cerrado. El capítulo pasa a fase de
  implementación: le toca a Pablo escribir el ejercicio.
- **2026-08-07** — Pablo crea el workspace y el crate en tres commits
  (`f78ed5b`, `ae3dcee`, `2bec7f7`). Compila y pasa `fmt`, `clippy` y `build`.
  El `.gitattributes` añadido ese día deja los finales de línea deterministas,
  cosa que importa porque `@s2` exige salida en LF.
- **2026-08-07** — **La CI pasa a rojo, y es una mejora, no una regresión.**
  Hasta ese día la CI daba verde con cero tests: `cargo test` imprime
  `running 0 tests` y sale con `0`, así que los cuatro escenarios aprobados no
  estaban verificados por nada. El commit `13c70f5` añade la guarda
  `.github/scripts/verificar-cobertura-c4.sh` como último step, que exige que
  cada `@sN` de un `.feature` aprobado tenga al menos un test cuyo nombre lo
  mencione. Ahora la CI falla señalando los cuatro escenarios sin cubrir, con
  anotaciones a las líneas exactas del `.feature`. Si `current.md` te dice que
  la CI está en rojo, este es el motivo — y se arregla escribiendo los tests,
  no tocando la guarda.
- **2026-08-07** — Un diagnóstico del subagente `method-orchestrator` (el
  primero que se ejecuta en este repositorio) destapó que este propio archivo
  llevaba dos días desfasado: daba el paso 2 por íntegramente pendiente cuando
  el workspace ya existía, y no mencionaba la guarda C4 que tenía la CI en
  rojo. Corregido aquí. Encontró además cuatro discrepancias documentales más
  —en `README.md`, en los comentarios de versión de `ci.yml` y en el árbol de
  §6 de la nota del capítulo—, todas corregidas el mismo día.
