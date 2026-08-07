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

:::note[Una consecuencia práctica de Cargo, para cualquier capítulo]
Que el `.feature` exista y esté aprobado **antes** que el código tiene un efecto colateral que conviene saber de antemano: cuando llega el momento de implementar, `chapters/chNN-<slug>/` ya existe como directorio, aunque solo sea por su carpeta `features/`. Así que el comando que parece obvio, `cargo new chapters/chNN-<slug>`, falla siempre (`error: destination ... already exists`). El que sirve es **`cargo init`**, que sí acepta un directorio ya existente y respeta lo que haya dentro. El detalle, con la salida real y la cita oficial de Cargo, está en la nota del [Capítulo 1](/LibroRustAprender/capitulos/ch01-getting-started/).
:::
