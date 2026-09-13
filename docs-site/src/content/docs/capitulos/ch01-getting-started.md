---
title: Capítulo 1 — Getting Started
description: "Teoría del Capítulo 1 — Getting Started: instalar Rust con rustup, compilar el primer programa a mano con rustc y hacer lo mismo con Cargo. Incluye lo que eso implica para el workspace y la CI de este repositorio."
sidebar:
  order: 3
---

> Fuente oficial: [ch01-00](https://doc.rust-lang.org/book/ch01-00-getting-started.html) · [ch01-01 Installation](https://doc.rust-lang.org/book/ch01-01-installation.html) · [ch01-02 Hello, World!](https://doc.rust-lang.org/book/ch01-02-hello-world.html) · [ch01-03 Hello, Cargo!](https://doc.rust-lang.org/book/ch01-03-hello-cargo.html) · y, para el modelo de releases, el [Apéndice G](https://doc.rust-lang.org/book/appendix-07-nightly-rust.html).
>
> Todas las citas del libro se verificaron descargando esas cinco páginas el **5 de agosto de 2026**. Las citas que no son del libro —libro de `rustup`, Cargo Book, referencia de `rustc`, rust-lang.org— llevan enlace a su propia página oficial y se verificaron igual.
>
> Sobre la salida de terminal: **salvo donde se diga explícitamente que es la que muestra el libro**, toda la que aparece aquí se reprodujo ejecutándola antes de escribirla, en la máquina de este repositorio y con esta configuración exacta: **Windows 11 Home (build 26200)**, toolchain **activa y por defecto `stable-x86_64-pc-windows-gnu`**, `rustc 1.94.1 (e408947bf 2026-03-25)` y `cargo 1.94.1 (29ea6fb6a 2026-03-24)`. Esa toolchain importa: esta máquina tiene también instalada `stable-x86_64-pc-windows-msvc`, pero **no enlaza** (§1), así que ninguna salida de esta página viene de ella, y las que dependen de la toolchain lo dicen en el sitio.
>
> No hay ni un mensaje del compilador inventado: los textos de error son literales, copiados de la ejecución. Lo que **no** se ha podido reproducir aquí está marcado como tal donde aparece — en concreto, todo lo relativo al archivo `.pdb` de la toolchain MSVC (§3). Donde algo no se pudo verificar, se dice. Dentro de una cita, `[…]` marca texto omitido.
>
> Última re-verificación empírica completa: **7 de agosto de 2026**.

El Capítulo 1 es corto de leer y largo de consecuencias: es el capítulo donde este repositorio deja de ser solo texto y pasa a tener un *crate* de Cargo, un workspace y una CI que de verdad compila algo.

El libro lo resume así ([ch01-00](https://doc.rust-lang.org/book/ch01-00-getting-started.html), literal):

> Let's start your Rust journey! There's a lot to learn, but every journey starts somewhere. In this chapter, we'll discuss:
>
> - Installing Rust on Linux, macOS, and Windows
> - Writing a program that prints `Hello, world!`
> - Using `cargo`, Rust's package manager and build system

## Una nota sobre esta página

Esta nota **no contiene el programa "Hello, world!" completo**, aunque el libro sí lo muestre. No es un olvido: la [regla no negociable de este repositorio](/LibroRustAprender/metodo/limites/) es que el código de los ejercicios lo escribes tú, y este capítulo tiene exactamente un ejercicio de código — ese programa. Copiarlo aquí lo dejaría sin sentido.

Lo que sí hay, y con más detalle del que da el libro, es la **anatomía** de ese programa: qué significa cada pieza y por qué. Esa es la parte que hay que entender para escribirlo; teclearlo después es lo de menos.

---

## 1. Instalación: `rustup`

### Qué es `rustup` y por qué no se instala `rustc` a secas

El libro es directo ([ch01-01](https://doc.rust-lang.org/book/ch01-01-installation.html), literal):

> The first step is to install Rust. We'll download Rust through `rustup`, a command line tool for managing Rust versions and associated tools.

La distinción importa. `rustup` **no es** el compilador: es el gestor de *toolchains*. Una toolchain es el conjunto `rustc` + `cargo` + librería estándar + herramientas para una versión y una plataforma concretas. `rustup` te deja tener varias instaladas a la vez (estable, beta, nightly, una versión fijada), cambiar entre ellas por directorio o por comando, y actualizarlas. Por eso el binario que ejecutas cuando escribes `cargo` es en realidad un *proxy* de `rustup` que redirige a la toolchain activa.

Esto conecta con el modelo de releases de Rust, que el libro describe en el [Apéndice G](https://doc.rust-lang.org/book/appendix-07-nightly-rust.html) (literal):

> Rust releases every six weeks, like clockwork. If you know the date of one Rust release, you can know the date of the next one: it's six weeks later.

Y sobre los canales:

> There are three _release channels_ for Rust:
>
> - Nightly
> - Beta
> - Stable

Con una consecuencia que conviene tener presente desde ya (literal):

> The Rust project supports the most recent stable version. When a new stable version is released, the old version reaches its end of life (EOL). This means each version is supported for six weeks.

:::note[Instantánea de versiones, no verdad permanente]
A **7 de agosto de 2026**, lo que hay instalado y activo en esta máquina es **Rust 1.94.1** con **`rustup` 1.28.2** — `clippy 0.1.94`, `rustfmt 1.8.0-stable`. Eso no es lo mismo que "la última estable": es simplemente lo que hay, porque esta máquina lleva tiempo sin `rustup update`.

Cuál es la última estable hoy, y cuándo cae la siguiente, hay que mirarlo en las fuentes vivas — el [blog oficial](https://blog.rust-lang.org/) y [releases.rs](https://releases.rs/) —, no en esta página. Conviene saber además que el tren de seis semanas se rompe de vez en cuando con *point releases* fuera de ciclo (las del tipo `x.y.1`), así que ver dos versiones seguidas con menos de seis semanas de diferencia no significa que la cadencia haya cambiado.

Cualquier número de versión de esta página es una foto fechada **de esta máquina**. Todos ellos se obtuvieron ejecutando `rustc --version`, `cargo --version`, `rustup --version`, `cargo clippy --version` y `cargo fmt --version` aquí; ninguno se copió del blog.
:::

### El caso de Windows: el enlazador es el detalle que muerde

Aquí es donde Windows se diferencia de Linux y macOS. Esta es, entera, la sección que el libro dedica a instalar en Windows ([ch01-01](https://doc.rust-lang.org/book/ch01-01-installation.html), literal, sin cortar nada):

> On Windows, go to [https://www.rust-lang.org/tools/install] and follow the instructions for installing Rust. At some point in the installation, you'll be prompted to install Visual Studio. This provides a linker and the native libraries needed to compile programs. If you need more help with this step, see [https://rust-lang.github.io/rustup/installation/windows-msvc.html].
>
> The rest of this book uses commands that work in both _cmd.exe_ and PowerShell. If there are specific differences, we'll explain which to use.

Dos párrafos y **ni un solo comando**: el libro delega deliberadamente el detalle en la página de instalación y en el libro de `rustup`, que es exactamente adonde apunta esa cuarta frase. Merece la pena bajar ahí, porque es donde vive el error más común de quien empieza Rust en Windows.

Un compilador no termina su trabajo generando código máquina: hace falta un **enlazador** (*linker*) que junte ese código con las librerías del sistema y produzca un ejecutable. El libro lo explica dentro de la sección de Linux y macOS —no en la de Windows—, pero la idea vale igual en las tres plataformas (literal):

> You will also need a _linker_, which is a program that Rust uses to join its compiled outputs into one file. It is likely you already have one. If you get linker errors, you should install a C compiler, which will typically include a linker. A C compiler is also useful because some common Rust packages depend on C code and will need a C compiler.

Guarda esa última frase — que parte de los paquetes de Rust dependen de código C —, porque decide la elección que viene ahora.

El detalle lo da el [libro de `rustup`](https://rust-lang.github.io/rustup/installation/windows.html). Sus cuatro frases relevantes, citadas por separado y **en el orden en que aparecen en la página** (literal):

> When targeting the MSVC ABI, Rust additionally requires an installation of Visual Studio so `rustc` can use its linker and libraries.

> When targeting the GNU ABI, no additional software is strictly required for basic use. However, many library crates will not be able to compile until the full MSYS2 with MinGW has been installed.

> By default `rustup` on Windows configures Rust to target the MSVC ABI, that is a target tuple of either `i686-pc-windows-msvc`, `x86_64-pc-windows-msvc`, or `aarch64-pc-windows-msvc` depending on the CPU architecture of the host Windows OS. […]

> Since the MSVC ABI provides the best interoperation with other Windows software it is recommended for most purposes.

Es decir: **`rustc` no trae enlazador para el objetivo MSVC**. Invoca el `link.exe` de Visual Studio y usa sus librerías del sistema. Sin ellas, `rustc` se instala perfectamente y luego falla justo al final, al producir el ejecutable.

La alternativa `x86_64-pc-windows-gnu` sí trae el suyo — `rustup` instala con ella el componente `rust-mingw` — y por eso "no additional software is strictly required for basic use". Pero fíjate en la segunda mitad de esa misma cita: eso vale para enlazar programas de **Rust puro**, y deja de bastar en cuanto un *crate* traiga código C. Que es precisamente lo que anticipaba la última frase del párrafo del enlazador. Para este repositorio, que acabará usando *crates* del ecosistema, **MSVC es la elección recomendada** — es lo que dice el libro de `rustup` y lo que `rustup` configura por defecto en Windows. Ahora bien, una cosa es qué recomienda la documentación oficial y otra qué hay montado y activo en esta máquina, que no coinciden.

:::caution[El estado real de esta máquina: MSVC instalada, pero rota al enlazar]
`rustup show` (más abajo) lista **dos** toolchains: `stable-x86_64-pc-windows-gnu`, que es la **activa y por defecto**, y `stable-x86_64-pc-windows-msvc`. La segunda **no puede producir un ejecutable aquí**, por dos averías apiladas:

1. **El `link.exe` que gana en el `PATH` no es el de Visual Studio**, sino el de Git for Windows — `Get-Command link -All` devuelve `C:\Program Files\Git\usr\bin\link.exe`. Al enlazar, `rustc +stable-x86_64-pc-windows-msvc` muere con:

   ```text
   error: linking with `link.exe` failed: exit code: 1
     = note: link: extra operand '…rcgu.o'
             Try 'link --help' for more information.
   ```

   Pasa igual en Git Bash y en PowerShell.

2. **Falta el Windows SDK.** Forzando el `link.exe` correcto, el enlace sigue fallando con `LINK : fatal error LNK1181: cannot open input file 'kernel32.lib'`: el directorio `C:\Program Files (x86)\Windows Kits\10\Lib` no existe en esta máquina.

Consecuencia práctica: **hoy, aquí, solo compila la toolchain GNU.** Bajo MSVC, `cargo check` pasa (no llega a la fase de enlazado) pero `cargo build`, `cargo run` y `cargo build --release` fallan — que es, literalmente, el caso que advierte el recuadro «`cargo check` verde no garantiza que `cargo build` funcione» de la §4. Para arreglarlo: instalar el Windows SDK desde el Visual Studio Installer (workload «Desarrollo para el escritorio con C++») y poner el `link.exe` de MSVC por delante del de Git en el `PATH`. Mientras tanto, todo lo que esta página muestra como salida reproducida es de la toolchain GNU.
:::

### Lo que se instaló al principio en esta máquina

El instalador ofreció esta configuración, que se aceptó tal cual:

```text
Current installation options:

   default host triple: x86_64-pc-windows-msvc
     default toolchain: stable (default)
               profile: default
  modify PATH variable: yes
```

Eso explica el `Default host: x86_64-pc-windows-msvc` que `rustup show` sigue imprimiendo hoy. Lo que ese bloque **no** cuenta es lo que pasó después: se instaló además la toolchain `stable-x86_64-pc-windows-gnu` y quedó como la **activa y por defecto**. El estado de hoy, con las dos toolchains, está en «Comprobación», más abajo — y la de MSVC no enlaza (ver el aviso anterior).

El perfil `default` es relevante porque determina qué herramientas quedan disponibles sin hacer nada más. Según la [documentación de perfiles de rustup](https://rust-lang.github.io/rustup/concepts/profiles.html) (literal):

> The `default` profile includes all of components in the `minimal` profile, and adds `rust-docs`, `rustfmt`, and `clippy`.

Traducido: **`cargo fmt` y `cargo clippy` ya funcionan** sin instalar nada extra. Eso importa porque son dos de los comandos que exige la CI de este repositorio, así que se pueden reproducir en local antes de empujar nada.

Sobre el `PATH`, el propio instalador explica el mecanismo (literal — es lo que imprimió en esta instalación, y coincide con el mensaje `pre_install_msg_win!` del [código fuente de rustup 1.28.2](https://github.com/rust-lang/rustup/blob/1.28.2/src/cli/self_update.rs)):

> This path will then be added to your `PATH` environment variable by modifying the `PATH` registry key at `HKEY_CURRENT_USER\Environment`.

Solo toca el `PATH` **del usuario**, no el de la máquina: no hace falta ser administrador. Pero tiene una consecuencia práctica que causa un falso susto muy habitual, y que rust-lang.org señala explícitamente (literal):

> Because of differences between platforms, command shells, and bugs in rustup, the modifications to PATH may not take effect until the console is restarted […] If, after installation, running `rustc --version` in the console fails, this is the most likely reason.

**Si `rustc --version` no funciona justo después de instalar, cierra la terminal y abre una nueva** antes de pensar que algo se rompió.

### Comprobación

El libro pide verificar con `rustc --version` y dice que verás algo con el formato `rustc x.y.z (abcabcabc yyyy-mm-dd)`. En esta máquina, ejecutado de verdad:

```text
rustc 1.94.1 (e408947bf 2026-03-25)
cargo 1.94.1 (29ea6fb6a 2026-03-24)
```

Y una vista completa del estado de la instalación, útil cuando algo no cuadra:

```text
> rustup show
Default host: x86_64-pc-windows-msvc
rustup home:  C:\Users\vhurt\.rustup

installed toolchains
--------------------
stable-x86_64-pc-windows-gnu (active, default)
stable-x86_64-pc-windows-msvc

active toolchain
----------------
name: stable-x86_64-pc-windows-gnu
active because: it's the default toolchain
installed targets:
  x86_64-pc-windows-gnu
```

Léelo con cuidado, porque las dos primeras secciones dicen cosas distintas y es fácil confundirlas: `Default host` es el *target triple* que `rustup` eligió al instalar (MSVC, como recomienda su documentación), pero la **toolchain activa** es la GNU — la que responde cuando escribes `cargo` o `rustc` sin `+algo`. Y hay **dos** instaladas, no una.

### Tres comandos de `rustup` que vas a usar

| Comando | Para qué |
| --- | --- |
| `rustup update` | Actualiza las toolchains instaladas a la última versión de su canal. |
| `rustup doc` | Abre en el navegador la documentación **local** — la misma que hay online, pero sin conexión. |
| `rustup self uninstall` | Desinstala Rust y `rustup`, revirtiendo el cambio del `PATH`. |

Sobre `rustup doc`, el libro insiste en algo que merece la pena tomarse en serio (literal):

> Any time a type or function is provided by the standard library and you're not sure what it does or how to use it, use the application programming interface (API) documentation to find out!

---

## 2. La convención `$` frente a `>`

Un detalle de lectura que el libro define explícitamente y que conviene tener claro para no copiar de más ([ch01-01](https://doc.rust-lang.org/book/ch01-01-installation.html), literal):

> Lines that you should enter in a terminal all start with `$`. You don't need to type the `$` character; it's the command line prompt shown to indicate the start of each command. Lines that don't start with `$` typically show the output of the previous command. Additionally, PowerShell-specific examples will use `>` rather than `$`.

En esta nota se sigue el mismo criterio: los bloques con `>` son de PowerShell (que es lo que se usa en esta máquina), y el resto de líneas son salida.

---

## 3. "Hello, world!" a mano, con `rustc`

### El sitio donde vive el código

El libro sugiere un directorio `projects` en el home y, dentro, uno por proyecto. Lo dice sin dogmatismo (literal):

> It doesn't matter to Rust where your code lives, but for the exercises and projects in this book, we suggest making a _projects_ directory in your home directory and keeping all your projects there.

Esta primera parte se hace **fuera del repositorio**, en un directorio temporal cualquiera. Es deliberado: la versión compilada a mano con `rustc` es un ejercicio de una sola vez para ver el compilador desnudo; lo que se comitea es la versión con Cargo (§4). Ni el `main.exe` ni —si tu toolchain lo genera, que la activa aquí no— el `main.pdb` deben acabar en el repositorio.

### El nombre del archivo

Literal, y con una convención que aplica al resto del repositorio:

> Next, make a new source file and call it _main.rs_. Rust files always end with the _.rs_ extension. If you're using more than one word in your filename, the convention is to use an underscore to separate them. For example, use _hello_world.rs_ rather than _helloworld.rs_.

Guion bajo, no `camelCase` ni guion medio. Es la misma convención `snake_case` que Rust usa para funciones y variables.

### Anatomía del programa

Aquí está lo que hay que entender. El programa tiene tres líneas y cada una enseña algo.

**La función `main`.** El libro (literal):

> These lines define a function named `main`. The `main` function is special: It is always the first code that runs in every executable Rust program. Here, the first line declares a function named `main` that has no parameters and returns nothing. If there were parameters, they would go inside the parentheses (`()`).

Tres cosas que extraer:

- `fn` es la palabra clave para declarar una función.
- `main` no es un nombre cualquiera: es **el punto de entrada**. El sistema operativo arranca el proceso y la ejecución empieza ahí. Si tu programa es un ejecutable, tiene que existir.
- Los paréntesis vacíos `()` significan "sin parámetros". No hay tipo de retorno declarado, lo que en Rust significa que devuelve `()` — la *tupla vacía*, el tipo que representa "ningún valor útil". Lo veremos con nombre propio más adelante.

**Las llaves.** Literal:

> The function body is wrapped in `{}`. Rust requires curly brackets around all function bodies. It's good style to place the opening curly bracket on the same line as the function declaration, adding one space in between.

Las llaves son obligatorias, incluso para un cuerpo de una sola línea. La llave de apertura va en la misma línea que la declaración, separada por un espacio.

**La línea que hace el trabajo.** El libro señala tres detalles, y los tres son importantes (literal):

> First, `println!` calls a Rust macro. If it had called a function instead, it would be entered as `println` (without the `!`). Rust macros are a way to write code that generates code to extend Rust syntax […] For now, you just need to know that using a `!` means that you're calling a macro instead of a normal function and that macros don't always follow the same rules as functions.
>
> Second, you see the `"Hello, world!"` string. We pass this string as an argument to `println!`, and the string is printed to the screen.
>
> Third, we end the line with a semicolon (`;`), which indicates that this expression is over, and the next one is ready to begin. Most lines of Rust code end with a semicolon.

El `!` no es decorativo. Una macro se expande **en tiempo de compilación** a código Rust real. Eso le da dos capacidades que una función normal de Rust no tiene, y ambas se pueden comprobar:

Acepta un **número variable de argumentos** — `println!("{} {} {}", 1, 2, 3)` y `println!("sin argumentos")` compilan las dos, cosa imposible para una función Rust, que tiene una aridad fija.

Y **valida la cadena de formato al compilar**, no al ejecutar. Con un `{}` de más:

```text
error: 2 positional arguments in format string, but there is 1 argument
 --> fmt.rs:2:15
  |
2 |     println!("{} y {}", 1);
  |               ^^   ^^   -

error: aborting due to 1 previous error
```

Ese error es real, reproducido en esta máquina. Compáralo mentalmente con un `printf` de C o un `.format()` de Python, donde el mismo fallo revienta —o peor, no revienta— en tiempo de ejecución. Es el primer ejemplo concreto de la idea del Capítulo 0: en Rust, categorías enteras de bug no son improbables, es que **el programa no compila**.

Si escribes `println` sin `!`, el compilador también te lo dice sin ambigüedad — otro error real de esta máquina:

```text
error[E0423]: expected function, found macro `println`
 --> e1.rs:2:5
  |
2 |     println("Hello, world!");
  |     ^^^^^^^ not a function
  |
help: use `!` to invoke the macro
  |
2 |     println!("Hello, world!");
  |            +

error: aborting due to 1 previous error

For more information about this error, try `rustc --explain E0423`.
```

Y si te dejas el punto y coma, otro error real de esta máquina:

```text
error: expected `;`, found `println`
 --> e2.rs:2:30
  |
2 |     println!("Hello, world!")
  |                              ^ help: add `;` here
3 |     println!("segunda linea");
  |     ------- unexpected token

error: aborting due to 1 previous error
```

Fíjate en la forma de los tres mensajes: el compilador señala la posición exacta, explica qué esperaba y **propone el arreglo**. Esto es lo que el Capítulo 0 anticipaba sobre aprender a leer los errores de `rustc`. Merece la pena provocarlos a propósito una vez.

:::tip[Sobre la indentación]
Revisiones antiguas del libro decían explícitamente *"Rust style is to indent with four spaces, not a tab"* — todavía puede leerse en la [versión archivada de la 1.60.0](https://doc.rust-lang.org/1.60.0/book/ch01-02-hello-world.html). **Esa frase ya no está en la página actual**: se buscó y no aparece. Lo que sí dice hoy es que uses `rustfmt` (literal):

> If you want to stick to a standard style across Rust projects, you can use an automatic formatter tool called `rustfmt` […] The Rust team has included this tool with the standard Rust distribution, as `rustc` is, so it should already be installed on your computer!

Que es mejor consejo: no memorices el estilo, delégalo. En este repositorio la CI lo exige con `cargo fmt --all -- --check`.
:::

### Compilar y ejecutar

Rust es un lenguaje compilado por adelantado, y el libro explica bien por qué eso importa (literal):

> Rust is an _ahead-of-time compiled_ language, meaning you can compile a program and give the executable to someone else, and they can run it even without having Rust installed. If you give someone a _.rb_, _.py_, or _.js_ file, they need to have a Ruby, Python, or JavaScript implementation installed (respectively). But in those languages, you only need one command to compile and run your program. Everything is a trade-off in language design.

En PowerShell, tal y como lo muestra el libro:

```powershell
> rustc main.rs
> .\main
Hello, world!
```

`rustc` deja los artefactos en el directorio actual ([referencia de rustc](https://doc.rust-lang.org/rustc/command-line-arguments.html), literal: *"Output files are written to the current directory unless the `--out-dir` flag is used."*).

El libro dice que en Windows salen **tres** archivos, no dos (literal):

> This shows the source code file with the _.rs_ extension, the executable file (_main.exe_ on Windows, but _main_ on all other platforms), and, when using Windows, a file containing debugging information with the _.pdb_ extension.

Eso depende de la toolchain, y en esta máquina **no se cumple**. Con la toolchain activa aquí (`stable-x86_64-pc-windows-gnu`), el listado tras `rustc probe.rs` es de **dos** archivos:

```text
probe.exe
probe.rs
```

**No hay `.pdb`, y no lo va a haber.** Ese `.pdb` no es "cosa de Windows" en general, sino **de la toolchain MSVC**: lo emite el enlazador de Visual Studio. La [documentación de `-C split-debuginfo`](https://doc.rust-lang.org/rustc/codegen-options/index.html#split-debuginfo) da `packed` (archivo `*.pdb` aparte) como valor por defecto en Windows MSVC y macOS, y `off` como el de `windows-gnu`; con `off`, la información de depuración va **dentro del `.exe`**. Comprobado aquí en los cuatro sitios donde podría aparecer: `rustc probe.rs`, `rustc -C debuginfo=2 probe.rs`, `target/debug/` y `target/release/` tras `cargo build` — ningún `.pdb` en ninguno.

Si algún día compilas con MSVC sí verás los tres archivos. El `.gitignore` de este repositorio ignora `*.pdb` por eso: hoy no tiene nada que ignorar con la toolchain activa, pero lo tendrá el día que se cambie a MSVC o se compile en otra máquina.

:::note[Un matiz que es fácil contar mal, y que depende de la toolchain]
`rustc` sin flags compila con `-C debuginfo=0` — verificado aquí con `rustc -C help`:

```text
    -C                 debuginfo=val -- debug info emission level (0-2, none, line-directives-only, line-tables-only, limited, or full; default: 0)
```

Con la toolchain **GNU** (la activa aquí) eso se nota dentro del propio ejecutable, porque no hay `.pdb` que mirar: para un `main.rs` de 45 bytes, `rustc probe.rs` dio un `probe.exe` de 2.151.011 bytes y `rustc -C debuginfo=2 probe.rs` uno de 2.157.335 — unos 6 KB más, en el mismo archivo. Es exactamente el comportamiento de `split-debuginfo=off`. (Los tamaños exactos dependen del fuente; lo que importa es *dónde* crece.)

Con la toolchain **MSVC** la historia es distinta: el `.pdb` lo produce el enlazador de Visual Studio en cualquier caso, se genere información de depuración de Rust o no, y lo que decide `split-debuginfo` es **dónde va esa información cuando sí se genera**, no si el `.pdb` existe. Eso **no se ha podido medir en esta máquina** — la toolchain MSVC no enlaza aquí (ver el aviso de la §1) —, así que esta nota no da tamaños de `.pdb`: sería inventarlos.

Y cuidado con `-C split-debuginfo`, porque el resultado **se invierte** según la toolchain. Medido aquí:

| Comando | Toolchain | Resultado |
| --- | --- | --- |
| `rustc -C split-debuginfo=off probe.rs` | GNU (la activa) | compila, exit **0** |
| `rustc -C split-debuginfo=packed probe.rs` | GNU (la activa) | ``error: `-Csplit-debuginfo=packed` is unstable on this platform`` · exit 1 |
| `rustc +stable-x86_64-pc-windows-msvc -C split-debuginfo=off probe.rs` | MSVC | ``error: `-Csplit-debuginfo=off` is unstable on this platform`` · exit 1 |

Los acentos graves que rodean el flag salen en el mensaje real del compilador; no son formato de esta página.
:::

El libro cierra la sección apuntando al siguiente paso (literal):

> Just compiling with `rustc` is fine for simple programs, but as your project grows, you'll want to manage all the options and make it easy to share your code.

---

## 4. "Hello, Cargo!"

### Qué es Cargo

Literal ([ch01-03](https://doc.rust-lang.org/book/ch01-03-hello-cargo.html)):

> Cargo is Rust's build system and package manager. Most Rustaceans use this tool to manage their Rust projects because Cargo handles a lot of tasks for you, such as building your code, downloading the libraries your code depends on, and building those libraries. (We call the libraries that your code needs _dependencies_.)

A partir de aquí el libro asume Cargo siempre, y este repositorio también.

### `cargo new`

Salida real de esta máquina con `cargo 1.94.1`, toolchain `stable-x86_64-pc-windows-gnu` (los tiempos varían en cada ejecución; los de aquí son de una corrida concreta, no una constante):

```text
> cargo new hello_cargo
    Creating binary (application) `hello_cargo` package
note: see more `Cargo.toml` keys and their definitions at https://doc.rust-lang.org/cargo/reference/manifest.html
```

Crea un `Cargo.toml`, un directorio `src/` y un `src/main.rs` con el programa "Hello, world!" ya escrito.

:::caution[Cuidado con esto en este repositorio]
`cargo new` **genera por ti** el `src/main.rs` con el "Hello, world!" dentro. Si el ejercicio del capítulo es escribir ese programa, dejar que Cargo lo genere y no tocarlo se salta el ejercicio.

La forma honesta de hacerlo: usa `cargo new` para tener la estructura, y luego **borra el contenido de `src/main.rs` y escríbelo tú** — que es justo la parte que en §3 se explicó pieza por pieza. La spec en Gherkin del ejercicio (§6) pide además algo que la plantilla de Cargo *no* trae, así que en cualquier caso vas a tener que escribir código propio.
:::

Sobre Git, el libro dice (literal):

> It has also initialized a new Git repository along with a _.gitignore_ file. Git files won't be generated if you run `cargo new` within an existing Git repository; you can override this behavior by using `cargo new --vcs=git`.

Esto **se verificó en local** y es exactamente así: ejecutando `cargo new` dentro de un repositorio Git ya existente, no aparece ni `.git` ni `.gitignore` dentro del paquete nuevo. Tiene una consecuencia directa para este repositorio: como no se genera ese `.gitignore`, **`target/` hay que ignorarlo a mano en la raíz** — cosa que el [`.gitignore`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/.gitignore) de este repositorio ya hace.

### `Cargo.toml`

El archivo generado, real:

```toml
[package]
name = "hello_cargo"
version = "0.1.0"
edition = "2024"

[dependencies]
```

El libro lo desglosa (literal):

> This file is in the [_TOML_] (_Tom's Obvious, Minimal Language_) format, which is Cargo's configuration format.
>
> The first line, `[package]`, is a section heading that indicates that the following statements are configuring a package.
>
> The next three lines set the configuration information Cargo needs to compile your program: the name, the version, and the edition of Rust to use.
>
> The last line, `[dependencies]`, is the start of a section for you to list any of your project's dependencies. In Rust, packages of code are referred to as _crates_.

Sobre `edition = "2024"`: las **ediciones** son el mecanismo con el que Rust introduce cambios que romperían código antiguo sin romperlo de verdad — cada crate declara en qué edición está escrito y el compilador lo trata según esa edición, así que crates de ediciones distintas conviven en el mismo binario. La edición 2024 se estabilizó en Rust 1.85.0 y es la que `cargo new` elige hoy por defecto ([Cargo Book](https://doc.rust-lang.org/cargo/reference/manifest.html), literal: *"By default `cargo new` creates a manifest with the 2024 edition currently."*). El libro remite al [Apéndice E](https://doc.rust-lang.org/book/appendix-05-editions.html) para el detalle.

Y una convención de organización que conviene interiorizar (literal):

> Cargo expects your source files to live inside the _src_ directory. The top-level project directory is just for README files, license information, configuration files, and anything else not related to your code.

### Los cuatro comandos

Salida **real** de esta máquina (las rutas absolutas están abreviadas con `…` por legibilidad; el resto es literal):

```text
> cargo build
   Compiling hello_cargo v0.1.0 (…\hello_cargo)
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 1.63s

> cargo build
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.10s

> cargo run
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.14s
     Running `target\debug\hello_cargo.exe`
Hello, world!

> cargo check
    Checking hello_cargo v0.1.0 (…\hello_cargo)
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.34s

> cargo build --release
   Compiling hello_cargo v0.1.0 (…\hello_cargo)
    Finished `release` profile [optimized] target(s) in 0.81s
```

:::note[El libro muestra un formato ligeramente distinto]
Lo que muestra la página del libro:

```text
    Finished dev [unoptimized + debuginfo] target(s) in 2.85 secs
```

Lo que escribe el Cargo real de hoy:

```text
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 1.63s
```

Tres diferencias: el nombre del perfil va entre acentos graves, aparece la palabra `profile`, y la unidad es `s` en vez de `secs`.

No es un error del libro ni tuyo: el formato de las líneas de estado de Cargo ha cambiado y el texto del libro se quedó atrás.
:::

Qué hace cada uno:

- **`cargo build`** compila y deja el ejecutable en `target/debug/`, no en el directorio actual. La segunda invocación no recompiló nada: Cargo detectó que las fuentes no habían cambiado.
- **`cargo run`** compila si hace falta y ejecuta. El libro (literal): *"Using `cargo run` is more convenient than having to remember to run `cargo build` and then use the whole path to the binary, so most developers use `cargo run`."*
- **`cargo check`** verifica que compila **sin producir ejecutable**. Su [página oficial](https://doc.rust-lang.org/cargo/commands/cargo-check.html) es precisa sobre el porqué (literal): *"This will essentially compile the packages without performing the final step of code generation, which is faster than running `cargo build`."* Fíjate en que imprime `Checking`, no `Compiling`.
- **`cargo build --release`** compila con optimizaciones a `target/release/`.

:::caution[`cargo check` verde no garantiza que `cargo build` funcione]
La misma página oficial lo advierte (literal): *"Some diagnostics and errors are only emitted during code generation, so they inherently won't be reported with `cargo check`."*

Por eso la CI de este repositorio ejecuta `cargo build` **y** `cargo test`, y no podría sustituirlos por un `cargo check` más rápido.
:::

### `dev` frente a `release`

El libro explica el porqué de los dos perfiles (literal):

> The optimizations make your Rust code run faster, but turning them on lengthens the time it takes for your program to compile. This is why there are two different profiles: one for development, when you want to rebuild quickly and often, and another for building the final program you'll give to a user […] If you're benchmarking your code's running time, be sure to run `cargo build --release` and benchmark with the executable in _target/release_.

Los valores concretos, de la [documentación de perfiles de Cargo](https://doc.rust-lang.org/cargo/reference/profiles.html):

| Ajuste | `dev` | `release` |
| --- | --- | --- |
| `opt-level` | `0` | `3` |
| `debug` | `true` | `false` |
| `debug-assertions` | `true` | `false` |
| `overflow-checks` | `true` | `false` |
| `incremental` | `true` | `false` |
| `codegen-units` | `256` | `16` |
| `lto` | `false` | `false` |
| `panic` | `'unwind'` | `'unwind'` |

Dos cosas que suelen contarse mal y conviene no repetir: **`lto` y `panic` son idénticos en ambos perfiles** por defecto — `release` *no* activa LTO. Y `overflow-checks` sí cambia: en `dev` un desbordamiento de entero provoca *panic*, en `release` no. Es una diferencia de comportamiento observable, no solo de velocidad.

Un detalle de nomenclatura que despista: el perfil `test` (el que usa `cargo test`) hereda de `dev` y su salida va también a `target/debug/`, no a `target/test/`. La [documentación de la caché de compilación](https://doc.rust-lang.org/cargo/reference/build-cache.html) lo dice literalmente: *"For historical reasons, the `dev` and `test` profiles are stored in the `debug` directory, and the `release` and `bench` profiles are stored in the `release` directory."*

### `Cargo.lock`

Literal:

> Running `cargo build` for the first time also causes Cargo to create a new file at the top level: _Cargo.lock_. This file keeps track of the exact versions of dependencies in your project. This project doesn't have dependencies, so the file is a bit sparse. You won't ever need to change this file manually; Cargo manages its contents for you.

El libro no enseña su contenido. El real, para un proyecto sin dependencias:

```toml
# This file is automatically @generated by Cargo.
# It is not intended for manual editing.
version = 4

[[package]]
name = "hello_cargo"
version = "0.1.0"
```

**En este repositorio, `Cargo.lock` se comitea.** La [guía de Cargo](https://doc.rust-lang.org/cargo/guide/cargo-toml-vs-cargo-lock.html) es explícita (literal): *"When in doubt, check `Cargo.lock` into the version control system (e.g. Git)."* El motivo es reproducibilidad: que la CI falle por el commit y no por una dependencia que cambió sola. En un workspace hay exactamente **un** `Cargo.lock`, en la raíz.

### La recapitulación de Cargo

A mitad de sección, el libro recapitula lo aprendido sobre Cargo en cinco viñetas (literal):

> - We can create a project using `cargo new`.
> - We can build a project using `cargo build`.
> - We can build and run a project in one step using `cargo run`.
> - We can build a project without producing a binary to check for errors using `cargo check`.
> - Instead of saving the result of the build in the same directory as our code, Cargo stores it in the _target/debug_ directory.

Y una frase que marca un antes y un después en la lectura del libro (literal):

> An additional advantage of using Cargo is that the commands are the same no matter which operating system you're working on. So, at this point, we'll no longer provide specific instructions for Linux and macOS versus Windows.

A partir de aquí, el libro deja de desdoblar instrucciones por sistema operativo.

### El resumen del capítulo

No hay que confundir esa recapitulación con el **Summary** que cierra el capítulo, que es otra lista distinta (literal):

> You're already off to a great start on your Rust journey! In this chapter, you learned how to:
>
> - Install the latest stable version of Rust using `rustup`.
> - Update to a newer Rust version.
> - Open locally installed documentation.
> - Write and run a "Hello, world!" program using `rustc` directly.
> - Create and run a new project using the conventions of Cargo.

---

## 5. Lo que esto implica para este repositorio

Esta sección no sale del libro: es la traducción del capítulo al montaje concreto de `LibroRustAprender`. Las tablas y los mensajes de error que verás aquí **se obtuvieron ejecutando los comandos**, no deduciéndolos; lo demás son citas de la documentación de Cargo (enlazadas) y decisiones de diseño de este repositorio, señaladas como tales.

### El workspace de Cargo

A partir del Capítulo 1 los ejercicios viven en un [Cargo workspace](https://doc.rust-lang.org/cargo/reference/workspaces.html): un `Cargo.toml` en la raíz sin sección `[package]` —lo que Cargo llama **manifiesto virtual**— que lista como miembros los crates de cada capítulo. Ventajas concretas: un solo `target/`, un solo `Cargo.lock` y un `cargo test --workspace` que prueba todos los capítulos de golpe.

Un manifiesto virtual necesita declarar `resolver` explícitamente. La documentación de Cargo lo dice (literal):

> `resolver` must be set explicitly in virtual workspaces as they have no [`package.edition`] to infer it from [resolver version].

Si se omite con miembros en edición 2024, Cargo avisa. El aviso real de esta máquina:

```text
warning: virtual workspace defaulting to `resolver = "1"` despite one or more workspace members being on edition 2024 which implies `resolver = "3"`
  |
  = note: to keep the current resolver, specify `workspace.resolver = "1"` in the workspace root's manifest
  = note: to use the edition 2024 resolver, specify `workspace.resolver = "3"` in the workspace root's manifest
  = note: for more details see https://doc.rust-lang.org/cargo/reference/resolver.html#resolver-versions
```

Es un aviso, no un error — el build continúa (exit 0, verificado con la toolchain GNU; bajo MSVC el aviso sale exactamente igual, pero el build muere después, en el enlazador roto de esta máquina). Pero un repositorio que presume de cero warnings no debería convivir con él: la raíz llevará `resolver = "3"`.

### El orden importa: cómo NO romper la CI

Esto se comprobó a propósito, porque es el error fácil de cometer al crear el primer crate. **Un `Cargo.toml` raíz comiteado antes de que exista un miembro completo deja el repositorio sin compilar.** Los tres casos, con su salida real:

| Situación | Resultado |
| --- | --- |
| La raíz lo lista como miembro, pero el directorio no existe | `error: failed to load manifest for workspace member …` · **exit 101** |
| El miembro tiene `Cargo.toml` pero no `src/main.rs` | `error: no targets specified in the manifest / either src/lib.rs, src/main.rs, a [lib] section, or [[bin]] section must be present` · **exit 101** |
| Raíz con `members = []` | `error: manifest path … contains no package: The manifest is virtual, and the workspace has no members.` · **exit 101** |

Conclusión operativa: **la raíz `Cargo.toml` y el primer crate con su `src/main.rs` tienen que entrar en el mismo commit.** Por eso este repositorio todavía no tiene `Cargo.toml` — llegará cuando llegue el código del ejercicio.

### Un agujero real que este capítulo destapó en la CI

Al verificar los comandos de la CI apareció algo que no era obvio: **`cargo test --workspace --all-targets` no ejecuta los doc-tests.**

La [documentación de `cargo test`](https://doc.rust-lang.org/cargo/commands/cargo-test.html) dice que `--all-targets` equivale a `--lib --bins --tests --benches --examples` — y `--doc` no está en esa lista. Los doc-tests solo se ejecutan en el conjunto por defecto, que `--all-targets` sustituye.

En vez de fiarme de la lectura, rompí a propósito un target de cada tipo en un workspace de prueba y miré el código de salida. Esta es la matriz real:

| Target roto | `cargo test --workspace --all-targets` | `cargo test --workspace` (por defecto) |
| --- | --- | --- |
| doc-test | exit **0** — no lo ve | exit **101** — lo caza |
| example | exit **101** — lo caza | exit **101** — lo caza |
| bench | exit **101** — lo caza | exit **0** — no lo ve |

Léela con cuidado, porque el resultado no es el que sugiere la documentación a primera vista: **`--all-targets` hace falta solo por los *benches*, y el conjunto por defecto solo por los doc-tests.** Los *examples* los compilan los dos — la propia documentación lo dice, en una línea fácil de pasar por alto: cuando no se dan flags de selección, `cargo test` construye también los *examples* "to ensure they compile".

¿Y por qué no `cargo test --doc`, que parece el arreglo evidente? Porque **falla en un workspace que solo tiene binarios**:

```text
error: no library targets found in package `ch01-getting-started`
```

Exit 101. Y "solo binarios" es exactamente lo que este repositorio va a ser durante bastantes capítulos. Añadirlo sin más habría puesto la CI en rojo el mismo día que entrara el Capítulo 1.

Por eso la CI ejecuta **los dos**: `cargo test --workspace --all-targets` y `cargo test --workspace`. Ninguno falla con un workspace de binarios, y entre los dos no dejan hueco.

Hoy es un agujero teórico —sin crates de librería no hay doc-tests que perder—, pero deja de serlo en cuanto un capítulo añada un `src/lib.rs`, y el libro llega a eso alrededor del Capítulo 7.

### Y un segundo agujero, este ya en rojo

Al revisar la CI apareció algo más, y no era hipotético: **el workflow llevaba en rojo desde el primer commit del repositorio.**

El filtro de rutas de `ci.yml` dispara la CI, entre otras cosas, cuando cambia el propio `ci.yml`. Eso ocurrió en el commit inicial — cuando el archivo se creó — y en ese momento no existía ningún `Cargo.toml`. Los jobs arrancaron y fallaron sin llegar a compilar nada. El error real del runner, sacado del log de aquella ejecución:

```text
error: could not find `Cargo.toml` in `/home/runner/work/LibroRustAprender/LibroRustAprender` or any parent directory
##[error]Process completed with exit code 101.
```

Reproducido en local, en un directorio sin `Cargo.toml`, los tres comandos se comportan igual:

| Comando | Salida |
| --- | --- |
| `cargo fmt --all -- --check` | exit **1** |
| `cargo clippy --workspace --all-targets --all-features -- -D warnings` | exit **101** |
| `cargo build --workspace --all-targets` | exit **101** |

No es un fallo de código: es la CI pidiendo un manifiesto que todavía no existe. La solución aplicada es un job previo, `detect-workspace`, del que dependen los tres jobs de Rust con un `if:`. Distingue tres estados, y el tercero es el que de verdad importa:

| Estado del repositorio | Qué hace la CI |
| --- | --- |
| Ningún `Cargo.toml` (hoy) | Omite los tres jobs de Rust. Run en **verde**. |
| `Cargo.toml` en la raíz | Ejecuta `fmt`, `clippy`, `build` y los dos `test`. |
| Hay `Cargo.toml` de miembro pero **no** en la raíz | **Falla a propósito**, con un mensaje que explica por qué. |

El tercer caso es el sutil, y es la razón de que la guarda no sea un simple "si no hay manifiesto, salta". Una guarda ingenua convertiría precisamente el error que este capítulo advierte —un miembro comiteado sin la raíz— en un **verde silencioso que no ha verificado nada**, que es peor que el rojo original. Los tres estados se probaron ejecutando el script de la guarda contra cada uno.

Y la lección general, que no es sobre Rust: **una CI que falla por una razón que no es el código entrena a ignorarla**, y una CI que pasa sin haber comprobado nada entrena a confiar en ella sin motivo. Las dos averías son la misma avería.

---

## 6. El ejercicio de este capítulo

El contrato de aceptación vive, como manda la metodología, en un archivo Gherkin dentro del capítulo:

```text
chapters/ch01-getting-started/features/hello_world.feature
```

**Ya está aprobado**: Pablo dio luz verde a los cuatro escenarios tal y como están redactados arriba, el 5 de agosto de 2026 — checkpoint C2 de [`CHECKPOINTS.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/CHECKPOINTS.md) cerrado. La constancia de esa aprobación está en la cabecera del propio `.feature` (`Status: APPROVED by Pablo on 2026-08-05…`) y en [`progress/current.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/progress/current.md). Los cuatro escenarios `@s1`–`@s4` son ya un contrato vinculante. La implementación y sus cuatro tests existen; el estado vivo del review y del cierre se mantiene únicamente en `progress/current.md`.

Antes de que exista un solo test hacen falta dos archivos que esta sección, por sí sola, no vuelve a nombrar: el `Cargo.toml` raíz del workspace (el manifiesto virtual de la subsección «El workspace de Cargo», sección 5) y el `Cargo.toml` propio de este crate — con su propia sección `[package]`, a diferencia del de la raíz. Los dos, más el primer `chapters/ch01-getting-started/src/main.rs`, tienen que entrar en el mismo commit; el porqué, y los tres errores reales que provoca no hacerlo así, están en «El orden importa: cómo NO romper la CI» (sección 5).

Así está el directorio del capítulo **a 7 de agosto de 2026**, después de que Pablo implementara el ejercicio y sus tests:

```text
LibroRustAprender/                     (raíz del repositorio = raíz del workspace)
├── Cargo.toml                         ✓ manifiesto virtual del workspace
├── Cargo.lock                         ✓
└── chapters/
    └── ch01-getting-started/          (raíz del crate)
        ├── Cargo.toml                 ✓ manifiesto del crate, con su sección [package]
        ├── src/
        │   ├── lib.rs                 ✓ lógica del saludo
        │   └── main.rs                ✓ capa de salida estándar
        ├── tests/                     ✓ `s1_test.rs`–`s4_test.rs`
        └── features/
            └── hello_world.feature    ✓ aprobado el 2026-08-05
```

Los tests ya están presentes y la guarda C4 confirma que cubren los cuatro tags. Que C4 pase no sustituye el review: este debe comprobar también que cada aserción demuestra el comportamiento que declara el escenario. El seguimiento de esa revisión está en `progress/current.md`.

:::note[Cómo se creó el crate, por si repites el proceso en otro capítulo]
El `Cargo.toml` de la raíz —el manifiesto virtual— no lo genera ningún comando de Cargo: se escribe a mano (la sintaxis exacta está en «El workspace de Cargo», §5).

Para el `Cargo.toml` del *miembro* y su `src/`, el comando correcto es **`cargo init`**, no `cargo new`. La diferencia importa porque `chapters/chNN-<slug>/` ya existe cuando toca implementar —lo creó el `.feature` al aprobarse—, y `cargo new` falla contra un directorio existente:

```text
error: destination `...` already exists

Use `cargo init` to initialize the directory
```

La [página oficial de `cargo new`](https://doc.rust-lang.org/cargo/commands/cargo-new.html) ya remite a `cargo init` en su sección *See also*: *"See cargo-init(1) for a similar command which will create a new manifest in an existing directory."* Ejecutado dentro de un directorio ya anidado en un repositorio Git —que es siempre el caso aquí— no genera un `.git` ni un `.gitignore` propios.
:::

La spec pide deliberadamente algo más que el "Hello, world!" que genera `cargo new`: que el saludo salga de una **función propia y comprobable**, y que `main` se limite a imprimir lo que esa función devuelve. No es adorno académico — es la primera aparición de una idea que recorre todo el repositorio: **la lógica se separa de la entrada/salida para poder testearla**. Un `main` que solo hace `println!` no se puede probar con `cargo test`; una función que devuelve el saludo, sí. Y como el checkpoint C4 exige que cada escenario `@sN` tenga su test de Rust, la spec tiene que ser testeable por construcción.

### Dónde va cada test (esto no lo cuenta el Capítulo 1)

Aquí hay que ser honesto: la spec pide cuatro escenarios, y satisfacerlos requiere una pieza que el libro no introduce hasta el **Capítulo 11**. Dejarte descubrirlo a ciegas no sería enseñar, sería una novatada. Así que aquí va el mapa — **qué** herramienta usar y **dónde** ponerla; el código, como siempre, lo escribes tú.

Rust tiene dos sitios donde viven los tests. Para un *crate* que solo es binario, la primera opción es la única que puede ver su lógica interna; si la lógica vive en `src/lib.rs` como en la implementación actual de este capítulo, los tests de integración también pueden importar su API pública.

- **Tests unitarios**, en un módulo `#[cfg(test)]` junto al código bajo prueba. Ven las funciones privadas de ese módulo. En un binario sin `src/lib.rs`, es el único sitio desde el que se puede probar directamente su lógica.
- **Tests de integración**, en archivos dentro de un directorio `tests/` en la raíz del *crate* — `chapters/ch01-getting-started/tests/`, no la raíz del repositorio ni la del workspace (esa es la que lleva el `Cargo.toml` virtual). Se compilan como *crates* independientes: no ven privados, pero sí la API `pub` de `src/lib.rs` y pueden ejecutar el binario para observar su salida. El contrato del capítulo usa el segundo mecanismo para comprobar los observables de proceso `@s2`–`@s4`.

El orden que elijas depende de esa estructura. Si el helper vive dentro de un binario, empieza con un unitario; si vive en una librería, un test de integración puede ejercer su API pública. En ambos casos, los escenarios de salida, código de salida y `stderr` requieren ejecutar el binario real.

### Cómo se escribe un test, si nunca has escrito ninguno

El libro no llega a los tests hasta el Capítulo 11, así que esto es lo mínimo para no ir a ciegas. Todo lo de aquí son **características del lenguaje**, citadas de la documentación oficial — no es la solución del ejercicio, que sigue siendo tuya.

**Un test es una función normal con un atributo encima.** El libro ([ch11-01](https://doc.rust-lang.org/book/ch11-01-writing-tests.html), literal):

> At its simplest, a test in Rust is a function that's annotated with the `test` attribute. […] To change a function into a test function, add `#[test]` on the line before `fn`.

`cargo test` las encuentra solas. Si la función termina sin entrar en pánico, el test pasa; si algo dentro revienta, falla.

**Para comprobar cosas se usan macros de aserción.** Las dos que necesitas aquí, y por qué elegir una u otra (literal, misma página):

> These macros compare two arguments for equality or inequality, respectively. They'll also print the two values if the assertion fails, which makes it easier to see _why_ the test failed; conversely, the `assert!` macro only indicates that it got a `false` value for the `==` expression, without printing the values.

Es decir: `assert_eq!` te enseña qué salió y qué esperabas; `assert!` solo te dice que dio falso. Para un escenario que compara texto exacto, la primera te ahorra tiempo de depuración.

**Los dos sitios se escriben distinto**, y esta tabla es la parte que más confunde:

| | Test unitario (`@s1`) | Test de integración (`@s2`–`@s4`) |
| --- | --- | --- |
| Dónde vive | dentro de `src/main.rs` | un archivo nuevo dentro de `tests/` |
| ¿Lleva `#[cfg(test)]`? | **Sí**, obligatorio | **No**, no hace falta |
| ¿Va envuelto en `mod tests`? | Sí | No, las funciones van sueltas |
| ¿Ve lo que hay en `main.rs`? | Sí, con `use super::*;` | **No, nunca** |

El `#[cfg(test)]` va delante de `mod tests { … }` y significa "compila esto solo al ejecutar tests", para que no acabe en el binario. Dentro hace falta `use super::*;`, y el libro explica por qué (literal):

> Because the `tests` module is an inner module, we need to bring the code under test in the outer module into the scope of the inner module.

En `tests/` no hace falta nada de eso ([ch11-03](https://doc.rust-lang.org/book/ch11-03-test-organization.html), literal):

> We don't need to annotate any code in _tests/integration_test.rs_ with `#[cfg(test)]`. Cargo treats the _tests_ directory specially and compiles files in this directory only when we run `cargo test`.

:::tip[Y aquí está el porqué de todo el diseño de este ejercicio]
La última fila de la tabla no es un detalle: es lo que obliga a que `@s2`–`@s4` lancen el ejecutable en vez de llamar a tu función. El libro lo dice sin rodeos ([ch11-03](https://doc.rust-lang.org/book/ch11-03-test-organization.html), literal):

> If our project is a binary crate that only contains a _src/main.rs_ file and doesn't have a _src/lib.rs_ file, we can't create integration tests in the _tests_ directory and bring functions defined in the _src/main.rs_ file into scope with a `use` statement. Only library crates expose functions that other crates can use; binary crates are meant to be run on their own.

Por eso el mapa de más arriba manda `@s1` a un test unitario (el único sitio desde el que se ve tu función) y `@s2`–`@s4` a un test de integración que **ejecuta el binario como un proceso**. No es un capricho de la spec: es una limitación real de Rust, y el `std::process::Command` de la sección siguiente es la forma de rodearla.
:::

**Para ejecutarlos**: `cargo test` a secas los corre todos. `cargo test s1` corre solo los que lleven `s1` en el nombre — útil mientras trabajas en un escenario concreto.

Y un apunte que conviene tener presente desde el primer test: `cargo test` **sale en verde si no hay ningún test que ejecutar** (imprime `running 0 tests` y termina con éxito). Por eso la CI de este repositorio tiene una guarda aparte que exige que cada `@sN` tenga su test — el detalle está en [`CHECKPOINTS.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/CHECKPOINTS.md), checkpoint C4.

Para lo segundo hacen falta dos cosas de la librería estándar y de Cargo, que puedes buscar en la documentación oficial:

- [`std::process::Command`](https://doc.rust-lang.org/std/process/struct.Command.html) — lanza un proceso y te devuelve su salida estándar, su salida de error y su código de salida.
- La variable de entorno **`CARGO_BIN_EXE_<nombre-del-binario>`**, que Cargo define al compilar un test de integración y que contiene la ruta al ejecutable. Está documentada en el [Cargo Book](https://doc.rust-lang.org/cargo/reference/environment-variables.html#environment-variables-cargo-sets-for-crates). El `<nombre-del-binario>` va **tal cual**, con guiones incluidos si los tiene. No hay que inventarlo: es el valor del campo `name` del `Cargo.toml` del crate, que en este capítulo ya está puesto y es `ch01-getting-started`.

:::caution[Una pista del compilador que te va a mandar en la dirección equivocada]
Si intentas usar `env!("CARGO_BIN_EXE_…")` en un test unitario dentro de `src/main.rs`, el error es correcto pero su sugerencia **no**:

```text
error: environment variable `CARGO_BIN_EXE_ch01-getting-started` not defined at compile time
  = help: `CARGO_BIN_EXE_ch01-getting-started` may not be available for the current Cargo target
  = help: Cargo sets build script variables at run time. Use `std::env::var("CARGO_BIN_EXE_ch01-getting-started")` instead
```

La primera línea de `help` es la buena. Si sigues la segunda, compila — y luego devuelve `Err(NotPresent)` al ejecutar, porque esa variable **solo** existe al compilar tests de integración. El arreglo real no es cambiar `env!` por `std::env::var`: es mover el test a `tests/`.

Lo cuento porque el siguiente paso natural desde ahí sería tapar el `Err` con un `.expect(...)`, y eso choca de frente con el estándar de este repositorio: nada de `.unwrap()`/`.expect()` sin justificar. Un `Err` que aparece siempre no es un caso excepcional que valga la pena "esperar": es una señal de que el código está en el sitio equivocado. Aprender a distinguir esas dos cosas es, de hecho, buena parte de lo que viene en el Capítulo 9.
:::

Un apunte sobre `@s2` — esto ya forma parte del escenario tal y como está redactado y aprobado en el `.feature` citado al principio de esta sección, no es una exigencia nueva: la spec exige que la salida termine en **un solo LF (byte `0x0A`)**, no en CRLF. Esto sorprende desarrollando en Windows, pero Rust no traduce finales de línea: `println!` emite `\n` en todas las plataformas. Se comprobó en esta misma máquina Windows leyendo los bytes crudos que devuelve el proceso — para un programa que imprime `PROBE-OK`, la salida fue:

```text
stdout bytes: [80, 82, 79, 66, 69, 45, 79, 75, 10]
stderr bytes: []
exit code:    Some(0)
```

El último byte es `10`, es decir `0x0A`. Si fuera CRLF habría un `13` delante. Si asumes CRLF, el test falla **tanto en local como en la CI de Linux**.

---

## 6 bis. Fuente complementaria: qué añade Comprehensive Rust aquí

> Añadido el **9 de agosto de 2026**, cuando el repositorio incorporó una
> [segunda fuente](/LibroRustAprender/comprehensive-rust/), posterior al cierre
> de este capítulo. No cambia nada de lo de arriba: se añade porque el
> checkpoint C1 pasa a exigir que cada nota diga qué aporta el curso, o que no
> aporta nada. Aquí aporta, y bastante. El detalle está en el
> [Día 1 de la pista del curso](/LibroRustAprender/comprehensive-rust/dia-1/).

Tres huecos concretos de este capítulo, y los tres se notan:

**1. El mapa del herramental.** El capítulo del libro cubre `cargo new`, `build`,
`run`, `check` y `--release`, y **no menciona `rustup`, ni los canales, ni
Clippy** — cosas que esta nota ha tenido que explicar por su cuenta, en §1 y en
§5, precisamente porque el libro no lo hace. El curso las pone en su sitio en una
sola página, [Rust Ecosystem](https://google.github.io/comprehensive-rust/cargo/rust-ecosystem.html):
`rustc` compila, `cargo` resuelve dependencias y se las pasa a `rustc`, `rustup`
instala y alterna toolchains, y Clippy es un subcomando enchufado a Cargo. Con
los tres canales y su cadencia de seis semanas en la misma página, en vez de
relegados al Apéndice G.

**2. Las ediciones, explicadas donde se usan.** El libro escribe
`edition = "2024"` en el `Cargo.toml` y remite al Apéndice E. El curso te dice en
esa misma página que existen 2015, 2018, 2021 y 2024, que *«The editions are
allowed to make backwards incompatible changes to the language»*, y que se
adoptan opcionalmente desde `Cargo.toml`. Esa frase es la que hace entender **por
qué existen** las ediciones, en vez de aceptarlas como una línea más del
manifiesto.

**3. Por qué `println!` es macro y no función.** El libro dice que las macros son
código que genera código y difiere la explicación al Capítulo 20. El curso reparte
la razón operativa entre dos páginas seguidas, y hay que leerlas en ese orden
porque la segunda explica la primera. En
[Functions](https://google.github.io/comprehensive-rust/control-flow-basics/functions.html)
está la ausencia (literal): *"Overloading is not supported – each function has a
single implementation"*, y *"Always takes a fixed number of parameters. Default
arguments are not supported. Macros can be used to support variadic
functions."* — la propia página nombra ya la vía de escape. En
[Macros](https://google.github.io/comprehensive-rust/control-flow-basics/macros.html)
está la vía en sí (literal): *"Macros are expanded into Rust code during
compilation, and can take a variable number of arguments."* Esa misma página
añade, en sus notas para quien imparte el curso, que el propio curso no le da
demasiada importancia a este porqué (literal): *"Why they are defined as
macros, and what they expand to, is not especially critical."* — así que la
conexión entre las dos páginas que sigue no es del curso, es el hilo que esta
nota traza entre lo que sí dicen las dos: una función normal de Rust tiene
número de parámetros fijo, sin sobrecarga ni valores por defecto, así que no
puede aceptar un `{}` por cada argumento de una cadena de formato de longitud
variable — y esa es la puerta que abre `println!` al ser macro en vez de
función. El resto del repertorio con su semántica exacta, también del curso:
`format!` funciona "just like `println!` but returns the result as a
string", `dbg!` "logs the value of the expression and returns it", `todo!`
"marks a bit of code as not-yet-implemented [...] it will panic" si se ejecuta, y
`eprintln!` escribe a `stderr` en vez de a `stdout`.

Ese último detalle conecta directo con el ejercicio de este capítulo: `@s2` exige
que la salida termine en un solo LF y que vaya a la salida estándar. Saber que
existe `eprintln!` y que escribe a otro sitio es justo lo que evita confundir los
dos flujos al escribir el test.

**Una herramienta más, menor pero real:** el
[Playground](https://google.github.io/comprehensive-rust/hello-world/playground.html),
que el libro no menciona en su introducción. Es el sitio estándar donde se pegan
reproducciones mínimas al abrir un *issue* o discutir un PR.

## 7. Antes de dar el capítulo por cerrado

Además de los checkpoints formales de [`CHECKPOINTS.md`](https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/blob/main/CHECKPOINTS.md), estas preguntas son la comprobación real de que el capítulo caló:

- ¿Por qué se instala `rustup` y no `rustc` directamente?
- ¿Qué significa el `!` de `println!`, y en qué se diferencia de una función?
- ¿Por qué en Windows hace falta Visual Studio para compilar Rust, si Rust no es C++?
- ¿Qué hace `cargo check` que no hace `cargo build`, y por qué **no** puede sustituirlo en la CI?
- ¿Qué diferencia observable —más allá de la velocidad— hay entre un binario de `dev` y uno de `release`?
- ¿Por qué el `Cargo.toml` raíz de este repositorio no puede comitearse antes que el primer `src/main.rs`?

## Qué sigue

Capítulo 2 — *Programming a Guessing Game*: el primer capítulo de proyecto del libro. Se construye un juego de adivinar un número que ya toca entrada por teclado, una dependencia externa (`rand`), `match` y el manejo de errores con `Result`. Es el primer ejercicio donde el repositorio va a tener que aplicar de verdad su propio estándar de "nada de `.unwrap()` sin justificar".

El Capítulo 1 quedó cerrado el 7 de agosto de 2026: Pablo confirmó su implementación y ejercicios, la batería local pasó y la CI ejecutó en verde `rustfmt`, `clippy`, build, tests y la guarda C4. El siguiente paso es el Capítulo 2 — *Programming a Guessing Game*.
