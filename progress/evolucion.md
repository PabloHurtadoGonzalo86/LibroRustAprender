# Registro de evolución

Bitácora **append-only** de cambios de método y de proceso en este
repositorio — no de capítulos del libro (eso es `progress/history.md`).
Aquí se anotan cosas como: cambios en `CLAUDE.md` o `CHECKPOINTS.md`,
ajustes de la CI o de los workflows de GitHub Actions, o propuestas del
ciclo de auto-mejora (`.github/workflows/auto-mejora.yml`).

Formato de cada entrada: `fecha — resumen del cambio — enlace al PR`. Las
entradas se ordenan de más reciente a más antigua, la más nueva arriba.
Nunca se borran ni se reescriben entradas anteriores; una corrección se
añade como entrada nueva.

## Entradas

- **2026-08-07** — Creado `LICENSE-THIRD-PARTY` y añadida la referencia
  cruzada en la sección de licencia del `README.md`. **Es una obligación legal,
  no una cortesía**: la plantilla de la que deriva buena parte del material de
  metodología de este repositorio (los nueve subagentes, el guardián de rutas
  sensibles, el `.editorconfig` y el `.gitattributes`) está bajo licencia MIT,
  y esa licencia exige literalmente que *"the above copyright notice and this
  permission notice shall be included in all copies or substantial portions of
  the Software"*. El archivo lista qué parte deriva de qué, ancla la
  atribución al commit exacto del origen (`695e87e`), y reproduce el texto
  íntegro de la licencia. Añadidos también al `.gitignore` cuatro bloques que
  faltaban (`.env*` con su excepción, logs, `*.tsbuildinfo` de `docs-site/`, y
  `Thumbs.db`/`desktop.ini` de Windows). Commit directo, sin PR.

- **2026-08-07** — Añadida la **guarda de cobertura C4** como último step de
  `ci.yml` (`.github/scripts/verificar-cobertura-c4.sh`). Motivo: la CI podía
  pasar en verde sin haber comprobado nada. Ocurrió de verdad — el Capítulo 1
  tenía sus cuatro escenarios aprobados, cero tests, y `cargo test` imprimía
  `running 0 tests` saliendo con `0`. Es la misma avería que ya motivó el job
  `detect-workspace`, y que la propia nota del Capítulo 1 describe: *"una CI que
  pasa sin haber comprobado nada entrena a confiar en ella sin motivo"*. La
  guarda falla si un escenario `@sN` de un `.feature` **aprobado** no tiene
  ningún test cuyo nombre lo mencione; un `.feature` en borrador se ignora a
  propósito, porque todavía no debe existir código. Se añaden `**/*.feature` y
  el propio script al filtro `paths:` — aprobar una spec cambia lo que la CI
  tiene que exigir. **Probada con una suite de regresión de 37 casos** (los 5
  estados obligatorios, 5 de fronteras de token, 16 de estado de la spec y 11
  estructurales), que destapó tres defectos del primer diseño, los tres
  corregidos antes de instalarla: (1) una línea de prosa que contuviera
  `status:` rompía la CI —el rojo espurio que este repositorio prohíbe—,
  arreglado anclando el marcador al inicio del comentario; (2) el marcador
  `Status:` apagaba la guarda **en silencio** ante variantes como
  `Status: approved` en minúsculas o `Estado: APROBADO`, arreglado con cuatro
  estados donde el ambiguo **falla** en vez de ignorarse; (3) un módulo
  `mod s1_helpers` daría cobertura aparente a todos sus tests, documentado como
  límite conocido. **Límites anotados en `CHECKPOINTS.md`**: la guarda mide el
  *nombre* del test, no su aserción, así que cierra el agujero de "no hay
  ningún test" pero no el de "el test no comprueba nada" — eso sigue siendo
  trabajo del review C5. Al instalarla, la CI pasa a **rojo** en el Capítulo 1,
  que es el resultado correcto: C4 no está cumplido. Commit directo, sin PR.

- **2026-08-07** — Completadas las **nueve piezas de subagente** de la
  plantilla en `.claude/agents/` (commits `fda5054` y `0bee299`), ninguna
  omitida, según el criterio que fijó Pablo: *las adaptaciones modifican, pero
  nunca eliminan*. Cuatro se habían clasificado antes como "no aplica" y esa
  clasificación era perezosa: `tdd_craftsman` → `tdd-coach` (conserva las Tres
  Leyes y el ciclo; cambian las manos), `craftsman_lead` →
  `method-orchestrator` (orquesta el método en vez de subagentes),
  `mutation_tester` → `mutation-coach` (el concepto sin el mutador
  automatizado), y `a11y_seo_auditor` → `docs-site-auditor` — este último se
  había descartado con el argumento falso de que aquí no hay UI web, cuando
  `docs-site/` es un sitio Astro publicado en GitHub Pages. Las otras cinco:
  `judge` → `code-review-judge`, `mentor`, `gherkin-author`, `spec-partner` y
  `security-reviewer`, a este último con la checklist de aplicación web
  reescrita entera para Rust en vez de eliminada. 4.075 líneas de prompt
  adaptado. **El invariante, comprobado con grep y no supuesto**: siete de los
  nueve no tienen `Write` ni `Edit` en absoluto, y los dos que sí los tienen no
  tienen `Bash` — la única vía por la que un agente con permiso de escritura
  podría alcanzar `chapters/**/src/**` esquivando las reglas de ruta. Commits
  directos, sin PR.

