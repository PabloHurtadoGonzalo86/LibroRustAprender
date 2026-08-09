# Capítulo 2 — Propuesta de revisión del contrato (rango `1..=100`)

> **Estado: PROPUESTA. No aprobada. No aplicada.**
>
> Este documento **no es** el contrato. El contrato es
> [`chapters/ch02-guessing-game/features/guessing_game.feature`](../../chapters/ch02-guessing-game/features/guessing_game.feature),
> está `APPROVED by Pablo on 2026-08-07`, y **no se ha tocado**. Un `.feature`
> aprobado es intocable para Claude; reabrir C2 es decisión exclusiva de Pablo.
>
> Redactado el 2026-08-09, a petición explícita de Pablo, para que el cabo suelto
> anotado en `progress/current.md` se decida a propósito en vez de por descuido.

## 1. Cuál es exactamente el cabo suelto

El intervalo `1..=100` aparece en el `.feature` en **dos sitios**, y los dos son
no vinculantes por declaración del propio archivo:

- En la cabecera de comentarios: *«The Rust Book describes a secret integer in
  the inclusive range 1..=100…»*.
- En la descripción del `Feature`: *«The program lets a player find a secret
  integer from 1 through 100.»*

Y la cabecera del archivo dice, literal, qué obliga y qué no:

```text
# BINDING: the @sN scenarios below.
# NOT BINDING: this header and the Feature description.
```

Ninguno de los seis escenarios `@s1`–`@s6` menciona el rango. Los tres que
nombran un secreto usan el 42.

**Consecuencia, dicha sin adornos:** tal y como está aprobado, el contrato **no
obliga** al rango. Una implementación con secreto siempre 42, o con rango
`1..=1000`, pasaría los seis escenarios. Eso no es un fallo del contrato — es una
elección que nadie tomó explícitamente, y por eso está aquí.

## 2. Por qué no es trivial de arreglar

La dificultad real es que **el rango no es directamente observable**. El
escenario `@s1` ya prohíbe lo obvio:

```gherkin
And standard output does not reveal the secret number
```

Así que un escenario del tipo «el secreto está entre 1 y 100» no se puede
escribir mirando la salida: exigiría o bien revelar el secreto (rompe `@s1` y
rompe el juego), o bien ejecutar el programa muchas veces y observar la
distribución (una propiedad probabilística, que es justo lo que la cabecera del
contrato rechaza a propósito por producir pruebas inestables).

Cualquier propuesta que no resuelva eso no sirve.

## 3. La propuesta

Fijar el rango **desde fuera**, con dos intentos que están garantizadamente
fuera del intervalo. La idea es simple: si el secreto está en `1..=100`,
entonces `0` es menor que él **sea cual sea**, y `101` es mayor que él **sea cual
sea**. Los dos observables son deterministas sin conocer el secreto y sin
revelarlo.

```gherkin
  @s7
  Scenario: A guess below the whole range is always reported as too small
    Given the game has started with its secret number hidden
    When the player enters "0"
    Then standard output reports "Too small!"
    And the game asks for another guess

  @s8
  Scenario: A guess above the whole range is always reported as too big
    Given the game has started with its secret number hidden
    When the player enters "101"
    Then standard output reports "Too big!"
    And the game asks for another guess
```

Comprobación contra las seis reglas de redacción de `CLAUDE.md`:

| Regla | ¿Se cumple? |
| --- | --- |
| Un solo `When` por escenario | Sí — por eso son dos escenarios y no uno con dos intentos. |
| Sin detalles de implementación | Sí — no nombra función, tipo, firma ni API de `rand`. |
| Un `Given` inicial que fije el estado | Sí, y reutiliza el de `@s1` en vez de inventar otro. |
| Código de salida exacto | No aplica: ninguno de los dos escenarios termina el proceso. |
| Errores separados por causa | No aplica: no son rutas de error. |
| Descripción del `Feature` con el porqué | Ya la tiene; no haría falta tocarla. |

### Qué prueba, y qué no

Honestidad primero, porque esto es lo que hay que sopesar antes de aprobar nada:

- **Sí prueba** que el secreto no puede caer fuera de `1..=100`. Un rango
  `0..=100` fallaría `@s7` en cuanto el secreto fuera 0; un rango `1..=1000`
  fallaría `@s8` en cuanto el secreto pasara de 101.
- **No prueba** que el secreto pueda llegar a valer 1 o 100, ni que la
  distribución cubra todo el intervalo. Eso sigue siendo probabilístico y sigue
  quedando fuera del contrato, exactamente igual que ahora.

