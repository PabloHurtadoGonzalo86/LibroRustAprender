#!/usr/bin/env bash
# =============================================================================
# verificar-cobertura-c4.sh — guarda mecánica del checkpoint C4
#
# C4 (CHECKPOINTS.md) exige, literalmente:
#   "Cada escenario @sN del .feature tiene al menos un test de Rust que lo
#    cubre, con un nombre que deja claro qué escenario prueba".
#
# Hasta ahora eso era una casilla que marcaba una persona leyendo. Este script
# convierte esa mitad de C4 en algo que puede fallar solo. El motivo está en la
# nota del Capítulo 1 de este repositorio:
#
#   "una CI que falla por una razón que no es el código entrena a ignorarla, y
#    una CI que pasa sin haber comprobado nada entrena a confiar en ella sin
#    motivo. Las dos averías son la misma avería."
#
# `cargo test` sale con código 0 cuando no hay ningún test que ejecutar
# ("running 0 tests"). O sea: la CI puede estar verde sobre una spec aprobada
# de la que no se ha comprobado ni un solo escenario. Esta guarda existe para
# que eso no pueda pasar en silencio.
#
# QUÉ HACE, para cada chapters/*/features/*.feature:
#   1. Lee el estado de la spec de su cabecera de comentarios. Si está
#      aprobada, la comprueba; si es un borrador, la ignora; y si el estado no
#      se puede leer, FALLA en vez de callarse (ver "Los cuatro estados").
#   2. Extrae las etiquetas @sN de las líneas de etiqueta reales — nunca de los
#      comentarios, que en este repo mencionan "@s1", "@s2"... en prosa.
#   3. Enumera los tests de Rust del crate dueño de ese .feature.
#   4. Exige que cada @sN aparezca en el nombre de al menos un test que de
#      verdad se ejecute (los marcados #[ignore] no cuentan).
#
# QUÉ NO HACE: no comprueba que el test ASERTE lo que dice el escenario. Eso
# sigue siendo trabajo del code review. Esta guarda cierra el agujero de "no
# hay ningún test", no el de "el test es malo".
#
# CÓMO SE USA:
#   bash .github/scripts/verificar-cobertura-c4.sh [raiz-del-repo]
#   (sin argumento, usa el directorio actual)
#
# Salida: 0 si todo está cubierto (o si no hay nada aprobado que comprobar),
#         1 si falta cobertura o si algo impide comprobarla.
# =============================================================================

# Opciones de shell, y por qué esta combinación exacta:
#
#   -u / -o pipefail  ->  SÍ. GitHub Actions ya aplica `-e` siempre y, con
#      `shell: bash`, también `-o pipefail`; `-u` (nounset) no lo pone nunca.
#      Ponerlos aquí hace que el script se comporte igual dentro y fuera de CI.
#      (Doc: `shell: bash` ejecuta `bash --noprofile --norc -eo pipefail {0}`.)
#
#   +e  ->  EXPLÍCITO, no basta con "no escribir -e". Esta guarda necesita
#      ejecutar comandos que fallan y decidir ella cuáles son fallos de verdad:
#      un `grep` sin coincidencias sale 1, y `cargo test --doc` sale 101 en un
#      crate sin librería (lo normal en los primeros capítulos del libro). Si
#      alguien la invoca como `bash -e ruta/script.sh`, ese `-e` se hereda y un
#      `set -uo pipefail` posterior NO lo desactiva.
#      Comprobado contra el repo real: con `-e` heredado y un capítulo de cero
#      tests, el script moría en el `grep -c` sin imprimir una sola línea y
#      devolvía 1 — el veredicto correcto por accidente y sin explicar nada,
#      que es justo el tipo de CI que este repositorio no quiere.
#
# Referencia: "Exit codes and error action preference", en
# https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax
set -uo pipefail
set +e

