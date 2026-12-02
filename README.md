# TEA PLAY

App web para niñas y niños de 4 a 16 años con TDAH: juegos para practicar atención, memoria, control de impulsos y planificación, y guías con fuentes para sus familias. Se juega sin cuenta y equivocarse no resta puntos.

Equipo Los Fresitos (Viviana Navarro Plascencia, Diego Muñoz Cisneros y Juan Carlos Gutiérrez Hernández) · Laboratorio abierto: Diseño, CUALTOS · DDS v1.0, 3 de diciembre de 2026.

**Cómo correr**
1. Base de datos: abre el SQL Editor de Supabase y corre `sql/schema_v1.0.sql`. En un PostgreSQL 13+ local, primero descomenta las 2 líneas de `auth.users` que trae el encabezado del script.
2. App: `npm ci` y luego `npm run dev`. Sin `.env` corre en modo local, sin nube. Para sincronizar, copia `.env.example` a `.env` y pon tus claves de Supabase.
3. Prototipo: abre el enlace de `figma-links/README.md`.

**Dónde está cada cosa**
- `docs/`: DDS (P08), ERS v1.1, Paquete arquitectónico, matriz de trazabilidad (P07) y video demo.
- `uml/`: diagramas de casos de uso, clases, componentes, despliegue y entidad-relación.
- `sql/`: `schema_v1.0.sql`, con las 8 tablas TB-01 a TB-08.
- `figma-links/`: prototipo navegable y guía de estilo.