O sea: convierte «el rango es una nota al margen» en «el rango tiene un techo y
un suelo exigibles». No lo convierte en «el rango está probado del todo», que no
es alcanzable con una prueba determinista.

## 4. Las tres opciones, con su coste

| Opción | Qué implica | A favor | En contra |
| --- | --- | --- | --- |
| **A. Dejarlo como está** | Cero cambios. El rango vive en la teoría y en el libro, no en el criterio de aceptación. | No reabre un contrato ya cerrado; C2 se firmó y se respeta. | El `.feature` describe en su prosa un juego que no exige. Un lector futuro puede creer que sí. |
| **B. Añadir `@s7` y `@s8`** | Reabrir C2, aprobar los dos escenarios, y **escribir sus dos tests**. | El contrato pasa a decir lo que la prosa ya afirmaba. | Cuesta trabajo real (ver §5) y toca un contrato en mitad de la implementación. |
| **C. Quitar el rango de la prosa** | Editar la descripción del `Feature` para que no prometa lo que no exige. | Elimina la contradicción sin añadir tests. | Aleja el ejercicio del libro, que sí fija `1..=100`. Y sigue siendo tocar un `.feature` aprobado. |

**Recomendación:** la **B**, pero **no ahora**. El motivo es de secuencia, no de
fondo: `progress/current.md` sitúa el capítulo en C3, con la implementación
empezada. Cambiar el criterio de aceptación a mitad de la implementación es
exactamente lo que la puerta C2 existe para evitar — «corregir un escenario mal
planteado sale barato, reescribir una implementación entera no». El momento
barato ya pasó; el siguiente momento barato es **antes de empezar el Capítulo 3**,
o al cerrar el 2 si Pablo decide que quiere el rango exigible antes de dar C7 por
bueno.

La **A** también es perfectamente defendible, y no hace falta justificarla mucho:
el libro fija el rango, la teoría lo explica, y el contrato mide comportamiento
observable. Lo único que no es defendible es dejarlo sin decidir.

## 5. Qué pasaría mecánicamente si se aprueba la B

Conviene saberlo antes, no después:

1. **La guarda C4 empezaría a exigir dos tests más.**
   `.github/scripts/verificar-cobertura-c4.sh` extrae las etiquetas `@sN` de las
   líneas de etiqueta reales del archivo; en cuanto `@s7` y `@s8` estén en el
   `.feature` y el capítulo tenga `Cargo.toml`, la guarda reclamará un test
   ejecutable cuyo nombre mencione `s7` y otro que mencione `s8`. Un `#[ignore]`
   no cuenta.
2. **En la rama `capitulo-2` eso no rompe ninguna CI**, porque `ci.yml` solo se
   dispara en push a `main` y en pull request contra `main`. Pero sí haría fallar
   la batería local —el sexto comando— hasta que los dos tests existan, que es el
   comportamiento correcto.
3. **El sello de aprobación habría que actualizarlo.** La línea
   `# Status: APPROVED by Pablo on YYYY-MM-DD` es la que consulta la guarda. Una
   revisión del contrato debería llevar fecha nueva y dejar constancia de que se
   reabrió C2, para que el sello no mienta sobre cuándo se aprobó lo que hay.
4. **Los tests los escribe Pablo.** Como siempre. Esta propuesta llega hasta el
   contrato y ni un paso más.

## 6. Qué NO se ha hecho

- No se ha modificado `guessing_game.feature`. Sigue `APPROVED` y con sus seis
  escenarios intactos.
- No se ha escrito ningún test ni ninguna línea de `chapters/ch02-guessing-game/src/`.
- No se ha dado nada por aprobado. Este documento es una propuesta y muere aquí
  si Pablo elige la opción A.

## 7. Referencias

- Contrato vigente:
  [`chapters/ch02-guessing-game/features/guessing_game.feature`](../../chapters/ch02-guessing-game/features/guessing_game.feature)
- El cabo suelto, tal como se anotó: [`progress/current.md`](../current.md)
- Reglas de redacción de escenarios: [`CLAUDE.md`](../../CLAUDE.md), sección
  «Cómo se escribe un escenario»
- Criterio del checkpoint C4: [`CHECKPOINTS.md`](../../CHECKPOINTS.md)
- La guarda que lo hace cumplir:
  [`.github/scripts/verificar-cobertura-c4.sh`](../../.github/scripts/verificar-cobertura-c4.sh)