# Determinismo entre la máquina de Pablo (es_ES.UTF-8) y el runner de CI
# (C.UTF-8): `sort`, `grep` y las clases [[:space:]]/[A-Za-z] dependen del
# locale. Fijarlo aquí evita que la guarda ordene o compare distinto según
# dónde se ejecute. Los mensajes en español se imprimen con printf, que pasa
# los bytes UTF-8 tal cual, así que no se ven afectados.
export LC_ALL=C

# Raíz del repo, sin barras finales (para que las rutas relativas salgan
# limpias en las anotaciones).
RAIZ="${1:-$PWD}"
while [ "${RAIZ}" != "/" ] && [ "${RAIZ%/}" != "${RAIZ}" ]; do RAIZ="${RAIZ%/}"; done

FALLOS=0        # nº de escenarios sin cubrir (u otros errores duros)
COMPROBADOS=0   # nº de .feature aprobados que sí se han podido comprobar

# Directorio de trabajo: el stderr de cargo y la caché de listados por paquete.
# Tiene que vivir FUERA de las funciones porque `listar()` se invoca dentro de
# `$( )`, que es un subshell: cualquier variable que asignara allí se perdería.
TRABAJO="$(mktemp -d)"
TMP_STDERR="$TRABAJO/cargo.stderr"
: >"$TMP_STDERR"
trap 'rm -rf "$TRABAJO"' EXIT

# --- helpers de anotación ----------------------------------------------------
# `::error::` SOLO pinta una anotación en el log y en la pestaña "Files
# changed"; NO hace fallar nada por sí misma. La propia doc de GitHub lo
# delata al describir core.setFailed como "a shortcut for ::error and exit 1".
# Por eso aquí se acumula en $FALLOS y el exit code se decide al final.
# Fuera de Actions estas líneas se leen como texto normal, que sirve igual.
#
# Ojo al límite (documentado en actions/toolkit, no en la doc principal):
# 10 anotaciones de error por STEP y 50 por job. Si un capítulo tuviera más de
# 10 escenarios sin cubrir, las anotaciones a partir de la décima no se pintan
# — pero las líneas "FALTA @sN" de stdout salen todas y el exit code sigue
# siendo 1, así que la guarda no pierde poder, solo señalización visual.
anotar_error() { # $1=fichero relativo  $2=línea  $3=mensaje
  printf '::error file=%s,line=%s,title=Cobertura C4::%s\n' "$1" "$2" "$3"
}
anotar_aviso() { # $1=mensaje
  printf '::notice title=Cobertura C4::%s\n' "$1"
}

# --- enumerar tests ----------------------------------------------------------
# listar <paquete> <selector> [--ignored]
#   selector: --all-targets  ó  --doc
#   stdout  : un nombre de test por línea (ya sin el sufijo ": test")
#   return  : 0 si cargo fue bien, 1 si no (su stderr queda en $TMP_STDERR)
#
# Notas de diseño, todas verificadas empíricamente:
#
#  * `-- --list` es de libtest: solo IMPRIME los nombres, no ejecuta nada.
#    Comprobado también con los EXAMPLES: `--all-targets` compila el example
#    con el arnés de libtest y lo invoca con `--list`, que lista cero tests sin
#    llegar a ejecutar su `main()` (probado con un example que imprimía y salía
#    con código 3: no imprimió nada y cargo salió 0).
#  * Se usa `-p <paquete>` y NO `--workspace`. Con --workspace los nombres de
#    todos los crates llegan en un único flujo plano, sin decir de qué target
#    vienen, así que un test s1_* de OTRO capítulo contaría como cobertura de
#    este. Además, un `-p` con nombre inexistente sale 101 en vez de pasar en
#    silencio, lo que protege a la guarda de quedarse huérfana si se renombra
#    un crate.
#  * Solo se captura stdout: los NOMBRES los imprime el binario de test
#    (stdout), mientras que las líneas "Running <target>" las imprime cargo
#    (stderr). Mezclarlos ensuciaría la lista.
#  * `--format terse` quita el pie "N tests, M benchmarks". Aunque no lo
#    quitara, ese pie no acaba en ": test" y el `sed` final lo descartaría (es
#    lo que pasa con el "all doctests ran in ..." de la pasada --doc).
#  * Se filtra por ": test": los benchmarks salen como ": benchmark" y un
#    bench no es cobertura de un escenario.
#  * `--format json` NO sirve: es nightly-only ("The \"json\" format is only
#    accepted on the nightly compiler with -Z unstable-options").
#
# Doc: https://doc.rust-lang.org/cargo/commands/cargo-test.html
#      https://doc.rust-lang.org/rustc/tests/index.html
listar() {
  local paquete="$1" selector="$2" solo_ignorados="${3:-}"
  local salida rc
  if [ -n "$solo_ignorados" ]; then
    salida="$(cd "$RAIZ" && cargo test -p "$paquete" "$selector" -- --list --ignored --format terse 2>"$TMP_STDERR")"
  else
    salida="$(cd "$RAIZ" && cargo test -p "$paquete" "$selector" -- --list --format terse 2>"$TMP_STDERR")"
  fi
  rc=$?
  [ "$rc" -eq 0 ] || return 1
  printf '%s\n' "$salida" | sed -n 's/: test$//p'
  return 0
}

