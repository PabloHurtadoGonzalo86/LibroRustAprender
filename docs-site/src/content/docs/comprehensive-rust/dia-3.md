---
title: "Día 3 — Memoria: ownership, punteros inteligentes, borrowing y lifetimes"
description: "El tercer día de Rust Fundamentals: gestión de memoria, semántica de movimiento, Box y Rc, el borrow checker, mutabilidad interior y tiempos de vida."
sidebar:
  order: 6
---

El tercer día de *Rust Fundamentals* cubre lo que en el libro oficial está repartido
entre el **Capítulo 4** (ownership, referencias y slices), el **Capítulo 10.3**
(lifetimes) y el **Capítulo 15** (punteros inteligentes y mutabilidad interior). La
correspondencia completa, capítulo a capítulo, está en el
[mapa](/LibroRustAprender/comprehensive-rust/mapa/); la teoría del libro, en
[capítulos](/LibroRustAprender/capitulos/).

De los cuatro días de fundamentos, **este es el que más compensa** para alguien que
viene del libro. No porque el libro esté mal en el Capítulo 4 —no lo está—, sino por
dos motivos concretos que se sostienen al leer las páginas: el curso explica los
errores de préstamo **por su causa física** en vez de por la regla que los prohíbe, y
adelanta a este día material que el libro deja para once capítulos después (la
mutabilidad interior del Capítulo 15.5).

