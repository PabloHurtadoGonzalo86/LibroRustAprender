# docs-site — LibroRustAprender

Sitio de documentación de este repositorio, hecho con [Astro](https://astro.build) + [Starlight](https://starlight.astro.build/es/). Sustituye a la antigua carpeta `notes/` como lugar canónico de la documentación.

Se publica en GitHub Pages: **https://pablohurtadogonzalo86.github.io/LibroRustAprender/**

## Desarrollo local

```bash
npm install
npm run dev       # http://localhost:4321/LibroRustAprender
npm run build     # build de producción
npm run preview   # sirve el build de producción
```

## Despliegue

El despliegue es automático: [`.github/workflows/docs-deploy.yml`](../.github/workflows/docs-deploy.yml) construye este sitio con la action oficial de Astro (`withastro/action`) y lo publica en GitHub Pages (`actions/deploy-pages`) en cada push a `main` que toque archivos de `docs-site/`.

**Paso manual único (una sola vez, en GitHub):** `Settings → Pages → Build and deployment → Source: GitHub Actions`. Sin este ajuste, el workflow puede correr en verde pero Pages no publicará el resultado.

## Licencias de las dependencias

Este proyecto (`"license": "MIT OR Apache-2.0"` en `package.json`, igual que el resto del repositorio) depende de paquetes de compilación con licencias permisivas estándar (MIT/Apache-2.0/ISC en su inmensa mayoría). Dos excepciones conocidas, ambas herramientas nativas de build nunca redistribuidas como código de este repo (`node_modules/` y `dist/` están en `.gitignore`): `lightningcss` (MPL-2.0) y los binarios nativos de libvips que usa `sharp` (paquetes `@img/sharp-libvips-*`, LGPL-3.0-or-later; el propio paquete `sharp` es Apache-2.0). Riesgo práctico nulo, documentado aquí por transparencia.