- **2026-08-07** — Adoptadas dos piezas más de la plantilla, ambas adaptadas:
  `.github/workflows/guard-sensitive-paths.yml` y `.editorconfig` (commit
  `404ef95`). El guardián de rutas sensibles conserva íntegro el mecanismo del
  original —etiquetar el PR con `permissions-change` y dejar un aviso en el
  summary, **sin bloquear**; el bloqueo real sigue siendo CODEOWNERS más la
  protección de rama— y cambia la lista de rutas por las que gobiernan a Claude
  aquí: `.github/workflows/`, `.github/CODEOWNERS`, `.claude/`, `CLAUDE.md`,
  `CHECKPOINTS.md` y cualquier `.feature` de un capítulo. Se conserva
  `pull_request_target` del original, y por el mismo motivo: así corre siempre
  la versión que está en `main`, de forma que un PR no puede neutralizar al
  guardián desde su propia rama; no hace checkout ni ejecuta código del PR. Se
  conserva también el `previous_filename`, sin el cual un simple rename de una
  ruta sensible escaparía. El `.editorconfig` conserva el criterio del original
  (UTF-8, LF, newline final, sin espacios finales salvo en Markdown, 2 espacios
  por defecto) y cambia la parte por lenguaje: 4 espacios para Rust, que es el
  valor por defecto de rustfmt. No compite con `cargo fmt` —que sigue siendo la
  autoridad y lo que exige la CI—, solo hace que el archivo nazca cerca de lo
  que rustfmt va a dejar. Commit directo, sin PR.

- **2026-08-07** — Añadido `.gitattributes` (commit `15ff6b0`), adaptado del de
  `TemplateSSDUncleBob` (Cenit Digital, MIT): se conserva su criterio —LF por
  defecto, CRLF solo para scripts de Windows— y se cambia la lista de
  extensiones por las de aquí (Rust + sitio Astro). El problema era real y
  latente: con `core.autocrlf=true` y sin este archivo, `git ls-files --eol`
  daba `src/main.rs` en LF pero `hello_world.feature` y la nota del capítulo en
  **CRLF** en la copia de trabajo. El índice estaba en LF en los tres, así que
  la CI nunca llegó a romperse — pero por suerte, no por diseño. Motivo
  específico de este repositorio: `@s2` exige salida terminada en un solo LF, y
  el contrato que lo afirma no debería vivir en un archivo con finales
  ambiguos. `git add --renormalize .` produjo un diff **vacío** (cero churn) y
  `fmt`/`clippy`/`build` siguieron en verde. Commit directo, sin PR.

- **2026-08-07** — Creado `.claude/` con `settings.json` y `README.md` (commit
  `8255496`): **el primer candado técnico de la regla innegociable**. Hasta
  ahora "Claude nunca escribe el código de solución" vivía solo en el texto de
  `CLAUDE.md`; `CODEOWNERS` y la protección de rama bloquean el *merge*, no la
  *escritura*. Ahora hay reglas `deny` que actúan en la propia llamada a la
  herramienta: `Edit(/chapters/**/{src,tests,benches,examples}/**)` y
  `Bash(cargo fix *)` / `Bash(cargo clippy --fix *)` — estos dos porque
  reescriben el fuente **sin pasar por `Edit`** y esquivarían las reglas de
  ruta. La sintaxis está verificada contra la documentación oficial de Claude
  Code (se usa `Edit(...)` y no `Write(...)`, que se acepta pero nunca se
  consulta; el prefijo `/` ancla en la raíz del repositorio). **Limitación
  anotada sin adornos**: no cubre Bash, no distingue por contenido (la regla del
  `.feature` `APPROVED` sigue siendo de prompt), y las reglas se leen al
  arrancar la sesión — probado el mismo día con una sonda, que pasó, como era
  de esperar. Queda pendiente re-verificarlo en sesión nueva. Commit directo,
  sin PR.

