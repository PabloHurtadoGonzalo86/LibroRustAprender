---
title: Caché, service workers y por qué no veías los cambios
description: "El incidente del 9 de agosto de 2026: un service worker huérfano de otro sitio del mismo dominio servía este sitio desde su caché. Cómo se diagnosticó, cómo se arregló y qué queda que no tiene arreglo."
sidebar:
  order: 4
---

Esta página existe porque el problema costó una tarde y la causa no era la que
parecía. Si algún día vuelve a pasar —aquí o en cualquier otro sitio estático—,
el diagnóstico está escrito y se resuelve en dos minutos.

## El síntoma

Los cambios publicados no se veían. Había que pulsar <kbd>Ctrl</kbd>+<kbd>F5</kbd>
**cada vez**, indefinidamente, para ver la versión nueva de una página. Una
recarga normal no bastaba.

## La causa que parecía, y que no era

La sospecha razonable es la caché HTTP. Y es verdad que existe: GitHub Pages
sirve **todo** —HTML y assets— con esta cabecera, medida el 9 de agosto de 2026:

```text
Cache-Control: max-age=600
```

Diez minutos durante los cuales el navegador puede servir de su propia caché sin
preguntar. Pero eso **no explicaba el síntoma**, por una razón concreta: Astro
pone un hash en el nombre de cada asset (`print.ehPL0gv-.css`). Una compilación
nueva produce nombres nuevos, y un HTML nuevo apunta a archivos que el navegador
no tiene, así que está obligado a pedirlos. La caché de assets no puede causar
contenido viejo cuando los nombres cambian.

Faltaba algo, y no se podía ver desde fuera.

## La causa real: un service worker huérfano

Ejecutando esto en la consola del navegador (<kbd>F12</kbd> → *Console*) sobre
una página de este sitio:

```js
await navigator.serviceWorker.getRegistrations();
await caches.keys();
```

apareció lo que no debía:

| Dato | Valor encontrado |
| --- | --- |
| Service workers registrados | **1** |
| Script | `https://pablohurtadogonzalo86.github.io/sw.min.js` |
| Ámbito (*scope*) | **`https://pablohurtadogonzalo86.github.io/`** — la raíz del dominio |
| Estado | `activated`, y **controlando** esta página |
| Caché | `chirpy-1762188518`, con **135 URLs**, 26 de ellas de `/LibroRustAprender/` |