# enumerar_paquete <paquete>
#   Deja en $TRABAJO/<paquete>.vivos los tests que SÍ se ejecutan y en
#   $TRABAJO/<paquete>.ign los marcados #[ignore]. Cachea por paquete: un
#   capítulo puede tener varios .feature (CLAUDE.md lo permite) y sin caché se
#   repetirían las cuatro invocaciones de cargo por cada uno de ellos.
#   return: 0 si se pudo enumerar, 1 si cargo falló de forma dura.
enumerar_paquete() {
  local paquete="$1"
  local base="$TRABAJO/$paquete"
  [ -f "$base.vivos" ] && return 0
  [ -f "$base.fallo" ] && return 1

  local nombres_at nombres_doc ignorados ignorados_doc

  # Pasada 1: lib + bins + tests + benches + examples.
  if ! nombres_at="$(listar "$paquete" --all-targets)"; then
    cp "$TMP_STDERR" "$base.stderr" 2>/dev/null
    : >"$base.fallo"
    return 1
  fi

  # Pasada 2: DOCTESTS. Hace falta una pasada aparte porque --all-targets NO
  # los incluye: la doc de cargo lo define como equivalente a
  # "--lib --bins --tests --benches --examples", y --doc no está en esa lista.
  # Es la misma razón por la que ci.yml corre dos comandos de test distintos.
  nombres_doc="$(listar "$paquete" --doc)"
  if [ $? -ne 0 ]; then
    nombres_doc=""
    # Un crate binario puro no tiene librería y cargo sale 101 con
    # "no library targets found in package `X`". Eso NO es un fallo: es lo
    # normal en los primeros capítulos. Cualquier otro error sí se avisa, pero
    # sin bloquear — quien caza un doctest roto es el job de tests, no esta
    # guarda. (Comprobado: `--doc -- --list` sale 0 aunque el doctest falle,
    # así que esta pasada no puede tumbar la guarda por un doctest en rojo.)
    if ! grep -q 'no library targets' "$TMP_STDERR"; then
      anotar_aviso "No se pudieron listar los doctests de '$paquete'; se continúa solo con --all-targets. Si algún @sN se cubriera con un doctest, esta guarda no lo vería."
      cat "$TMP_STDERR"
    fi
  fi

  # Pasada 3 y 4: los tests marcados #[ignore]. `--list` los lista igual que a
  # los demás, sin marca alguna, así que sin esto un `#[ignore] fn s1_...()`
  # daría cobertura por un test que NUNCA se ejecuta — un falso positivo justo
  # del tipo que esta guarda existe para impedir. `--list --ignored` devuelve
  # exactamente el subconjunto ignorado, y se resta.
  ignorados="$(listar "$paquete" --all-targets --ignored)"
  [ $? -eq 0 ] || ignorados=""
  ignorados_doc="$(listar "$paquete" --doc --ignored)"
  [ $? -eq 0 ] || ignorados_doc=""

  printf '%s\n%s\n' "$ignorados" "$ignorados_doc" | grep -v '^$' | sort -u >"$base.ign"
  # Resta por igualdad de línea completa (-x) y texto literal (-F). Se usa
  # `grep -vxF -f` y no `comm` a propósito: `comm` exige que las dos entradas
  # estén ordenadas con la MISMA collation con la que él compara, lo que ata la
  # guarda al locale; `grep -vxF` no depende del orden. El fichero de patrones
  # nunca lleva líneas vacías (las quita el `grep -v '^$'`), que es el único
  # caso en que `-f` se volvería contra nosotros (un patrón vacío casa con todo
  # y `-v` lo borraría todo).
  printf '%s\n%s\n' "$nombres_at" "$nombres_doc" \
    | grep -v '^$' \
    | sort -u \
    | grep -vxF -f "$base.ign" >"$base.vivos"
  return 0
}