El día está partido en dos sesiones. La mañana declara 3 minutos de bienvenida,
1 hora de *Memory Management* y 55 minutos de *Smart Pointers* — "about 2 hours and
20 minutes" con los descansos incluidos, según
[`welcome-day-3`](https://google.github.io/comprehensive-rust/welcome-day-3.html). La
tarde declara 1 hora y 15 minutos de *Borrowing* y 1 hora y 5 minutos de *Lifetimes*,
unas 2 horas y 30 minutos en total
([`welcome-day-3-afternoon`](https://google.github.io/comprehensive-rust/welcome-day-3-afternoon.html)).

## Resumen

| Segmento | Qué cubre | Capítulo del libro equivalente |
| --- | --- | --- |
| [Memory Management](https://google.github.io/comprehensive-rust/memory-management.html) | Pila y montón, enfoques de gestión de memoria, ownership, movimiento, `Clone`, tipos `Copy`, `Drop` | Cap. 4.1 · Cap. 15.3 (`Drop`) |
| [Smart Pointers](https://google.github.io/comprehensive-rust/smart-pointers.html) | `Box<T>`, `Rc`, objetos de trait con propiedad | Cap. 15.1 · 15.4 · Cap. 18.2 (`dyn`) |
| [Borrowing](https://google.github.io/comprehensive-rust/borrowing.html) | Referencias compartidas, borrow checker, errores de préstamo, mutabilidad interior con `Cell` y `RefCell` | Cap. 4.2 · Cap. 15.5 |
| [Lifetimes](https://google.github.io/comprehensive-rust/lifetimes.html) | Préstamos a través de funciones, anotaciones, elisión, lifetimes en structs | Cap. 10.3 |

## Mañana

### Memory Management

Empieza con un [repaso de la memoria del
programa](https://google.github.io/comprehensive-rust/memory-management/review.html):
la pila como "continuous area of memory for local variables", de tamaño fijo conocido
en compilación y extremadamente rápida porque basta con mover el puntero de pila; el
montón para valores cuyo tamaño se decide en ejecución, algo más lento por la
contabilidad que exige y sin garantía de localidad. El ejemplo es un `String`, con
capacidad, longitud y puntero en la pila y los bytes en el montón. La página incluye,
además, una demostración con `std::mem::transmute` para inspeccionar esa
representación, marcada explícitamente como código inseguro y didáctico.

La página que de verdad aporta es [Approaches to Memory
Management](https://google.github.io/comprehensive-rust/memory-management/approaches.html),
y conviene precisar qué es y qué no es. **No hay ningún diagrama ni eje cartesiano**
que sitúe los lenguajes en dos dimensiones: lo comprobé descargando la página. Lo que
hay es un encuadre en tres viñetas que enfrenta dos propiedades, control y seguridad,
y presenta a Rust como la tercera opción:

| Enfoque | Cómo lo enuncia el curso | Lenguajes que cita |
| --- | --- | --- |
| Manual | "Full control via manual memory management" | C, C++, Pascal |
| Automático | "Full safety via automatic memory management at runtime" | Java, Python, Go, Haskell |
| Rust | "Full control *and* safety via compile time enforcement of correct memory management" | — |

Ese encuadre es el valor real del segmento: el libro explica *qué hace* el ownership,
pero no coloca a Rust en un mapa de decisiones de diseño de lenguajes. El curso sí, y
lo hace en una sola pantalla. Del enfoque manual dice, sin adornos, "studies show,
programmers make mistakes"; del automático, que se implementa normalmente con conteo
de referencias o recolección de basura.

Lo demás del segmento es equivalente al libro, con dos matices que suman:

- [Move
  Semantics](https://google.github.io/comprehensive-rust/memory-management/move.html)
  compara con C++ de forma explícita: allí `=` copia y el movimiento es opt-in con
  `std::move`; en Rust el movimiento es el defecto y la copia profunda es la que hay
  que pedir con `.clone()`. Es la misma idea del Capítulo 4.1 del libro, pero
  argumentada contra un lenguaje concreto en vez de en abstracto. Útil solo si vienes
  de C++.
- [Copy
  Types](https://google.github.io/comprehensive-rust/memory-management/copy-types.html)
  deja clara la exclusión mutua que el libro menciona de pasada: copiar es una copia
  bit a bit sin lógica a medida (a diferencia de los copy constructors de C++), y
  "copying does not work on types that implement the `Drop` trait". Un tipo no puede
  ser `Copy` y `Drop` a la vez.

La página de [`Drop`](https://google.github.io/comprehensive-rust/memory-management/drop.html)
sí contiene algo que el libro no razona igual de bien. `Drop::drop` recibe `&mut self`
y no `self`, y el curso da el motivo en una línea: si tomara `self`, al final del
bloque se llamaría a `std::mem::drop` sobre ese valor, lo que provocaría otra llamada a
`Drop::drop` — "and a stack overflow!". También separa las dos cosas que comparten
nombre: `std::mem::drop` es una función vacía cuyo único efecto es *tomar la
propiedad*, y por eso sirve para liberar antes de tiempo un candado o un fichero;
`std::ops::Drop::drop` es el método del trait, que no se puede llamar a mano.

:::note[Por qué esta página vale el rato]
El libro (Cap. 15.3) también dice que no se puede llamar a `drop` directamente. El
curso explica *por qué la firma tiene que ser así*, que es una pregunta distinta y la
que de verdad se te queda.
:::

### Smart Pointers

[`Box<T>`](https://google.github.io/comprehensive-rust/smart-pointers/box.html) se
presenta como un puntero con propiedad a datos en el montón, comparable a
`std::unique_ptr` de C++ pero con la garantía añadida de no ser nunca nulo. De ahí
salen los dos usos: tipos recursivos o de tamaño dinámico, que no se pueden almacenar
en línea sin una indirección, y transferir la propiedad de datos grandes sin copiarlos
por la pila. La garantía de no-nulidad se conecta además con la *niche optimization*
del compilador para ciertos enums.

[`Rc`](https://google.github.io/comprehensive-rust/smart-pointers/rc.html) es más
breve de lo que su importancia sugiere. Deja dicho que `Rc::clone` es superficial
—incrementa el contador, no clona el dato—, remite a `Arc` y `Mutex` para contextos
multihilo, y menciona `Rc::downgrade` hacia `Weak` para romper ciclos, "likely in
combination with `RefCell`". Nombra también `make_mut` (clone-on-write) y
`strong_count`. **Aquí el libro es mejor**: el Capítulo 15.4 y sobre todo el 15.6
desarrollan las fugas por ciclos con un ejemplo completo, y el curso solo las nombra.

[Owned Trait
Objects](https://google.github.io/comprehensive-rust/smart-pointers/trait-objects.html)
es la excepción del segmento. Explica que los tipos que implementan un mismo trait
pueden tener tamaños distintos, lo que hace imposible un vector de valores `dyn`
directamente, y que la solución pasa por *fat pointers*: punteros de doble ancho con
una parte al dato y otra a la vtable. Y no lo deja en la afirmación — el ejemplo
imprime los tamaños de las referencias concretas frente a los de la referencia y la
caja al trait, para que la diferencia se vea. El libro (Cap. 18.2) presenta los objetos
de trait sin abrir la representación en memoria.

## Tarde

### Borrowing

[Borrowing a
Value](https://google.github.io/comprehensive-rust/borrowing/shared.html) es repaso:
una función toma prestados sus argumentos y quien la llama conserva la propiedad. Lo
interesante está en su sección *More to Explore*, que sugiere mirar el ensamblador
para comprobar que en release el compilador elimina copias por *inlining* y devuelve
valores en registros. Es un detalle de rendimiento que el libro no toca.

[Borrow
Checking](https://google.github.io/comprehensive-rust/borrowing/borrowck.html) es una
de las mejores páginas del día. Enuncia las dos reglas de forma cerrada: una
referencia no puede vivir más que el valor prestado, y para un valor dado, en un
momento dado, o hay una o más referencias compartidas, o hay exactamente una
referencia exclusiva. Hasta ahí, el libro dice lo mismo.

Lo que el libro **no** hace es nombrar el mecanismo. El curso sí: mueve una operación
de lectura antes de un préstamo mutable, el código pasa a compilar, y explica que "this
is a feature of the borrow checker called 'non-lexical lifetimes'". El término *NLL*
no aparece en el libro oficial, y es el que vas a encontrarte en mensajes del
compilador, issues y discusiones del lenguaje. La página remata con la precisión que
más malentendidos evita: el requisito es que las referencias en conflicto no *existan*
en el mismo punto, y "it does not matter where the reference is dereferenced".

[Borrow
Errors](https://google.github.io/comprehensive-rust/borrowing/examples.html) enseña
dos errores —añadir a una colección mientras se mantiene una referencia a uno de sus
elementos, e invalidación de iterador— y los explica por su **causa física**, no por la
regla: insertar elementos "can potentially invalidate existing references to the
collection's elements if the collection has to reallocate". Es decir, el `Vec` crece,
realoja su buffer, copia los elementos, y cualquier puntero al buffer viejo queda
colgando. La regla deja de ser una imposición del compilador y pasa a ser la
consecuencia lógica de cómo funciona un vector.

:::tip[La diferencia de enfoque, en una frase]
El libro te dice qué regla has roto. El curso te dice qué habría explotado si no
existiera la regla. Lo segundo se generaliza a código que aún no has escrito.
:::

**Mutabilidad interior**. El curso la introduce
[aquí](https://google.github.io/comprehensive-rust/borrowing/interior-mutability.html),
en el tercer día, pegada al borrow checker que la motiva; el libro la deja para el
Capítulo 15.5. La necesidad se plantea con un caso concreto: modificar datos teniendo
solo acceso de lectura, por ejemplo actualizar una caché interna desde un método que
no admite mutación. Y el curso insiste en que se trata de formas *seguras* de mutar
detrás de una referencia compartida, con comprobaciones en ejecución, no de esquivar
las garantías.

Presenta dos tipos, y esa es la segunda ventaja sobre el libro, que solo enseña
`RefCell`:

| Tipo | Cómo funciona | Coste |
| --- | --- | --- |
| [`Cell`](https://google.github.io/comprehensive-rust/borrowing/interior-mutability/cell.html) | Permite leer o escribir el valor con solo una referencia compartida, pero **no permite referencias al valor interior** | Ninguna comprobación en ejecución; a cambio hay que mover valores, "which can have its own cost" |
| [`RefCell`](https://google.github.io/comprehensive-rust/borrowing/interior-mutability/refcell.html) | Entrega `Ref` y `RefMut`, que se comportan como `&T` y `&mut T` vía `Deref`/`DerefMut` sin ser referencias de verdad | Un contador comprueba las reglas de préstamo en ejecución; violarlas falla en ejecución, no en compilación |

Conocer `Cell` cambia decisiones de diseño reales: para un contador o un flag,
`RefCell` es pagar una comprobación que no hacía falta. La página de `RefCell` menciona
también `OnceCell` y `OnceLock`, pero declara explícitamente que no hay contexto
suficiente para explicarlos a ese nivel del curso. El patrón `Rc<RefCell<T>>` **no
aparece** en esas dos páginas — para eso, el Capítulo 15.5 del libro sigue siendo la
referencia.

### Lifetimes

El segmento está construido como una escalera de seis páginas, y ese troceado es su
mérito frente al Capítulo 10.3, que aborda el problema casi de golpe.

1. [Borrowing and
   Functions](https://google.github.io/comprehensive-rust/lifetimes/simple-borrows.html)
   y [Returning
   Borrows](https://google.github.io/comprehensive-rust/lifetimes/returning-borrows.html):
   el valor devuelto por una función extiende el préstamo de uno o varios argumentos.
   Con un solo préstamo de entrada no hay ambigüedad. El ejemplo demuestra que
   reasignar la variable original mientras vive el resultado es un error de
   compilación.
2. [Multiple
   Borrows](https://google.github.io/comprehensive-rust/lifetimes/multiple-borrows.html):
   con dos préstamos de entrada y uno de salida hace falta anotar, y el motivo está
   dicho con una claridad que el libro no alcanza — al comprobar préstamos, "the
   compiler doesn't look at the body" de la función. Solo mira la firma. Las
   anotaciones no son burocracia: son la única información disponible.
3. [Borrow
   Both](https://google.github.io/comprehensive-rust/lifetimes/borrow-both.html):
   anotar los dos argumentos y el retorno con el mismo tiempo de vida significa que el
   resultado toma prestados **los dos**, aunque en ejecución solo se devuelva uno. La
   demostración consiste en intentar mutar cualquiera de ellos y ver que el compilador
   rechaza ambas. Las anotaciones expresan restricciones estáticas, no comportamiento
   en ejecución.
4. [Borrow
   One](https://google.github.io/comprehensive-rust/lifetimes/borrow-one.html): la
   contrapartida. Si el retorno solo depende de un argumento, anotar solo ese libera a
   quien llama, que puede descartar el otro mientras usa el resultado. Y si la
   implementación devolviera el argumento equivocado, el compilador lo rechazaría: la
   anotación es un contrato que el cuerpo tiene que cumplir.

Las dos últimas páginas son las que cambian cómo se piensa el tema.

[Lifetime
Elision](https://google.github.io/comprehensive-rust/lifetimes/lifetime-elision.html)
lista las tres reglas —cada argumento sin anotar recibe su propio parámetro; si solo
hay un tiempo de vida de argumento, se aplica a los retornos sin anotar; si hay varios
y el primero es `self`, se aplica ese— y añade la frase que reencuadra todo el asunto:
"This is not inference – it is just a syntactic shorthand". No hay ningún análisis
inteligente detrás. Es sustitución mecánica, y si las tres reglas no bastan, el
compilador exige la anotación. Presentarlo como inferencia, que es el efecto que
produce leerlo de pasada, lleva a esperar del compilador cosas que no hace.

[Lifetimes in Data
Structures](https://google.github.io/comprehensive-rust/lifetimes/struct-lifetimes.html)
cierra con un consejo de diseño explícito, que es exactamente lo que falta en el libro:
"When possible, make data structures own their data directly". Un struct con datos
prestados obliga a quien lo usa a conservar el original vivo, lo cual sirve para vistas
ligeras pero hace el tipo más incómodo. La consecuencia práctica para alguien que
empieza: si el compilador te está pidiendo un lifetime en un struct, la primera
pregunta no es cómo anotarlo, sino si ese struct no debería poseer sus datos.

## Los ejercicios de este día

:::caution[Cómo se leen aquí los ejercicios del curso]
Los ejercicios de Comprehensive Rust publican su solución **a un clic**: en las cuatro
páginas siguientes, el enlace "Next chapter" lleva directamente a la solución
(lo comprobé en las cuatro). Por eso aquí se leen como *"qué tipo de problema plantea
este tema"*, y **nunca** como el ejercicio del capítulo. El ejercicio del capítulo lo
define un contrato Gherkin aprobado por Pablo y lo implementa Pablo, según
[los límites del método](/LibroRustAprender/metodo/limites/).
:::

| Ejercicio | Qué problema plantea |
| --- | --- |
| [Builder Type](https://google.github.io/comprehensive-rust/memory-management/exercise.html) | Patrón builder con encadenamiento de métodos, `Into` para aceptar entradas flexibles, y un tipo que posee todos sus datos. Cinco huecos a completar. |
| [Binary Tree](https://google.github.io/comprehensive-rust/smart-pointers/exercise.html) | Árbol binario de búsqueda con `Option<Box<Node<T>>>` como subárbol: la combinación exacta de indirección y ausencia. |
| [Wizard's Inventory](https://google.github.io/comprehensive-rust/borrowing/exercise.html) | Provoca a propósito un conflicto de préstamos: mantener una referencia mutable a un elemento y a la vez eliminarlo de la colección que lo contiene. La página lo dice sin rodeos: el borrow checker se va a quejar. |
| [Protobuf Parsing](https://google.github.io/comprehensive-rust/lifetimes/exercise.html) | Parseo binario pasando slices, sin copiar nunca los datos subyacentes. Es el argumento práctico de por qué existen los lifetimes en structs. |

El de *Wizard's Inventory* es el más interesante de leer aunque no se resuelva: está
diseñado para chocar contra la regla de aliasing en un caso que parece razonable, que
es justo el escenario donde el borrow checker se vuelve frustrante si no se entiende.

## Qué leer de aquí, y cuándo

Recomendación honesta, ordenada por lo que aporta de verdad frente al libro.

**Léelo, aporta algo que el libro no da** (unos 25 minutos en total):

- [Borrow Checking](https://google.github.io/comprehensive-rust/borrowing/borrowck.html)
  — las dos reglas, los NLL con su nombre, y la precisión sobre *existir* frente a
  *desreferenciar*.
- [Borrow Errors](https://google.github.io/comprehensive-rust/borrowing/examples.html)
  — el realojo del `Vec` como causa física. La página que más cambia la relación con
  el compilador.
- [Lifetime Elision](https://google.github.io/comprehensive-rust/lifetimes/lifetime-elision.html)
  — abreviatura sintáctica, no inferencia.
- [Lifetimes in Data Structures](https://google.github.io/comprehensive-rust/lifetimes/struct-lifetimes.html)
  — el consejo de que los structs posean sus datos.
- [`Cell`](https://google.github.io/comprehensive-rust/borrowing/interior-mutability/cell.html)
  — el tipo que el libro no enseña.
- [`Drop`](https://google.github.io/comprehensive-rust/memory-management/drop.html)
  — por qué la firma es `&mut self`.
- [Approaches to Memory Management](https://google.github.io/comprehensive-rust/memory-management/approaches.html)
  — dos minutos, para situar por qué Rust está donde está.

**Léelo si te interesa la representación en memoria:**
[Owned Trait Objects](https://google.github.io/comprehensive-rust/smart-pointers/trait-objects.html)
(fat pointers y vtables) y la sección *More to Explore* de
[Borrowing a Value](https://google.github.io/comprehensive-rust/borrowing/shared.html)
(el compilador elimina copias en release).

**Sáltatelo, el libro lo cubre igual o mejor:** el repaso de pila y montón, `Ownership`,
`Move Semantics` (salvo que vengas de C++, donde la comparación con `std::move` sí
ayuda), `Clone`, `Box<T>` y sobre todo
[`Rc`](https://google.github.io/comprehensive-rust/smart-pointers/rc.html), que aquí es
notablemente más superficial que los Capítulos 15.4 y 15.6.

**Orden sugerido:** el libro primero, el curso después, y solo las siete páginas de la
primera lista. Este día del curso no sustituye al Capítulo 4 — lo comenta. Leerlo antes
de tener la mecánica del libro no ahorra tiempo, porque asume que el lector ya conoce
el modelo y está discutiendo sus motivos.

Más huecos del libro cubiertos por el curso, ordenados por lo que valen
profesionalmente, en
[lo que el libro no da](/LibroRustAprender/comprehensive-rust/lo-que-el-libro-no-da/).
