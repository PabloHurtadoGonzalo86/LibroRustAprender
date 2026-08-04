# Plantilla de patrón

> Cómo usar este archivo: cópialo dentro de la carpeta de categoría que
> corresponda (`ownership/`, `error-handling/`, `concurrencia/`,
> `tipos-y-genericos/`, `rendimiento/`, `testing/` o `api-design/`),
> renómbralo con un slug corto en minúsculas y guiones —por ejemplo
> `preferir-prestamo-sobre-clone.md`— y sustituye todo el contenido de
> ejemplo, incluido este aviso, por el patrón real.
>
> La cabecera de tres campos y los cuatro títulos de sección de más abajo
> son fijos: no los cambies, no los traduzcas ni los reordenes. Son las
> etiquetas que hacen que cualquier patrón de `memoria/` se lea y se busque
> de la misma forma, sea cual sea el capítulo del que salió. El texto que va
> debajo de cada título sí es tuyo: escríbelo para el patrón concreto que
> estás documentando, no dejes la guía de ejemplo.
>
> Antes de crear un patrón nuevo, repasa cuándo tiene sentido hacerlo y
> quién lo decide en [`README.md`](./README.md).

---

# <Nombre corto y concreto del patrón>

- **Origen:** capítulo o ejercicio de `LibroRustAprender` donde apareció por
  primera vez (por ejemplo, `ch04-understanding-ownership`), y la fecha en
  que se escribió este patrón (AAAA-MM-DD).
- **Validado en:** el mismo capítulo de `Origen` al crear el patrón. Se
  añade una entrada nueva cada vez que vuelve a demostrar que merece la
  pena en otro capítulo. Si solo hay una entrada, es porque todavía no se
  ha repetido — no hay que inflarlo para que parezca más probado de lo que
  es.
- **Categoría:** el nombre exacto de la carpeta de `memoria/` donde vive
  este archivo (`ownership`, `error-handling`, `concurrencia`,
  `tipos-y-genericos`, `rendimiento`, `testing` o `api-design`).

## El problema

Describe la situación concreta que se repitió: qué se estaba intentando
hacer, qué hacía que la solución obvia no fuera buena, y en qué capítulo o
ejercicio se notó por primera vez. Sé específico — "manejar un error que
puede llegar desde dos fuentes distintas dentro de la misma función" orienta
la próxima vez que aparezca; "los errores son difíciles" no orienta nada.

## El patrón

Describe la solución que de verdad se aplicó, en términos concretos de
Rust: qué tipo, qué *trait*, qué estructura de control o qué firma de
función se usó para resolver el problema de arriba. Si ayuda a que se
entienda de un vistazo, incluye un fragmento corto de código — no hace
falta que sea el código real del ejercicio, puede ser una versión mínima
que ilustre la idea.

## Por qué esta y no otra alternativa

Nombra al menos una alternativa que se consideró, o que alguien empezando
en Rust probaría de forma natural, y explica por qué se descartó en este
caso: ¿tenía más código?, ¿escondía el error en vez de manejarlo?, ¿no era
idiomático?, ¿tenía un coste en tiempo de ejecución que la opción elegida
no tiene? Esta es la sección que más vale la próxima vez, porque evita
volver a dudar lo mismo desde cero.

## Cuándo NO aplica

Marca explícitamente los límites del patrón: en qué situación parecida no
hay que aplicar esto sin pensarlo de nuevo. Todo patrón deja de ser la
mejor opción en algún caso; si no se te ocurre ninguno todavía, es probable
que el patrón esté descrito de forma demasiado general.