# ¿El nombre de test $1 aparece como token en la lista que llega por stdin?
#   - por delante: principio de línea o carácter no alfanumérico
#     ("tests::s1_saludo" y "caso_s1" valen; "abs1_x" no).
#   - por detrás: fin de línea o carácter no alfanumérico
#     ("s1_saludo" y "s1" valen; "s12_x" NO cuenta como @s1, "s2x" tampoco).
menciona() { # $1=etiqueta (sN)  ; lee la lista de nombres por stdin
  grep -E "(^|[^0-9A-Za-z])$1([^0-9A-Za-z]|\$)"
}

# --- 1. localizar las specs --------------------------------------------------
if [ ! -d "$RAIZ/chapters" ]; then
  echo "C4: no existe '$RAIZ/chapters'; no hay specs que comprobar."
  exit 0
fi

# `find` sale 0 aunque no encuentre nada, así que no necesita `|| true`.
# Se ordena para que la salida sea determinista entre ejecuciones y runners.
FEATURES="$(find "$RAIZ/chapters" -type f -name '*.feature' -path '*/features/*' | sort)"

if [ -z "$FEATURES" ]; then
  # OJO: aquí NO se sale con `exit 0`, y es a propósito. Antes sí se hacía, y
  # era un agujero: "no hay ningún .feature" se trataba como "nada que
  # comprobar", de modo que borrar TODOS los contratos aprobados devolvía la
  # guarda a verde sobre un repositorio lleno de código sin verificar. El
  # bloque 2bis de abajo es justo el que caza ese caso (crate sin contrato), y
  # salir aquí lo dejaba inalcanzable.
  #
  # No hace falta proteger el bucle de abajo: con $FEATURES vacío, el
  # `while read` lee una única línea vacía y la descarta con su `continue`.
  echo "C4: no hay ningún archivo .feature bajo chapters/*/features/."
fi

