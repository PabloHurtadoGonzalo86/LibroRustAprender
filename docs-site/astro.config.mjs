// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

// Documentación del aprendizaje de Rust de Pablo Hurtado Gonzalo.
// Sustituye a notes/ como lugar canónico de la documentación del repositorio.
// Se despliega en GitHub Pages: https://pablohurtadogonzalo86.github.io/LibroRustAprender/
export default defineConfig({
  site: 'https://pablohurtadogonzalo86.github.io',
  base: '/LibroRustAprender',
  integrations: [
    starlight({
      title: 'LibroRustAprender',
      description:
        'Documentación del recorrido de Pablo Hurtado Gonzalo aprendiendo Rust con "The Rust Programming Language": teoría por capítulo, ejercicios revisados con estándar profesional y el método de trabajo seguido con Claude.',
      // No se declara `favicon` a propósito: el valor por defecto de
      // Starlight ya es '/favicon.svg' y es el correcto. Ese archivo vive en
      // docs-site/public/favicon.svg (Starlight define la ruta, pero no
      // incluye ningún icono; lo pone el proyecto). Astro le antepone el
      // `base` de arriba al construir, de ahí el /LibroRustAprender/ del
      // <link rel="shortcut icon"> de las páginas generadas. Si se borra
      // public/, el sitio vuelve a pedir un favicon que no existe.
      // Referencia oficial: https://starlight.astro.build/reference/configuration/#favicon
      defaultLocale: 'root',
      locales: {
        root: { label: 'Español', lang: 'es' },
      },
      social: [
        {
          icon: 'github',
          label: 'GitHub',
          href: 'https://github.com/PabloHurtadoGonzalo86/LibroRustAprender',
        },
      ],
      editLink: {
        // El proyecto Astro vive en docs-site/ dentro del repositorio, no en su raíz.
        baseUrl:
          'https://github.com/PabloHurtadoGonzalo86/LibroRustAprender/edit/main/docs-site/',
      },
      lastUpdated: true,
      tableOfContents: { minHeadingLevel: 2, maxHeadingLevel: 3 },
      // Starlight busca por defecto una página docs/404 y, si no la
      // encuentra (como aquí, donde ese contenido vive en
      // src/pages/404.astro en su lugar), emite un aviso real en cada
      // build. disable404Route desactiva esa búsqueda para usar en su
      // lugar la página 404 propia de Astro/Starlight en src/pages/404.astro.
      // Referencia oficial: https://starlight.astro.build/reference/configuration/#disable404route
      disable404Route: true,
      // Un grupo por sección, en el orden fijado para el sitio. Los items de
      // cada grupo se autogeneran a partir de los archivos de su carpeta para
      // no tener que tocar este archivo cada vez que se añade una página
      // (por ejemplo, un capítulo nuevo del libro). Desde Starlight v0.39,
      // `autogenerate` va dentro de `items`, no directo en el grupo.
      sidebar: [
        {
          label: 'Empezar',
          items: [{ autogenerate: { directory: 'empezar' } }],
        },
        {
          label: 'Capítulos del libro',
          items: [{ autogenerate: { directory: 'capitulos' } }],
        },
        // Segunda fuente del repositorio desde el 2026-08-09: el curso
        // Comprehensive Rust del equipo de Android de Google. No sustituye al
        // libro oficial —que sigue fijando el temario y la numeración— sino que
        // documenta qué explica el curso donde el libro se queda corto. El
        // orden de precedencia entre ambas fuentes está en CLAUDE.md y, para
        // quien lea el sitio, en la portada de esta misma sección.
        {
          label: 'Comprehensive Rust (Google)',
          items: [{ autogenerate: { directory: 'comprehensive-rust' } }],
        },
        {
          label: 'El método',
          items: [{ autogenerate: { directory: 'metodo' } }],
        },
        {
          label: 'Memoria de patrones',
          items: [{ autogenerate: { directory: 'memoria' } }],
        },
        {
          label: 'Referencia',
          items: [{ autogenerate: { directory: 'referencia' } }],
        },
      ],
    }),
  ],
});
