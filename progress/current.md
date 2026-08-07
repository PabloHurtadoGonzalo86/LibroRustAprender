# Sesión actual

- **Capítulo en curso:** Capítulo 2 — *Programming a Guessing Game*.
- **Fase:** teoría y contrato de aceptación propuesto (C1 y C2).
- **Estado:** el Capítulo 1 está cerrado desde el 2026-08-07; no queda código
  de ejercicio pendiente en él. Para el Capítulo 2 existe teoría verificada y
  una spec Gherkin en estado `PROPOSED`; Pablo debe aprobarla o corregirla
  antes de que exista cualquier código bajo `chapters/ch02-guessing-game/`.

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
- **Contrato propuesto.**
  `chapters/ch02-guessing-game/features/guessing_game.feature` define los
  observables del juego, incluidos entrada inválida y EOF, sin prescribir la
  estructura del código ni marcar la spec como aprobada.

## Qué falta, y en qué orden

1. **Pablo revisa y aprueba (o corrige) la spec Gherkin propuesta.** Esta es la
   puerta C2 obligatoria. Los escenarios son un contrato de comportamiento, no
   una solución: si cambias un requisito ahora, se corrige antes de escribir
   Rust, que es el momento barato para hacerlo.
2. **Pablo implementa el juego y sus tests.** Claude no crea ni modifica
   `src/` ni `tests/` del ejercicio. Antes de escribir la primera línea habrá
   que añadir el miembro del capítulo al workspace junto con su primer
   `src/main.rs` en el mismo commit para no romper la CI.
3. **Code review C5, CI C6 y cierre C7.** Cuando el juego exista, Claude lo
   revisará contra la spec aprobada; después se comprobarán la batería local,
   los jobs de GitHub Actions y la documentación de cierre.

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
- El contrato no impone un API de `rand`. La nota distingue el API histórico
  del libro (`0.8.5`) del actual (`0.10.2`) para que Pablo elija una sola línea
  compatible y no las mezcle.
