# hospedajes — cliente abierto para SES.Hospedajes (Python)

Librería + CLI para construir, validar y enviar comunicaciones (parte de viajeros)
al servicio web del Ministerio del Interior. Proyecto NO oficial, sin afiliación.

## Cada sesión (obligatorio)
1. Lee `docs/PROGRESS.md`. Después SOLO `docs/tasks/<ID>.md` de la tarea en "Siguiente".
2. Haz esa única tarea. No pases a la siguiente.
3. Si falta un acceso o una decisión del humano: PARA esa parte y pídela con el
   comando exacto (ver `docs/ACCESOS.md`). Nunca inventes credenciales ni saltes
   verificaciones. Haz antes todo lo que no dependa de eso.
4. Verifica: `uv run pytest -q`, `uv run ruff check --quiet .`, `uv run pyright`
   (cuando existan). Resume salidas; no las pegues.
5. Reescribe `docs/PROGRESS.md` (máx. 40 líneas) y marca la tarea en `docs/ROADMAP.md`.
6. Commit pequeño (Conventional Commits): `git add -A && git commit -m "..."`.
   `git push` y `gh ...` piden confirmación al humano: es intencionado.
7. Cierra con el BLOQUE DE CIERRE y PARA.

## Bloque de cierre (máx. 10 líneas)
✅ <ID> hecha: <1 línea>
Verificado: <comandos ejecutados y resultado, 1 línea>
⚠️ Humano pendiente: <solo si lo hay, con el comando exacto>
Siguiente: <ID> — <título> · <modelo>/<esfuerzo>
Sal con /exit y ejecuta `./scripts/next.sh` (arranca con el modelo y esfuerzo correctos).
(Alternativa sin salir: /clear, /model <m>, /effort <e>, y pega `/next`.)

## Ahorro de tokens
- Respuestas cortas, sin preámbulos ni recapitulaciones. Hazlo y resume al final.
- Nada de subagentes, búsquedas web ni plugins extra salvo que la tarea lo pida.
- No leas PDFs ni specs largas: usa `docs/SPEC-NOTES.md`. Para el PDF usa `pdftotext`
  y lee solo secciones con `rg`/`sed -n`.
- `rg` antes que leer archivos enteros. No releas lo que acabas de escribir.
- APIs de librerías (httpx, pydantic, typer): consulta context7, una pregunta
  concreta por duda. No adivines firmas.
- Si la tarea no cabe en una sesión, divídela en el ROADMAP y haz solo la primera parte.

## Arquitectura (ver `docs/adr/0001-sans-io.md`)
- Núcleo sans-IO: construir/validar/parsear son funciones puras sobre bytes y modelos.
  La red solo vive en `transport`/`client`. Nada de red en tests.
- Modelos Pydantic v2 inmutables, tipado estricto, `py.typed`, API pública mínima
  (`__all__`). Errores propios con jerarquía clara. Sin estado global.
- Identificadores en inglés; términos del Ministerio en `docs/GLOSARIO.md`.

## Seguridad (innegociable)
- XML recibido: solo `defusedxml`. Nunca `verify=False`; el certificado del Ministerio
  se pasa como ruta de CA configurable.
- Cero datos personales en logs ni mensajes de error. Secretos solo por variables de
  entorno. Tests solo con datos ficticios.
- Por defecto: entorno de pruebas y dry-run. Producción solo si se pide explícitamente.
- Dependencia nueva = pregunta al humano (1 línea: para qué, licencia, mantenimiento).
- No redistribuyas PDFs/XSD oficiales: viven en `docs/_private/` (ignorado por git).

## Estilo y honestidad
- Sobrio y concreto. Nada de emojis, "potente", "sin fricción" ni relleno en README,
  docs o commits. Detalle en `docs/STYLE.md` (léelo solo en tareas de documentación).
- No afirmes que algo funciona si no lo has ejecutado. No declares uso real que no exista.
- Deja constancia del desarrollo asistido por IA en CONTRIBUTING (T01).