- **2026-08-07** — Corregida la ficha de entorno de la nota del Capítulo 1 y de
  `progress/current.md` (commit `8807927`), tras una re-verificación empírica
  en la máquina real. La nota afirmaba "no hay ni un mensaje del compilador
  inventado" mientras declaraba un entorno falso: decía `rustc 1.97.1` sobre
  `x86_64-pc-windows-msvc` en Windows 11 Pro, y lo medido es `rustc`/`cargo`
  **1.94.1** sobre **`stable-x86_64-pc-windows-gnu`** en Windows 11 Home (más
  `rustup 1.28.2`, `clippy 0.1.94`, `rustfmt 1.8.0-stable`, y un
  `rustup home: C:\Users\User\.rustup` que era un *placeholder* genérico). Los
  mensajes del compilador **sí eran reales** y se reprodujeron byte a byte;
  lo que no se sostenía era la ficha y cuatro afirmaciones dependientes de la
  toolchain: los tres archivos con `.pdb` (con la toolchain activa salen dos),
  los tamaños del `.pdb` (irreproducibles aquí, retirados en vez de
  sustituidos por otros inventados), el error de `-C split-debuginfo=off` (que
  en GNU compila; el que falla es `packed`), y que MSVC "es la que está
  montada" — está instalada pero **no enlaza**, por falta del Windows SDK
  (`LNK1181`) y porque el `link.exe` de Git for Windows gana en el `PATH`.
  Checkpoint C1 reabierto y vuelto a cerrar sobre datos medidos. Commit
  directo, sin PR.

- **2026-08-07** — Documentado `cargo init` en `CLAUDE.md` y en
  `docs-site/.../metodo/que-es.md` (commit `bbb59d1`). Hueco real que bloqueó a
  Pablo: como el `.feature` se aprueba (C2) antes de que exista código,
  `chapters/chNN-<slug>/` ya existe cuando toca implementar, así que
  `cargo new` falla siempre (`destination ... already exists`, exit 101,
  verificado en local) y hace falta `cargo init`. No estaba en ningún sitio de
  `docs-site/`. Se anota generalizado a todos los capítulos, no solo al
  primero. Commit directo, sin PR.

- **2026-08-06** — Probado en vivo `auto-mejora.yml` (run `31105761148`,
  disparado a mano con `workflow_dispatch`): terminó en éxito, sin tocar el
  repositorio (correcto, con el Capítulo 1 en curso), pero con
  `permission_denials_count: 4` y sin comportamiento de apertura de PR
  verificable. Investigado contra la documentación oficial de
  `anthropics/claude-code-action`: por defecto la acción **no** abre el
  Pull Request sola (solo comitea a una rama y da un enlace para que un
  humano la cree), lo que no cumplía lo pedido. Corregido: `claude_args`
  ahora fija explícitamente las herramientas permitidas (incluida
  `WebFetch`, necesaria para verificar contra fuentes oficiales), y un
  nuevo paso de workflow abre la PR de forma determinista usando el
  `branch_name` que expone la acción, solo si esa rama tiene cambios
  reales — ya no depende de que el modelo recuerde ejecutar `gh pr
  create`. Commit directo, sin PR.

- **2026-08-06** — Acordado con Pablo un mecanismo de "material de
  referencia después de cerrar": Claude puede escribir una implementación
  alternativa comentada de un capítulo, pero solo si (1) el capítulo ya
  está cerrado del todo (checkpoint C7), (2) Pablo lo pide explícitamente
  para ese capítulo, y (3) vive fuera de `chapters/`, como página de
  `docs-site/` — nunca como crate ni `src/` paralela. No es una excepción a
  la regla de "Pablo implementa, Claude nunca" de `CLAUDE.md`: esa regla no
  se ha tocado. Documentado en `CLAUDE.md` (nueva sección "Material de
  referencia, después de cerrar el capítulo") y en
  `docs-site/.../metodo/limites.md`. Commit directo, sin PR.

- **2026-08-06** — Activada la protección de rama en `main` (require pull
  request + revisión de CODEOWNERS antes de fusionar, sin
  `enforce_admins` para no bloquear los commits directos de Pablo, sin
  force-push ni borrado de rama) — cerraba el hueco de "Defensa en
  profundidad" que `CLAUDE.md` ya señalaba como pendiente. Añadido
  `.github/workflows/auto-mejora.yml`: ciclo de auto-mejora diario
  adaptado del concepto de Cenit Digital
  ([`ciclo-virtuoso`](https://cenit-digital.github.io/DocsTemplateSSDUncleBob/evolucion/ciclo-virtuoso/)),
  deliberadamente sin la pieza de implementación autónoma de código
  (`tdd_craftsman`) que sí tiene la plantilla original — aquí el bot solo
  toca documentación, specs Gherkin en estado propuesto, y este mismo
  registro. Creado este archivo. Commit inicial de este archivo hecho
  directamente por decisión de Pablo, sin PR — no hay enlace de PR para
  esta entrada.
