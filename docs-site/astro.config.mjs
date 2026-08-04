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
