# `.claude/` — subagentes y permisos locales

Esta carpeta adapta el `.claude/` de
[`TemplateSSDUncleBob`](https://github.com/Cenit-Digital/TemplateSSDUncleBob)
(Cenit Digital, MIT) al contexto de este repositorio. La plantilla original
está republicada íntegra, sin adaptar, en
[`PabloHurtadoGonzalo86/TemplateSSDUncleBob`](https://github.com/PabloHurtadoGonzalo86/TemplateSSDUncleBob)
por si hace falta consultarla.

**Criterio de adaptación, acordado con Pablo el 2026-08-07: las adaptaciones
modifican, nunca eliminan.** Ninguna pieza de la plantilla se descarta en
silencio. Lo que cambia en cada una es *quién tiene las manos en el teclado*,
no si la pieza existe — porque la
[regla innegociable de `CLAUDE.md`](../CLAUDE.md) es una restricción sobre las
**herramientas** que se le conceden a un agente, no sobre qué roles pueden
existir.

## `settings.json` — el primer candado técnico de la regla

Hasta ahora, "Claude nunca escribe el código de solución de un ejercicio" vivía
solo en el texto de `CLAUDE.md`, más `CODEOWNERS` y la protección de rama — que
bloquean el *merge*, no la *escritura*. Este archivo es la primera barrera que
actúa antes, en la propia llamada a la herramienta.

### Bloque `deny`

```json
"Edit(/chapters/**/src/**)"
"Edit(/chapters/**/tests/**)"
"Edit(/chapters/**/benches/**)"
"Edit(/chapters/**/examples/**)"
```

Cuatro detalles, todos deliberados:

- **`Edit(...)` y solo `Edit(...)`**, sin `Write(...)` ni `MultiEdit(...)`. La
  documentación oficial de Claude Code es explícita: las reglas `Edit` cubren
  todas las herramientas integradas que editan archivos, y escribir la regla
  como `Write(...)` hace que se acepte pero **nunca se consulte**, además de
  emitir un aviso en cada arranque.
- **Prefijo `/` (una sola barra)**, que ancla en la raíz de este repositorio —
  donde vive `.claude/` —, no en la raíz del sistema de archivos. Así la regla
  no depende del directorio desde el que se lance Claude, cosa que importa en
  Windows y con la ruta de OneDrive.
- **`**` y no `*`** en el segmento del capítulo: `*` solo casa dentro de un
  segmento de ruta, `**` atraviesa directorios. Así cubre también
  `src/bin/`, `src/modulos/` y cualquier subcarpeta futura.
- **Cuatro carpetas, no una.** `CLAUDE.md` veta `chapters/*/src/` y sus tests;
  `benches/` y `examples/` son también *targets* que la CI compila con
  `--all-targets` — es código de ejercicio con otro nombre. Coste cero hoy,
  hueco tapado antes de que exista.

```json
"Bash(cargo fix *)"
"Bash(cargo clippy --fix *)"
```

Son los dos comandos de la toolchain que **reescriben el código fuente sin
pasar por la herramienta `Edit`**, y por tanto sin tocar las reglas de ruta de
arriba. Denegarlos cierra la vía más plausible de violación accidental.

**Por qué NO se deniega `Bash(cargo fmt *)`**, aunque `cargo fmt --all` sin
`--check` también reescriba el fuente: una regla `deny` no admite excepciones
por `allow`, así que denegar el prefijo se tragaría también
`cargo fmt --all -- --check`, que es uno de los cinco comandos de la CI. El
control aquí es por omisión: la forma que reescribe simplemente no está en el
`allow`, así que pide permiso y la ve Pablo.

### Bloque `allow`

Solo comandos que **verifican**, nunca que modifican. Los cinco primeros son
literalmente los de `.github/workflows/ci.yml`, escritos como **cadena exacta y
sin comodín** — precisamente para que `cargo fmt --all` a secas quede fuera.

No se usa `Bash(cargo *)` ni `Bash(git *)`: el primero incluiría `cargo fix`,
`cargo add` e `cargo install`; el segundo, `git checkout --`, `git restore`,
`git reset --hard` y `git clean -fd`, cualquiera de los cuales puede borrar la
implementación en curso de Pablo. Que esos sigan pidiendo permiso es la
funcionalidad, no una molestia.

### Lo que este archivo NO cubre — leer antes de confiarse

- **No cubre Bash.** No existe forma de expresar "deny por ruta" para comandos
  de shell: `echo … > chapters/…/src/main.rs`, `sed -i` o `cp` escribirían
  igual. La mitigación es que la lista `allow` de Bash es corta y solo contiene
  comandos que no escriben fuente, así que cualquier otro dispara permiso.
- **No distingue por contenido.** La regla "no modificar un `.feature` que ya
  está `APPROVED`" depende de lo que hay dentro del archivo, no de su ruta, y
  denegar `chapters/**/features/**` impediría a Claude hacer su trabajo (el
  paso 2 del método). Sigue siendo una regla de prompt; la red real es el
  `git diff` de la PR y `CODEOWNERS`.
- **No cubre los `Cargo.toml`.** Coherente con `CLAUDE.md`, que veta `src/` y
  los tests, no los manifiestos — pero conviene saberlo.
- **`permissionMode` en el frontmatter de un agente lo neutralizaría.** Ninguno
  de los agentes de esta carpeta lo declara, y añadirlo debe tratarse como una
  violación del proceso, igual que un commit de Claude con código de solución.
- **No estorba al "material de referencia después de cerrar el capítulo"**
  (acordado el 2026-08-06): ese mecanismo vive en `docs-site/`, fuera de
  `chapters/`, así que estas reglas no lo bloquean. Dicho explícitamente para
  que nadie las relaje por ese motivo.

### Verificación pendiente

`settings.json` se lee **al arrancar la sesión**, así que las reglas no
surten efecto en la sesión que las crea. Se comprobó el 2026-08-07 escribiendo
una sonda en `chapters/ch01-getting-started/src/` (borrada acto seguido, sin
tocar `main.rs`): la escritura pasó, como era de esperar. **Queda pendiente
repetir esa comprobación en una sesión nueva** y anotar el resultado aquí.

## Relación con el resto de la defensa en profundidad

Esta es la capa **local** y la más temprana. No sustituye a nada de lo que ya
había:

| Capa | Qué bloquea | Cuándo actúa |
| --- | --- | --- |
| `CLAUDE.md` | Todo, por instrucción | Siempre, pero es texto |
| **`.claude/settings.json`** | **Edición por ruta** | **En la llamada a la herramienta** |
| `.github/CODEOWNERS` | Fusión sin revisión de Pablo | En el PR |
| Protección de rama en `main` | Fusión sin PR ni revisión | En el merge |

`CODEOWNERS` (`* @PabloHurtadoGonzalo86`) ya cubre esta carpeta, así que
cualquier PR que afloje estos permisos necesita revisión de Pablo.

## Subagentes: las nueve piezas, ninguna omitida

La plantilla trae nueve subagentes. **Los nueve están aquí**, adaptados. No se
descarta ninguno: lo que cambia en cada uno es *quién tiene las manos en el
teclado* y, cuando hace falta, el dominio al que se aplica.

| Original | Aquí | Herramientas | ¿Puede escribir código? |
| --- | --- | --- | --- |
| `tdd_craftsman` | `tdd-coach` | `Read, Grep, Glob, Bash` | **No** |
| `craftsman_lead` | `method-orchestrator` | `Read, Grep, Glob, Bash` | **No** |
| `mutation_tester` | `mutation-coach` | `Read, Grep, Glob` | **No** |
| `a11y_seo_auditor` | `docs-site-auditor` | `Read, Glob, Grep, Bash` | **No** |
| `judge` | `code-review-judge` | `Read, Glob, Grep, Bash` | **No** |
| `mentor` | `mentor` | `Read, Glob, Grep` | **No** |
| `gherkin_author` | `gherkin-author` | `Read, Write, Edit, Glob, Grep` | Solo `.feature` |
| `spec_partner` | `spec-partner` | `Read, Write, Edit, Glob, Grep` | Solo notas de diseño |
| `security_reviewer` | `security-reviewer` | `Read, Glob, Grep, Bash` | **No** |

Siete de los nueve **no tienen `Write` ni `Edit` en absoluto**. Los dos que sí
los tienen —los que escriben specs y notas de diseño— **no tienen `Bash`**, que
es la única vía por la que un agente con permiso de escritura podría alcanzar
`chapters/**/src/**` esquivando las reglas de ruta de `settings.json`. Esa
combinación no es casual: es la que hace que la regla no dependa de que cada
agente respete su propio prompt.

### Cómo se adaptó cada uno

**`tdd_craftsman` → `tdd-coach`.** El original implementa código y tests de
forma autónoma dentro de un ciclo TDD estricto — es justo lo que este
repositorio no quiere. Pero el ciclo TDD sigue haciéndose; lo que cambia es
quién lo ejecuta. Se conservan **las Tres Leyes del TDD y las tres fases
intactas**, y se le da `Bash` para que ejecute `cargo test` y **demuestre** el
rojo y el verde reales, en vez de preguntar "¿te falla?". Un entrenador que
pregunta no verifica nada.

**`craftsman_lead` → `method-orchestrator`.** El original orquesta un pipeline
de cinco fases entre ocho subagentes, leyendo `feature_list.json`. Aquí no hay
pipeline ni backlog máquina-legible, pero sí un método de seis pasos y siete
checkpoints, y es fácil perder de vista en qué punto se está — de hecho ya ha
pasado. Se convierte en un diagnosticador: lee el estado **real** del
repositorio y lo cruza con C1–C7. Detecta específicamente el falso verde de
`running 0 tests` y las discrepancias entre lo que `progress/current.md` afirma
y lo que el sistema de archivos demuestra: los dos errores que ya han ocurrido
de verdad aquí. **No lleva la herramienta `Agent`** — el repositorio decidió no
tener un sistema multi-agente, y mantenerlo plano es deliberado.

**`mutation_tester` → `mutation-coach`.** El original ejecuta prueba de mutación
automatizada y exige un score mínimo. Aquí no se ejecuta el mutador, porque
aplicar una mutación exigiría escribir en `chapters/*/src/`. Pero el concepto es
valiosísimo para quien aprende — *¿tus tests detectarían un fallo de verdad, o
solo pasan?* —, así que se conserva entero como ejercicio: propone mutaciones
concretas sobre el código que Pablo ya escribió y le hace razonar cuál de sus
tests fallaría. Si ninguno falla, ese es el hueco.

**`a11y_seo_auditor` → `docs-site-auditor`.** Se descartó en un primer análisis
con el argumento de que aquí no hay UI web. **Era falso**: `docs-site/` es un
sitio Astro + Starlight publicado en GitHub Pages, y es la cara pública del
proyecto. Mismo rol, aplicado al sitio de documentación, y centrado en lo que
depende del autor del contenido en vez de en lo que Starlight ya garantiza de
fábrica.

**`judge` → `code-review-judge`.** Es literalmente el checkpoint C5, y su tabla
`@s ↔ test` es el C4. Se adopta casi tal cual; se le cambia el nombre porque
"judge" a secas no dice de qué juzga. La adaptación importante es de tono: el
original podía ser todo lo directo que quisiera porque su feedback lo leía otro
agente que iba a reimplementar; aquí lo lee **quien está aprendiendo**, así que
puede señalar `archivo:línea` y nombrar el concepto, pero no pegar el bloque
corregido. Trae además una precisión que merece la pena destacar: si el
ejercicio está a medias, no solo se niega a revisarlo — se niega también a
enumerar "lo que falta por hacer" como lista de pasos, porque eso sería la
solución troceada. La frontera que traza: puede decir **qué escenario del
contrato no está cubierto**, nunca **cómo cubrirlo**.

**`mentor` → `mentor`.** El que menos cambia: su propósito declarado (enseñar)
ya coincide con el del repositorio. Se le añade un límite nuevo, propio de un
repo que sigue un libro en orden: no adelantar conceptos de capítulos que Pablo
todavía no ha estudiado.

**`gherkin_author` → `gherkin-author`.** Es el paso 2 del método, casi con las
mismas palabras. Se le retira `Bash`, se reapunta a la nota de teoría en vez de
a `project-spec.md`, y se le añade una **regla anti-solución** que el original
no necesitaba: los escenarios describen comportamiento observable, nunca
implementación — nombrar la función o la firma que Pablo debe elegir sería
resolverle el ejercicio en otro formato.

**`spec_partner` → `spec-partner`.** Debate el diseño antes del Gherkin. Cambia
el artefacto (`project-spec.md` → una nota por capítulo en `progress/specs/`) y
se le añaden preguntas pedagógicas que el original no tiene porque asume
producto y no aprendizaje: *¿se puede resolver el ejercicio sin usar el concepto
del capítulo?* Si la respuesta es sí, el ejercicio está mal planteado.

**`security_reviewer` → `security-reviewer`.** Su checklist original es de
aplicación web (XSS, SQL, sesiones, auth) y aquí no aplica casi nada — pero el
rol sí, así que la checklist **se reescribe para Rust en vez de eliminarse**:
pánico como modo de fallo, desbordamiento de enteros, validación en la frontera,
`unsafe`, concurrencia, dependencias nuevas. Es una puerta opcional: si el
capítulo no cruza ninguna frontera de confianza, la respuesta correcta es "no
aplica" y parar.

### Lo que la plantilla tiene y aquí no se reproduce

Tres piezas que no son subagentes y que sí quedan fuera, con su motivo:

- **`feature_list.json`** — backlog máquina-legible pensado para que un
  orquestador decida qué implementar. Aquí el estado vive en
  `progress/current.md` y `progress/history.md`, en prosa, y el "backlog" es el
  índice del libro.
- **`.harness/` y `bin/harness`** — un motor verificador en Node que ejecuta las
  fases del arnés. No viola ninguna regla (verifica, no implementa), pero está
  acoplado a `feature_list.json`, y lo que aporta aquí ya lo hace
  `.github/workflows/ci.yml` con los cinco comandos de cargo.
- **Los hooks de `settings.json`** — los de la plantilla ejecutan
  `node .harness/harness.mjs`, que aquí no existe. El hook que sí valdría la
  pena (interceptar escrituras por Bash, que es el hueco declarado más arriba)
  depende de semántica de bloqueo que no se ha verificado, así que no se añade
  a ciegas.

El inventario completo de los 128 archivos de la plantilla, con el veredicto de
cada uno, está en el libro mayor de adopción; estas tres son las únicas
decisiones que afectan al comportamiento de Claude en este repositorio.
