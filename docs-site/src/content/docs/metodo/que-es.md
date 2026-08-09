---
title: Qué es este método
description: De dónde viene la disciplina de specs y checkpoints de este repositorio, y por qué cada ejercicio empieza con una spec en Gherkin.
sidebar:
  order: 2
---

El método de trabajo de `LibroRustAprender` — teoría explicada, spec de aceptación aprobada antes de programar, implementación, code review estricto y checkpoints objetivos por capítulo — no se inventó para este repositorio. Es una adaptación, deliberadamente simplificada, del harness [`TemplateSSDUncleBob`](https://github.com/Cenit-Digital/TemplateSSDUncleBob) de [Cenit Digital](https://github.com/Cenit-Digital), que a su vez generaliza el flujo de desarrollo asistido por IA popularizado por [BettaTech](https://github.com/betta-tech/harness-sdd) a partir del enfoque de Robert C. Martin ("Uncle Bob").

"Spec-driven" aquí significa una cosa muy concreta: antes de que exista una sola línea de código de la solución de un ejercicio, existe un contrato — la spec en Gherkin — que describe exactamente qué comportamiento tiene que cumplir esa solución para considerarse terminada. Pablo tiene que aprobar ese contrato explícitamente antes de empezar a programar; es la única puerta de aprobación humana obligatoria de todo el proceso, y está puesta ahí a propósito: corregir un escenario mal planteado sale barato, reescribir una implementación entera no.

Rust ya obliga a ser preciso — el compilador no permite ambigüedad —, pero eso no dice nada sobre si el *comportamiento* de un programa es correcto. Escribir el criterio de aceptación en Gherkin, con escenarios etiquetados (`@s1`, `@s2`...) y un `Then` que afirma algo comprobable — una salida concreta, una variante de `Result`/`Option`, un código de salida — nunca algo tan vago como "funciona bien", obliga a decidir de antemano qué significa "terminado" para ese ejercicio. Ese hábito, separar qué tiene que pasar de cómo conseguir que pase, es exactamente el que se espera de un ingeniero de software profesional, y es tan o más valioso que el propio código Rust que produce.

No se usa ningún runner de BDD (nada de `cucumber-rs` ni equivalente): cada escenario del `.feature` se traduce a mano a un test de Rust normal, con un nombre que deja claro qué escenario cubre. El Gherkin no es un formato de test ejecutable en este repositorio — es la especificación legible que Pablo aprueba y contra la que Claude revisa después.

## Dos fuentes, un solo temario

El 9 de agosto de 2026 el método incorporó una segunda fuente de teoría, [Comprehensive Rust](/LibroRustAprender/comprehensive-rust/), el curso del equipo de Android de Google. El motivo lo puso Pablo y conviene dejarlo escrito: el libro oficial, siendo correcto, le resulta **poco explicativo** en varios de sus capítulos centrales.

Lo que ese cambio **no** toca: el libro sigue fijando qué capítulos hay, en qué orden, con qué numeración y con qué ejercicio. Los seis pasos del método, los siete checkpoints y la puerta de aprobación humana sobre el Gherkin siguen exactamente igual.

Lo que sí toca, y es una cosa concreta: el checkpoint C1 pasa a exigir que la nota de teoría **consulte también el curso y diga por escrito si aporta algo para ese capítulo o no**. Las dos respuestas valen — de hecho, para el Capítulo 2 la respuesta correcta es que no aporta nada y el libro es mejor. Lo que no vale es dejar la casilla en blanco.

Cuando las dos fuentes discrepan hay un orden de precedencia, no una votación: primero la documentación normativa de Rust, después el libro, después el curso, y por encima de los tres lo que de verdad compila en la máquina. Está escrito como regla en [`CLAUDE.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/CLAUDE.md).

:::danger[Y una frontera nueva que se parece mucho a la de siempre]
Cada segmento del curso termina en un ejercicio **con la solución publicada a un clic**. Eso es incompatible con [la regla no negociable de este repositorio](/LibroRustAprender/metodo/limites/), así que los ejercicios del curso se leen como *qué tipo de problema plantea este tema* y nunca como el ejercicio del capítulo. Su código de solución no se copia a `chapters/` jamás: ni entero, ni a trozos, ni "adaptado".

No es una regla nueva. Es la de siempre, aplicada a una fuente que ahora pone la tentación mucho más cerca.
:::

:::note[Una consecuencia práctica de Cargo, para cualquier capítulo]
Que el `.feature` exista y esté aprobado **antes** que el código tiene un efecto colateral que conviene saber de antemano: cuando llega el momento de implementar, `chapters/chNN-<slug>/` ya existe como directorio, aunque solo sea por su carpeta `features/`. Así que el comando que parece obvio, `cargo new chapters/chNN-<slug>`, falla siempre (`error: destination ... already exists`). El que sirve es **`cargo init`**, que sí acepta un directorio ya existente y respeta lo que haya dentro. El detalle, con la salida real y la cita oficial de Cargo, está en la nota del [Capítulo 1](/LibroRustAprender/capitulos/ch01-getting-started/).
:::
