# Sesión actual

- **Capítulo en curso:** Capítulo 1 — *Getting Started*
- **Fase:** spec-gherkin (esperando la aprobación de Pablo)
- **Estado:** teoría publicada; toolchain instalada y verificada. El contrato
  Gherkin del ejercicio está redactado pero **sin aprobar**; hasta que Pablo lo
  apruebe no se escribe una sola línea de la solución (checkpoint C2).

## Qué está hecho

- **Toolchain instalada y verificada en local** (Windows 11, `x86_64-pc-windows-msvc`):
  `rustc 1.97.1 (8bab26f4f 2026-07-14)`, `cargo 1.97.1 (c980f4866 2026-06-30)`,
  `clippy 0.1.97`, `rustfmt 1.9.0-stable`, `rustup 1.29.0`. Perfil `default`, así
  que `cargo fmt` y `cargo clippy` funcionan sin instalar nada más. Visual Studio
  2022 Community + Windows SDK 10.0.26100.0 quedaron instalados durante el
  proceso: son los que aportan el enlazador que el objetivo MSVC necesita, y se
  comprobó compilando y ejecutando un binario de prueba fuera del repositorio.
- **Teoría publicada** en `docs-site/src/content/docs/capitulos/ch01-getting-started.md`,
  verificada contra las páginas oficiales del capítulo (las cuatro de `ch01` más
  el Apéndice G) y contra la documentación oficial de `rustup`, Cargo y `rustc`
  para lo que no sale del libro. Salvo los bloques que la nota marca
  explícitamente como "salida que muestra el libro", toda la salida de terminal
  está reproducida en local (checkpoint C1).
- **Spec Gherkin redactada** en
  `chapters/ch01-getting-started/features/hello_world.feature`, en estado
  BORRADOR.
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

1. **Pablo aprueba (o corrige) el `.feature`.** Es la única puerta humana
   obligatoria del proceso. Nada de código hasta entonces.
2. **Pablo escribe el ejercicio.** Dos partes:
   - *A mano con `rustc`, fuera del repositorio* — un `main.rs` suelto en un
     directorio temporal, `rustc main.rs`, ejecutarlo. Es para ver el compilador
     desnudo y los tres artefactos de Windows (`.rs`, `.exe`, `.pdb`). **No se
     comitea.**
   - *Con Cargo, dentro del repositorio* — el crate
     `chapters/ch01-getting-started/`, que sí se comitea y cuyo contrato es el
     `.feature`.
3. **Code review de Claude** contra el `.feature` aprobado y contra los
   estándares de `README.md` (checkpoint C5).
4. **CI en verde** y cierre del capítulo (C6 y C7).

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
  estaba en rojo desde el commit inicial) y el hueco de doc-tests. Capítulo
  abierto, pendiente de aprobación de la spec.
