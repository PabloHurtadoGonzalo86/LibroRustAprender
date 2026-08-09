# Sesión actual

- **Capítulo en curso:** Capítulo 2 — *Programming a Guessing Game*.
- **Fase:** implementación de Pablo (C3).
- **Dónde vive el trabajo en curso:** rama **`capitulo-2`**, no `main`.
  El andamiaje del crate (commit `d0c3f28`) está ahí, intacto y pusheado.
- **Estado de `main`:** verde. El Capítulo 1 sigue cerrado desde el
  2026-08-07 y `main` no contiene todavía el crate del Capítulo 2.

## Qué está hecho

- **Cierre del Capítulo 1.** Pablo confirma que los ejercicios están bien y
  que el capítulo queda cerrado. La entrada de cierre está en
  `progress/history.md`; `README.md` marca el capítulo como completado.
  El run de CI `31172681643` ejecutó y pasó los jobs `rustfmt`, `clippy` y
  `build & test`, incluida la guarda C4. La documentación se desplegó con
  éxito en el run `31173006761`.
- **Investigación del Capítulo 2.** La nota del capítulo se verificó contra el
  capítulo oficial del libro, el Cargo Book, la biblioteca estándar y la
  documentación oficial actual de `rand`. La comparación entre el `rand 0.8.5`
  de los listados del libro y el API actual `rand 0.10.2` está documentada para
  no mezclar accidentalmente ambos APIs durante la implementación.
- **Contrato aprobado (C2).** Pablo aprobó explícitamente los seis escenarios
  de `guessing_game.feature` el 2026-08-07; C2 queda cerrado y el archivo
  conserva el sello de aprobación dentro de su cabecera. La spec define los
  observables del juego, incluidos entrada inválida y EOF, sin prescribir la
  estructura del código ni una API concreta de `rand`.
- **Andamiaje del crate (inicio de C3).** Pablo creó el crate con
  `cargo init`, declaró la dependencia `rand = "0.10.2"` y añadió el miembro al
  workspace, todo en el commit `d0c3f28`. `src/main.rs` es todavía el
  `Hello, world!` de la plantilla y `tests/` está vacío: la implementación
  está empezada, no hecha.

## El incidente del 2026-08-07, y por qué el trabajo se movió a una rama

`d0c3f28` se comiteó a `main` y **dejó la CI en rojo** (run `31204710953`).
No fue un fallo del andamiaje: `fmt`, `clippy`, `build` y los dos `cargo test`
pasaron los cinco. Falló el sexto step, la guarda de cobertura C4, con `exit 1`
y seis anotaciones — una por cada escenario `@s1`…`@s6` sin test.

La causa es un choque real del método, que hasta ese día no estaba escrito en
ninguna parte:

1. C2 aprueba el contrato **antes** de que exista código.
2. C3 necesita el crate para poder empezar, y crearlo hace aparecer
   `chapters/chNN-<slug>/Cargo.toml`.
3. La guarda C4 interpreta la existencia de ese manifiesto como *"ya hay
   código"*, y pasa de avisar a **exigir** un test por cada `@sN`.

