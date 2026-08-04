---
title: Memoria de patrones
description: Patrones, decisiones y aprendizajes reutilizables detectados a lo largo del repositorio.
sidebar:
  order: 1
---

`memoria/` es el sitio donde queda anotado, en prosa breve, cualquier patrón de diseño, idiom de Rust o decisión que demuestre ser realmente reutilizable en más de un capítulo. No es un resumen de teoría — eso vive en [Capítulos del libro](/LibroRustAprender/capitulos/) — ni un diario de cada sesión de trabajo. Es específicamente el sitio donde queda destilado *por qué* se eligió un camino y no otro, para no tener que reconstruir el mismo razonamiento la próxima vez que aparezca una situación parecida.

Un patrón no se añade por rutina al cerrar cada capítulo: se añade solo cuando, durante la implementación o el code review, aparece algo que claramente se va a repetir. Claude puede proponerlo y redactarlo, pero decidir que algo merece quedar como patrón permanente es siempre decisión de Pablo — es su repositorio de aprendizaje, y el criterio de "esto de verdad se va a repetir" lo pone quien está aprendiendo.

**Todavía no hay ningún patrón capturado.** El Capítulo 0 fue puramente teórico — la Introducción del libro no trae ejercicio de código — así que no dejó ningún patrón que anotar aquí. Los primeros patrones aparecerán a partir de los capítulos que sí tengan ejercicios.

Este sistema está inspirado, de forma deliberadamente simplificada, en el sistema privado de memoria organizacional de [Cenit Digital](https://github.com/Cenit-Digital). El detalle completo — de dónde viene la idea, qué cambia aquí, las categorías existentes y cómo se añade un patrón nuevo — vive en [`memoria/README.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/memoria/README.md), en el repositorio; la plantilla que se copia para documentar cada patrón nuevo es [`memoria/PLANTILLA.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/memoria/PLANTILLA.md).
