# Portafolio de Adria Rocamora

Web personal bilingüe (EN/ES) publicada con GitHub Pages en https://adriarg.github.io/ desde la rama `main` (raíz).
Es un único `index.html` (Tailwind CDN, JS sin frameworks, diccionarios EN/ES) más `profile.png` y `og-image.png`.

## Reglas
- El usuario habla en español y suele trabajar desde el móvil.
- Trabaja y sube siempre a `main` (no a ramas temporales).
- Identidad de commits: `Adria Rocamora <72578594+adriarg@users.noreply.github.com>`. Nunca un correo real. Configúrala al empezar cada sesión, porque el contenedor es nuevo.
- El repositorio es público: no subas datos privados (correos personales, tokens, notas internas).
- Cambia lo mínimo y actualiza siempre EN y ES a la vez.
- Comprueba en móvil (390 px, sin scroll horizontal) y en escritorio antes de subir.
- No inventes proyectos, URLs, métricas ni disponibilidad ("Open to Work"): pregunta antes.
- Sin audio, vídeo ni frameworks; mantén el Tailwind CDN.

## Relevo de sesión
Al llegar a 3 autocompactaciones, un hook (`.claude/hooks/compaction-handoff.sh`) pide el relevo:
1. Escribir `docs/handoffs/AAAA-MM-DD-<tema>.md` con estado, decisiones y pendientes (sin datos privados).
2. Commit y push a `main`.
3. Crear una sesión nueva en el mismo environment (`create_session`) que lea ese fichero y continúe.
4. Archivar la sesión actual (`archive_session`).

**Nunca se eliminan sesiones: siempre se archivan.**
