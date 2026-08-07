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

## Subagentes

En preparación. Se documentarán aquí, uno por uno, con sus herramientas y sus
límites, junto con el registro de qué se adoptó tal cual, qué se adaptó y cómo,
y por qué — sin omitir ninguna pieza de la plantilla original.