Esos tests no pueden existir todavía. O sea: durante **toda** la ventana de
implementación, `main` no podía estar en verde — que es exactamente la avería
que la cabecera de la propia guarda dice querer evitar (*"una CI que falla por
una razón que no es el código entrena a ignorarla"*).

**La guarda no se tocó: es correcta.** Lo que se corrigió es dónde vive el
trabajo en curso. `d0c3f28` se revirtió de `main` (commit `5572c30`) y se
conserva íntegro en la rama `capitulo-2`. Tras el revert, los seis pasos de la
CI vuelven a pasar en local con `exit 0`, y la guarda entra por la rama
prevista para este estado: *"aprobada, pero aún no hay `Cargo.toml`. Se avisa,
no se bloquea."*

El detalle completo del cambio de proceso está en `progress/evolucion.md`.

## Cómo se sigue trabajando a partir de ahora

```bash
git switch capitulo-2      # aquí vive el Capítulo 2
```

Un push a `capitulo-2` **no dispara ningún workflow**: `ci.yml` solo se ejecuta
en push a `main` y en pull request contra `main`. Así que durante C3 no hay CI
que pueda estar roja, y la red de seguridad es la batería local — los **seis**
comandos, no cinco:

```bash
cargo fmt --all -- --check
cargo clippy --workspace --all-targets --all-features -- -D warnings
cargo build --workspace --all-targets
cargo test --workspace --all-targets
cargo test --workspace
bash .github/scripts/verificar-cobertura-c4.sh   # el que falló; no lo saltes
```

## Qué falta, y en qué orden

1. **Pablo implementa el juego y sus tests**, en la rama `capitulo-2`. Claude
   no crea ni modifica `src/` ni `tests/` del ejercicio.
2. **Batería local completa en verde**, incluida la guarda C4 con sus seis
   escenarios cubiertos.
3. **Pull request de `capitulo-2` a `main`.** Ahí corre la CI entera y la
   guarda C4 a plena potencia, que es el momento en que C4 debe ser exigible.
4. **Code review C5, CI C6 y cierre C7.**

## Decisiones de alcance ya tomadas

- La spec exige el comportamiento final del juego descrito por el libro:
  secreto entero en `1..=100`, comparaciones menor/mayor/igual, repetición
  hasta acertar y entrada no numérica que se ignora sin pánico.
- EOF se trata como una salida normal y finita. El libro no lo especifica,
  pero omitirlo deja la posibilidad de un bucle infinito al ejecutar tests con
  entrada redirigida.
- No se exige que dos ejecuciones produzcan secretos distintos: esa es una
  propiedad probabilística y produciría una prueba inestable. La elección de
  cómo hacer reproducible la aleatoriedad para los tests pertenece al diseño de
  Pablo, no al contrato.
- **Pablo eligió la línea `rand 0.10.2`** (el API actual), no el `rand 0.8.5`
  de los listados del libro. Las dos columnas de la tabla de la nota no se
  mezclan: a partir de aquí, la fuente de verdad es la documentación actual
  de `rand`.

## Cambio de método del 2026-08-09: hay una segunda fuente

No altera el estado del Capítulo 2 ni su contrato. Se anota aquí porque afecta a
cómo se escribirá la teoría del Capítulo 3 en adelante.

El repositorio incorpora **[Comprehensive Rust](https://google.github.io/comprehensive-rust/)**
(el curso de Google) como fuente complementaria. El libro sigue fijando el
temario y la numeración. El checkpoint **C1 gana tres casillas**: consultar el
curso y recoger lo que aporte **o decir por escrito que no aporta nada**, y
resolver explícitamente las discrepancias entre fuentes. El detalle está en
`CLAUDE.md`, sección "Las dos fuentes", y en `progress/evolucion.md`.

**Para el Capítulo 2, la respuesta ya está dada y es "no aporta nada".** El curso
no tiene ningún tutorial guiado equivalente, y el libro explica mejor el requisito
*caret* de las versiones, el papel de `Cargo.lock`, el ciclo de lectura de la
entrada estándar y el *shadowing*. La nota del capítulo lo dice y lo argumenta, en
una sección **aditiva** que no toca nada del material sobre el que Pablo está
implementando. O sea: **nada de lo que hay que hacer en C3 cambia.**

Tres reglas que sí aplican desde ya, si en algún momento se abre el curso:

1. Sus ejercicios traen la solución publicada a un clic. Se leen como *qué tipo
   de problema plantea el tema*, nunca como el ejercicio del capítulo, y su
   código no se copia a `chapters/`.
2. No se reproduce su código (Apache-2.0). Citas literales cortas, en inglés y
   con enlace.
3. Se enlaza la versión en inglés. Su `/es/` es una instantánea del 2024-07-19 a
   la que le faltan 224 de las 562 páginas del curso actual.

## Cabo suelto detectado en el contrato (no bloqueante)

El rango `1..=100` aparece **solo en la descripción del `Feature`**, que la
propia cabecera del archivo declara *no vinculante*
(`NOT BINDING: this header and the Feature description`). Ninguno de los
escenarios `@s1`…`@s6` lo fija: los que nombran un secreto usan el 42.

O sea: tal y como está aprobado, el contrato **no obliga** al rango. No se ha
tocado el `.feature` — está `APPROVED` y eso lo hace intocable para Claude.
Queda anotado aquí para que Pablo decida: o se deja así (el rango vive en la
teoría y en el libro, no en el contrato), o se abre una revisión explícita del
contrato para añadir un escenario que lo fije. Cualquiera de las dos es
defendible; darlo por hecho sin decidirlo, no.

**Desde el 2026-08-09 la decisión está preparada, no tomada.**
`progress/specs/ch02-guessing-game-revision-contrato.md` compara las tres
opciones con su coste y propone dos escenarios que fijarían el rango **sin
revelar el secreto ni depender del azar**: un intento de `0` siempre es
"Too small!" y uno de `101` siempre es "Too big!", sea cual sea el secreto, si de
verdad está en `1..=100`. Recomendación del documento: hacerlo, **pero no ahora**
— cambiar el criterio de aceptación a mitad de C3 es justo lo que la puerta C2
existe para evitar. El `.feature` sigue `APPROVED` y sin tocar. Decide Pablo.