Ese service worker **no es de este sitio**. Es del blog personal que vive en la
raíz del mismo dominio, hecho con el tema
[Chirpy de Jekyll](https://github.com/cotes2020/jekyll-theme-chirpy), que instala
un service worker con ámbito `/`.

Y ahí está todo el problema: **el ámbito de un service worker es un prefijo de
ruta, no un sitio.** Un service worker registrado en `/` intercepta *todo* lo
que cuelgue de ese dominio, incluidos los proyectos que vivan en subcarpetas y no
tengan nada que ver con él.

:::danger[Y lo que lo volvía eterno]
Cuando se encontró, `sw.min.js` ya devolvía **HTTP 404**: el archivo llevaba
meses borrado del servidor. Da igual. **Borrar el archivo no desinstala un
service worker ya registrado.** Chrome lo dice de forma explícita:

> browsers have strong safeguards against placing service workers in the HTTP cache

Seguía vivo, activo y sirviendo copias antiguas de un sitio con el que nunca tuvo
relación.
:::

## El arreglo

En la consola, sobre cualquier página del dominio:

```js
for (const r of await navigator.serviceWorker.getRegistrations()) await r.unregister();
for (const k of await caches.keys()) await caches.delete(k);
location.reload();
```

Por interfaz, sin escribir código: <kbd>F12</kbd> → pestaña **Application** →
**Storage** → **Clear site data**.

Medido antes y después, sobre el mismo sitio y con recarga **normal**:

| | Antes | Después |
| --- | --- | --- |
| Service workers | 1, activo y controlando | **0** |
| Cache Storage | `chirpy-…`, 135 URLs | **vacía** |
| Bytes del documento | **0** (todo de caché) | **25.357 desde la red** |
| Subrecursos de caché | 18 de 19 | **0 de 19** |

:::caution[Es por navegador y por perfil]
Un service worker vive en el perfil del navegador, no en el servidor. Haber
limpiado Chrome no limpia Edge, ni Firefox, ni otro perfil de Chrome, ni el
móvil. Hay que repetirlo en cada uno donde se haya abierto el sitio.
:::

## Lo que queda, y no tiene arreglo

El `max-age=600` sigue ahí y **no se puede cambiar**. GitHub Pages no permite
cabeceras personalizadas: la única forma soportada de configurarlas está
documentada solo para GitHub Enterprise Server, es decir, instalaciones propias.
Un ingeniero de GitHub lo confirmó en el foro oficial en 2023 y volvió a
confirmarlo en 2024 — *«We don't support this feature today»*, y sin fecha para
cambiarlo.

Con eso encima de la mesa, esto es lo que de verdad funciona:

- **Una recarga normal (<kbd>F5</kbd>) basta.** El origen responde `304` a una
  petición condicional, y una recarga normal revalida el recurso principal — que
  es el único que importa, porque los assets llevan hash.
- **<kbd>Ctrl</kbd>+<kbd>F5</kbd> ni siquiera vence al CDN.** Comprobado: en el
  mismo instante, una petición normal, una con `Cache-Control: no-cache` y una
  con `no-store` devolvieron las tres la misma copia cacheada de Fastly, con el
  mismo `Age` y `X-Cache: HIT`. El
  [RFC 9111](https://www.rfc-editor.org/rfc/rfc9111.html) lo explica: el
  `no-cache` de una petición es una *preferencia* del cliente, no una orden para
  las cachés intermedias.
- **El botón «Atrás» es otra cosa distinta.** Restaura un
  [*bfcache*](https://developer.mozilla.org/en-US/docs/Glossary/bfcache): una
  instantánea completa de la página en memoria, sin repetir ninguna petición de
  red. Ni <kbd>F5</kbd>, ni <kbd>Ctrl</kbd>+<kbd>F5</kbd>, ni desactivar la caché
  lo evitan, porque no hay petición que interceptar.

## La forma correcta de trabajar

No mires el sitio publicado para revisar un cambio tuyo. Ese es el hábito que
causa el problema, no la caché.

```bash
cd docs-site
npm run dev      # http://localhost:4321 — con recarga en caliente
```

Y para comprobar el resultado real de producción antes de publicar:

```bash
npm run build && npm run preview
```

Si aun así hace falta mirar el sitio publicado a menudo, la vía sostenible es
tener las DevTools abiertas con la caché desactivada. En Firefox esa opción
**persiste entre sesiones**; en Chrome y Edge solo actúa mientras las DevTools
estén abiertas. Ojo con un matiz que documenta la propia Mozilla y que es justo
el que se pagó aquí: *«service workers are not affected by this option»*.

## Lo que no hay que hacer

| Idea | Por qué no |
| --- | --- |
| `<meta http-equiv="Cache-Control" content="no-cache">` | No hace nada. La especificación HTML dice literal: *«Despite the name http-equiv, pragma directives are almost entirely unrelated to HTTP headers»*. |
| Tocar `browser.cache.*` en `about:config` | Global para todos los sitios, permanente, y Firefox obliga a aceptar un aviso de riesgo. Además no toca el CDN, que es la otra mitad. |
| Poner Cloudflare por delante | Exige un dominio propio (`github.io` no lo es), su *Browser Cache TTL* solo puede **alargar** la caché, nunca acortarla, y en modo *Flexible* choca con el «Enforce HTTPS» de Pages y produce un bucle de redirección. El propio Cloudflare admite que habría que purgar a mano en cada despliegue. |
| **Añadir un service worker** para controlar la caché | La peor. Es literalmente lo que causó este incidente. Además, una recarga nunca actualiza un service worker —*«the current service worker is always controlling a client during a refresh»*—, borrar el archivo no lo elimina, y se serviría con el mismo `max-age=600`. Convierte un problema de diez minutos en uno indefinido. |

## Cómo impedir que vuelva a pasar

Desregistrar el service worker arregla **este** navegador. No impide que se
reinstale el día que el blog vuelva a desplegarse bien. Esta sección es la
prevención, y está verificada leyendo el código de
[`jekyll-theme-chirpy` v7.4.1](https://github.com/cotes2020/jekyll-theme-chirpy/tree/v7.4.1),
que es la versión que usa el blog.

:::caution[Antes de nada: `deny_paths` no hace lo que su nombre sugiere]
La opción `pwa.cache.deny_paths` del `_config.yml` de Chirpy **no impide que el
service worker intercepte** las rutas listadas. Solo impide que las **guarde en
caché**.

En su [`sw.js`](https://raw.githubusercontent.com/cotes2020/jekyll-theme-chirpy/v7.4.1/_javascript/pwa/sw.js),
`event.respondWith()` se ejecuta para toda petición que no lleve cabecera
`range`, y `caches.match()` se consulta **antes** de que la lista se evalúe:
`verifyUrl()` solo se mira después, en la rama que decide si hacer `cache.put`.

Sigue siendo la opción correcta —evita que se acumule basura nueva— pero conviene
saber qué compra y qué no.
:::

### Por qué el blog está roto, que es la causa de fondo

El repositorio del blog tiene el workflow oficial de Chirpy y **se ejecuta con
éxito**. Pero GitHub Pages está configurado en `build_type: legacy` con
`source: main /`, es decir «Deploy from a branch». Con un `.nojekyll` presente,
GitHub sirve **la rama en crudo**: por eso la portada devuelve 34 bytes de
*front matter* sin renderizar, y por eso `/sw.min.js`, `/app.min.js` y
`/assets/js/data/swconf.js` devuelven **404**.

La propia guía de instalación de Chirpy manda hacer justo lo que falta:

> In the Source section (under Build and deployment), select **GitHub Actions**
> from the dropdown menu.

### Los cuatro pasos, en este orden

1. **En `_config.yml` del blog**, rellenar la lista que ya viene comentada:

   ```yaml
   pwa:
     cache:
       deny_paths:
         - "/LibroRustAprender"
   ```

   El valor exacto importa, y falla **en silencio** si se escribe mal:
   con barra inicial, **sin barra final** (`/LibroRustAprender` responde 301, y
   ese `pathname` no empieza por `/LibroRustAprender/`), y respetando las
   mayúsculas, porque la comparación es un `startsWith()` de JavaScript, que
   distingue mayúsculas.

2. **Cambiar la fuente de publicación** del blog a *GitHub Actions*
   (Settings → Pages → Build and deployment → Source).

   El orden importa: al revés, el blog se despliega bien y empieza a escribir
   páginas de este sitio en su caché nueva antes de que la exclusión exista.

3. **Comprobar que el arreglo llegó de verdad**, porque hasta que el blog no se
   construya, el paso 1 es literalmente inerte:

   ```bash
   curl -sI https://pablohurtadogonzalo86.github.io/sw.min.js | head -1
   curl -s  https://pablohurtadogonzalo86.github.io/assets/js/data/swconf.js | grep -o "paths:.*"
   ```

   Los dos deben responder, y el segundo debe contener `/LibroRustAprender`.

4. **Forzar el relevo del worker viejo.** La caché antigua solo la borra el
   manejador `activate` de un worker **nuevo**, y ese se queda en espera mientras
   quede alguna pestaña del dominio abierta. Cerrar todas, o
   *Application → Service Workers → Unregister* + *Clear storage*.

### Dos cosas que hay que asumir

- **El service worker volverá a controlar este sitio**, aunque ya no lo cachee.
  Su ámbito `/` es estructural: Chirpy lo registra en la raíz del dominio sin
  pasar la opción `scope`, y la especificación fija el ámbito en la ubicación del
  script. Con `deny_paths` deja de guardar, pero sigue en medio.
- **Si el worker no arranca, este sitio se cae para ese usuario**, aunque el
  servidor esté perfecto: la especificación devuelve `NetworkError`.

Existe una forma de aislamiento total —que este sitio registre su **propio**
service worker sin manejador `fetch`, que ganaría por prefijo más largo y que
por norma no intercepta nada—, pero **no se recomienda**: añadir un service
worker a un sitio de documentación reintroduce exactamente la clase de problema
que esta página documenta, a cambio de ahorrar unos milisegundos.

:::tip[Y no dejes el blog roto]
Es la peor opción de todas. Mientras `sw.min.js` devuelva 404, **ningún navegador
infectado puede curarse jamás**: la especificación solo borra el registro si no
había un worker previo, así que con uno activo la actualización simplemente
fracasa y el registro sobrevive intacto. Además, servir la rama en crudo publica
el `_config.yml` entero y todo el código fuente del blog.
:::

## Cómo saber si estás viendo una copia vieja

Cada página lleva al pie su fecha de **última actualización**, sacada del
historial de git del archivo. Si esa fecha no coincide con tu último cambio,
estás viendo una copia antigua.

Ese pie mintió hasta el 9 de agosto de 2026: mostraba la fecha del último
despliegue en todas las páginas por igual, porque el workflow clonaba el
repositorio con `fetch-depth: 1` y con un solo commit git no puede atribuir cada
archivo a su commit real. La documentación de Starlight avisa del choque —
*«this feature relies on your repository's Git history and may not be accurate on
some deployment platforms performing shallow clones»*—. Corregido con
`fetch-depth: 0`.
