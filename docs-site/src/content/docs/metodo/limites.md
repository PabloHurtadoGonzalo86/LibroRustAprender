---
title: Los límites de Claude
description: "La frontera entre lo que Claude hace y lo que nunca hace en este repositorio: Pablo implementa, Claude revisa."
sidebar:
  order: 4
---

En `LibroRustAprender`, el código de la solución de cada ejercicio lo escribe siempre Pablo. Nunca Claude. Esta es la decisión de diseño más importante de todo el repositorio, y esta página existe para que quede dicha sin ningún margen de ambigüedad.

## Qué hace Claude aquí

- **Explica teoría.** Cada capítulo del libro se resume y documenta en español, con precisión técnica, antes de tocar ningún ejercicio.
- **Redacta la spec de cada ejercicio en Gherkin.** Propone los escenarios de aceptación; Pablo tiene que aprobarlos explícitamente antes de que exista una sola línea de código de la solución.
- **Hace code review estricto.** Pero solo DESPUÉS de que Pablo termine de implementar — nunca antes, y nunca en su lugar.
- **Documenta.** La teoría, los checkpoints cumplidos, el histórico de progreso, y este propio sitio.

## Qué no hace Claude, nunca

Claude no escribe, no propone como diff y no "arregla por encima" el código de la solución de un ejercicio. Esto aplica igual si se le pide de forma directa — en una conversación interactiva, en un issue de GitHub, o mencionando `@claude` en un pull request de este repositorio. La respuesta correcta en esos casos es explicar el concepto o señalar dónde está el problema, nunca entregar la solución ya escrita.

## La frontera ya no es solo texto

Hasta el 7 de agosto de 2026, todo lo de arriba vivía únicamente como
instrucción escrita. `CODEOWNERS` y la protección de rama de `main` existían,
pero bloquean la *fusión*, no la *escritura*: entre que Claude editaba un
archivo y que alguien revisaba el pull request no había nada que lo impidiera.

Desde entonces hay una capa más, y es técnica. El archivo
[`.claude/settings.json`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/.claude/settings.json)
deniega la edición de `chapters/**/src/**`, `tests/`, `benches/` y `examples/`
en la propia llamada a la herramienta, y también los dos comandos de la
toolchain que reescriben código sin pasar por ella (`cargo fix` y
`cargo clippy --fix`). A eso se suma que, de los nueve subagentes definidos en
[`.claude/agents/`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/tree/main/.claude/agents),
**siete no tienen herramientas de escritura en absoluto**, y los dos que sí las
tienen —los que redactan las specs Gherkin y las notas de diseño— no tienen
acceso a la shell, que es la única vía por la que podrían alcanzar el código de
un ejercicio por otro camino.

Conviene decir también lo que esa capa **no** cubre, para que nadie confíe de
más: no gobierna lo que se haga por shell (no existe forma de expresar una
denegación por ruta para un comando de terminal), y no distingue por contenido,
así que la regla de no modificar un `.feature` ya aprobado sigue dependiendo del
texto. El detalle completo, con sus límites dichos sin adornos, está en
[`.claude/README.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/.claude/README.md).

## Un mecanismo aparte, no una excepción: referencia después de cerrar

Una vez un capítulo está cerrado del todo (Pablo ya implementó, sus tests están en verde, el review de Claude está resuelto, y el capítulo consta en el histórico), Pablo puede pedir — capítulo a capítulo, nunca de oficio — que Claude escriba una implementación alternativa comentada, a modo de material de estudio. Vive fuera de `chapters/`, como una página más de este sitio de documentación, no como un crate ni una `src/` paralela. La frontera de arriba no se toca: la implementación de Pablo sigue siendo la única que existe dentro de `chapters/*/src/`, la única que compila como parte del ejercicio, y la única que se evalúa contra el `.feature` aprobado.

## Por qué existe esta frontera

El objetivo de `LibroRustAprender` no es producir ejercicios terminados lo más rápido posible: es que Pablo llegue a poder trabajar como Rust Engineer de forma profesional. Ese objetivo se consigue practicando — luchando con el borrow checker, leyendo un error del compilador hasta entenderlo, decidiendo una firma de función y viviendo con las consecuencias de esa decisión. Un agente que implementara los ejercicios de forma autónoma completaría el repositorio más rápido, pero eliminaría precisamente la parte del proceso que produce el aprendizaje. El code review de Claude, además, solo tiene sentido si hay algo que Pablo escribió de verdad para revisar.

## En contraste con el harness original

La disciplina de checkpoints y de especificación en Gherkin de este repositorio está adaptada de [`TemplateSSDUncleBob`](https://github.com/Cenit-Digital/TemplateSSDUncleBob), la plantilla pública de [Cenit Digital](https://github.com/Cenit-Digital). Pero ese harness original está pensado para lo contrario de lo que se busca aquí: ahí, un subagente de IA (`tdd_craftsman`) implementa el código de forma autónoma dentro de su propio ciclo TDD, con la única puerta humana situada *antes*, sobre el contrato Gherkin — y todo el proceso se apoya además en un backlog máquina-legible (`feature_list.json`) y en prueba de mutación automatizada, porque está pensado para producir software verificado a la velocidad de varios agentes trabajando en paralelo.

| | `TemplateSSDUncleBob` (harness original) | `LibroRustAprender` (este repositorio) |
| --- | --- | --- |
| Quién implementa | Un subagente de IA, de forma autónoma | Pablo, siempre |
| Puerta humana | Antes de implementar, sobre el contrato Gherkin | Antes de implementar (aprobar el Gherkin) — la única puerta humana. Después, review de Claude: no es una segunda aprobación humana |
| Verificación | Tests y prueba de mutación automatizada | Tests, `clippy`/`rustfmt`, y code review humano-asistido |
| Backlog | `feature_list.json` máquina-legible | Tabla de progreso en `README.md` y `progress/current.md` |

`LibroRustAprender` adopta la disciplina de specs, checkpoints y verificación de ese harness porque es una buena disciplina de ingeniería con independencia de quién escriba el código. Excluye, a propósito, toda la maquinaria de implementación autónoma — porque aquí el objetivo no es que el código se escriba solo, es que Pablo aprenda a escribirlo.

La versión completa de esta regla — la que Claude Code carga automáticamente antes de trabajar en este repositorio, tanto en una sesión interactiva como a través del bot `@claude` — vive en [`CLAUDE.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/CLAUDE.md), en la raíz del repositorio.
