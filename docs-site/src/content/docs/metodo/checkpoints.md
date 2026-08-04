---
title: Checkpoints
description: Qué significa que un capítulo esté "terminado" en este repositorio.
sidebar:
  order: 3
---

Un capítulo de este repositorio no se da por cerrado porque el código "ya funcione" o porque se haya probado a mano. Se cierra cuando pasa una checklist objetiva de siete puntos, pensada para que Claude aplique el mismo criterio capítulo tras capítulo y para que Pablo tenga una forma objetiva de decidir que un capítulo está listo antes de pasar al siguiente.

La checklist va desde que la teoría del capítulo está explicada (**C1**) hasta que el capítulo queda documentado y registrado en el histórico de progreso (**C7**). Por el medio están, entre otros, la aprobación explícita de la spec en Gherkin antes de escribir ningún código (**C2**), la confirmación de que fue Pablo quien implementó la solución — nunca Claude (**C3**) —, y que la integración continua esté en verde (**C6**).

Esta checklist vive en un único sitio, para no arriesgarse a que se desincronice de una copia: [`CHECKPOINTS.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/CHECKPOINTS.md), en la raíz del repositorio, es la referencia canónica. Esta página no repite su contenido, solo enlaza a él.