# --- 2. recorrer cada spec ---------------------------------------------------
# `while read` y no `for $(...)`: un nombre de archivo con espacios se
# partiría. La redirección con here-string NO crea subshell, así que $FALLOS
# sobrevive al bucle (con una tubería `find | while` no sobreviviría).
while IFS= read -r FEATURE; do
  [ -n "$FEATURE" ] || continue
  REL="${FEATURE#"$RAIZ"/}"   # ruta relativa: es lo que entiende `file=` de ::error

  # chapters/chNN-slug/features/x.feature  ->  chapters/chNN-slug
  DIR_CRATE="$(dirname "$(dirname "$FEATURE")")"
  MANIFIESTO="$DIR_CRATE/Cargo.toml"
  REL_CRATE="${DIR_CRATE#"$RAIZ"/}"

  # --- 2a. leer el ESTADO de la spec ----------------------------------------
  # Los cuatro estados, y por qué el tercero y el cuarto fallan en vez de
  # callarse. El marcador de estado es el ÚNICO interruptor que apaga esta
  # guarda, así que un marcador ilegible es exactamente el agujero que la
  # guarda existe para tapar: un `Status: approved?` mal escrito haría que la
  # CI dejara de comprobar el capítulo entero y siguiera en verde. Es la misma
  # decisión que ya toma el job `detect-workspace` de ci.yml: ante el estado
  # ambiguo, fallar fuerte y explicarlo.
  #
  #   1. estado reconocido como aprobado      -> se comprueba
  #   2. estado reconocido como borrador      -> se ignora (aún no hay código)
  #   3. hay línea de estado pero no se
  #      reconoce el valor                    -> FALLA (ambiguo)
  #   4. no hay línea de estado:
  #        - y el capítulo no tiene crate     -> se ignora con aviso
  #        - y el capítulo SÍ tiene crate     -> FALLA (hay código sin
  #                                              contrato legible)
  #
  # Solo cuenta si el marcador va en una línea de comentario de Gherkin (primer
  # carácter no-blanco = '#'). Así una spec no puede darse por aprobada a sí
  # misma escribiéndolo en el cuerpo del Feature.
  #
  # El marcador va ANCLADO al principio del comentario ('#' + espacios +
  # "Status:"), no en cualquier posición de la línea. Sin ese ancla, una línea
  # de PROSA que mencione la palabra en mitad de una frase se confunde con el
  # marcador: probado con el comentario "# Nota: el status: de este ejercicio
  # no tiene rutas de error", que hacía fallar la guarda con un absurdo
  # "Estado 'DE' no reconocido". Es exactamente la avería que este repositorio
  # no quiere — una CI en rojo por algo que no es el código.
  LINEA_ESTADO="$(
    sed 's/\r$//' "$FEATURE" \
      | grep -iE '^[[:space:]]*#[[:space:]]*(status|estado)[[:space:]]*:' \
      | head -n 1
  )"

  # El valor es la primera palabra alfabética tras los dos puntos; la
  # puntuación final se ignora ("APPROVED," y "APPROVED-2026" cuentan como
  # APPROVED). Cuando la palabra no se reconoce, se falla (caso 3 de abajo).
  ESTADO=""
  if [ -n "$LINEA_ESTADO" ]; then
    ESTADO="$(
      printf '%s\n' "$LINEA_ESTADO" \
        | grep -oiE '^[[:space:]]*#[[:space:]]*(status|estado)[[:space:]]*:[[:space:]]*[A-Za-z]+' \
        | head -n 1 \
        | sed -E 's/.*:[[:space:]]*//' \
        | tr '[:lower:]' '[:upper:]'
    )"
  fi

  case "$ESTADO" in
    APPROVED | APROBADA | APROBADO)
      : # sigue: hay que comprobarla
      ;;
    DRAFT | PROPOSED | PROPUESTA | PROPUESTO | BORRADOR | WIP | PENDING | PENDIENTE)
      echo "C4: [borrador]  $REL — estado '$ESTADO'; se ignora (todavía no debe existir código)."
      continue
      ;;
    "")
      if [ ! -f "$MANIFIESTO" ]; then
        echo "C4: [sin estado] $REL — no declara estado y el capítulo aún no tiene crate; se trata como borrador."
        anotar_aviso "$REL no declara ningún estado en sus comentarios. Se trata como borrador porque el capítulo todavía no tiene Cargo.toml. Añade una línea '# Status: APPROVED ...' cuando Pablo la apruebe (checkpoint C2)."
        continue
      fi
      anotar_error "$REL" 1 "$REL no declara ningún estado ('# Status: ...') pero el capítulo YA tiene crate ($REL_CRATE/Cargo.toml). Estado ambiguo: hay código para una spec cuyo contrato no se puede leer. Declara el estado (APPROVED si Pablo la aprobó en C2, PROPOSED si sigue en borrador)."
      FALLOS=$((FALLOS + 1))
      continue
      ;;
    *)
      anotar_error "$REL" 1 "Estado '$ESTADO' no reconocido en $REL. La guarda no puede saber si la spec está aprobada, y callarse dejaría el capítulo sin comprobar con la CI en verde. Usa APPROVED (aprobada por Pablo, C2) o uno de DRAFT/PROPOSED/BORRADOR/WIP/PENDING."
      FALLOS=$((FALLOS + 1))
      continue
      ;;
  esac

  # --- 2b. extraer las etiquetas @sN ----------------------------------------
  # Orden de los filtros, y por qué cada uno:
  #   sed 's/\r$//'     defensivo, por si un .feature entra con CRLF (el
  #                     .gitattributes ya fuerza LF, pero probado igualmente).
  #   grep -v '^\s*#'   fuera los comentarios. CRÍTICO: la cabecera del
  #                     .feature real del Capítulo 1 dice, en prosa, "@s1 is
  #                     reachable only from a unit test... @s2, @s3 and @s4
  #                     only from an integration test". Sin este filtro, un
  #                     comentario podría exigir escenarios inexistentes.
  #                     (En Gherkin el comentario es siempre de línea completa;
  #                     no hay '#' a mitad de línea, así que basta con esto.)
  #   grep '^\s*@'      solo líneas de etiqueta de verdad.
  #   grep -oE '@s[0-9]+'  extrae cada etiqueta. [0-9]+ es voraz, así que @s12
  #                     sale entero y nunca se confunde con @s1.
  #   sed/sort -n/sed   ordena numéricamente (con sort alfabético s10 iría
  #                     antes que s2) y deduplica.
  ETIQUETAS="$(
    sed 's/\r$//' "$FEATURE" \
      | grep -vE '^[[:space:]]*#' \
      | grep -E '^[[:space:]]*@' \
      | grep -oE '@s[0-9]+' \
      | sed 's/^@s//' \
      | sort -n -u \
      | sed 's/^/s/'
  )"

  if [ -z "$ETIQUETAS" ]; then
    anotar_error "$REL" 1 "Spec APROBADA sin ninguna etiqueta @sN. C4 no se puede verificar sobre ella: etiqueta los escenarios (@s1, @s2, ...) como manda CLAUDE.md."
    FALLOS=$((FALLOS + 1))
    continue
  fi

  # --- 2c. localizar el crate dueño de la spec ------------------------------
  if [ ! -f "$MANIFIESTO" ]; then
    # Estado legítimo y transitorio de la metodología: C2 (spec aprobada) va
    # ANTES de C3 (implementación). Mientras no hay crate no hay nada que
    # medir, así que se avisa pero no se bloquea. En cuanto exista Cargo.toml
    # —es decir, en cuanto exista código— el contrato pasa a ser exigible.
    anotar_aviso "$REL está aprobada pero todavía no hay crate (falta $REL_CRATE/Cargo.toml). Pendiente de implementación (C3); no se comprueba, pero tampoco se bloquea."
    echo "C4: [sin crate] $REL — aprobada, pero aún no hay Cargo.toml en $REL_CRATE. Se avisa, no se bloquea."
    continue
  fi

  # `cargo -p` quiere el nombre del PAQUETE, que puede no coincidir con el del
  # directorio. Se lee solo del bloque [package], para no confundirlo con un
  # `name =` de otra sección del manifiesto.
  PAQUETE="$(
    awk '
      /^[[:space:]]*\[package\][[:space:]]*$/ { dentro = 1; next }
      /^[[:space:]]*\[/                       { dentro = 0 }
      dentro && /^[[:space:]]*name[[:space:]]*=/ {
        if (match($0, /"[^"]*"/)) { print substr($0, RSTART + 1, RLENGTH - 2); exit }
      }
    ' "$MANIFIESTO"
  )"

  if [ -z "$PAQUETE" ]; then
    anotar_error "${MANIFIESTO#"$RAIZ"/}" 1 "No se pudo leer 'name' del bloque [package]; sin nombre de paquete no se pueden enumerar los tests del capítulo."
    FALLOS=$((FALLOS + 1))
    continue
  fi

  # --- 2d. enumerar los tests de ese crate ----------------------------------
  if ! enumerar_paquete "$PAQUETE"; then
    # Distinguir "no compila" de "compila y no tiene tests" importa: son fallos
    # distintos y merecen mensajes distintos. Aquí estamos en el primero.
    anotar_error "$REL" 1 "No se pudieron enumerar los tests de '$PAQUETE': cargo salió con error (¿no compila, o el paquete no es miembro del workspace?)."
    echo "----- stderr de cargo -----"
    cat "$TRABAJO/$PAQUETE.stderr" 2>/dev/null
    echo "---------------------------"
    FALLOS=$((FALLOS + 1))
    continue
  fi

  VIVOS="$(cat "$TRABAJO/$PAQUETE.vivos")"
  IGN="$(cat "$TRABAJO/$PAQUETE.ign")"
  N_VIVOS="$(printf '%s' "$VIVOS" | grep -c . || true)"
  N_IGN="$(printf '%s' "$IGN" | grep -c . || true)"

  LISTA_TAGS="$(printf '%s\n' "$ETIQUETAS" | tr '\n' ' ')"
  echo "C4: [comprobando] $REL -> paquete '$PAQUETE' | escenarios: ${LISTA_TAGS}| tests ejecutables: $N_VIVOS (ignorados: $N_IGN)"
  COMPROBADOS=$((COMPROBADOS + 1))

  # --- 2e. cruzar etiquetas contra nombres de test --------------------------
  for TAG in $ETIQUETAS; do
    COINCIDEN="$(printf '%s\n' "$VIVOS" | menciona "$TAG" | tr '\n' ' ')"
    if [ -n "$COINCIDEN" ]; then
      echo "    OK    @${TAG}  <- ${COINCIDEN}"
      continue
    fi

    # Línea de la etiqueta dentro del .feature, para que la anotación caiga
    # exactamente encima del escenario huérfano en la pestaña "Files changed".
    # Se filtra en dos pasos (líneas de etiqueta primero, etiqueta después)
    # porque una misma línea puede llevar una etiqueta o varias. La frontera
    # por la derecha es la misma que usa `menciona`, para que la línea que se
    # señala sea siempre la del escenario que de verdad falta (sin esto, @s1
    # podría apuntar a la línea de @s10).
    LINEA="$(grep -nE '^[[:space:]]*@' "$FEATURE" | grep -E "@${TAG}([^0-9A-Za-z]|\$)" | head -n 1 | cut -d: -f1)"
    [ -n "${LINEA:-}" ] || LINEA=1

    # ¿Existe pero está ignorado? Merece un mensaje distinto: el problema no es
    # que falte el test, es que está desactivado.
    SOLO_IGNORADO="$(printf '%s\n' "$IGN" | menciona "$TAG" | tr '\n' ' ')"
    if [ -n "$SOLO_IGNORADO" ]; then
      echo "    FALTA @${TAG}  (solo lo cubre un test #[ignore]: ${SOLO_IGNORADO})"
      anotar_error "$REL" "$LINEA" "El escenario @${TAG} de $REL solo lo cubren tests marcados #[ignore] (${SOLO_IGNORADO}), que nunca se ejecutan. C4 exige un test que corra de verdad."
    else
      echo "    FALTA @${TAG}"
      anotar_error "$REL" "$LINEA" "El escenario @${TAG} de $REL no tiene ningún test de Rust en el paquete '$PAQUETE' cuyo nombre lo mencione. C4 exige al menos uno (p. ej. '${TAG}_descripcion_de_lo_que_prueba')."
    fi
    FALLOS=$((FALLOS + 1))
  done

done <<<"$FEATURES"

# --- 2bis. crates sin contrato -----------------------------------------------
# El bucle de arriba recorre los .feature que EXISTEN, así que mide la cobertura
# "de contrato hacia test". Le falta la dirección contraria, y ahí había un
# agujero real: un capítulo que tenga crate y NINGÚN .feature es completamente
# invisible para él. Consecuencia concreta —y es el escenario que importa, no
# uno rebuscado—: BORRAR un contrato ya aprobado devolvía la guarda a verde,
# porque sin `.feature` no hay escenarios que reclamar. El interruptor que
# apaga la comprobación dejaba de ser el marcador `Status:` (que sí falla
# cuando es ambiguo) y pasaba a ser `rm`, que no falla nunca.
#
# Es la misma avería que el resto del script persigue: la CI pasando sin haber
# comprobado nada. Por eso este bloque exige la invariante en el otro sentido:
# si un capítulo tiene `Cargo.toml`, tiene código, y todo código de ejercicio de
# este repositorio nace de un contrato Gherkin (CLAUDE.md, "Convención: specs
# Gherkin por ejercicio"). Un capítulo puramente conceptual no tiene crate —lo
# dice la nota de CHECKPOINTS.md sobre capítulos sin ejercicio—, así que no
# entra aquí y no puede provocar un falso positivo.
#
# `-mindepth 2 -maxdepth 2` acota a `chapters/<capitulo>/Cargo.toml` a
# propósito: ni el manifiesto raíz del workspace (que está fuera de chapters/),
# ni un Cargo.toml anidado más abajo, ni nada dentro de un `target/`.
CRATES="$(find "$RAIZ/chapters" -mindepth 2 -maxdepth 2 -type f -name 'Cargo.toml' | sort)"

while IFS= read -r MANIF_CRATE; do
  [ -n "$MANIF_CRATE" ] || continue
  DIR_CAP="$(dirname "$MANIF_CRATE")"
  REL_MANIF="${MANIF_CRATE#"$RAIZ"/}"
  REL_CAP="${DIR_CAP#"$RAIZ"/}"

  # `2>/dev/null` porque si `features/` no existe, find escribe a stderr y
  # ensuciaría el log con un error que este bloque ya está tratando.
  N_FEATURES="$(find "$DIR_CAP/features" -maxdepth 1 -type f -name '*.feature' 2>/dev/null | grep -c . )"

  if [ "${N_FEATURES:-0}" -eq 0 ]; then
    anotar_error "$REL_MANIF" 1 "El capítulo '$REL_CAP' tiene crate ($REL_MANIF) pero ningún archivo en $REL_CAP/features/*.feature. Todo código de ejercicio nace de un contrato Gherkin aprobado (C2 va antes que C3). Sin contrato, C4 no se puede verificar y esta guarda quedaría muda sobre un capítulo con código."
    echo "C4: [sin contrato] $REL_CAP — tiene Cargo.toml y ningún .feature."
    FALLOS=$((FALLOS + 1))
  fi
done <<<"$CRATES"

# --- 3. veredicto ------------------------------------------------------------
echo
if [ "$FALLOS" -gt 0 ]; then
  echo "C4: FALLO — $FALLOS escenario(s)/problema(s) sin resolver. Ver las anotaciones de arriba."
  exit 1
fi

if [ "$COMPROBADOS" -eq 0 ]; then
  echo "C4: OK — no hay ninguna spec aprobada con crate que comprobar todavía."
else
  echo "C4: OK — $COMPROBADOS spec(s) aprobada(s) con todos sus escenarios @sN cubiertos por tests que se ejecutan."
fi
exit 0
