# Estado (reescribir al cerrar cada tarea; máx. 40 líneas)

Última tarea hecha: T01
Siguiente: T02

## Decisiones
- Alcance v0.1: parte de viajeros (PV), consulta de lote, anulación de lote, catálogos.
- Nombre del paquete: pyhospedajes (import `pyhospedajes`). Repo público: github.com/inakilasa/pyhospedajes.
- v0.1: el núcleo estable es el generador y validador de XML (con simulador). El cliente
  SOAP es experimental hasta que un probador real lo valide (T12).
- Dev deps en pyproject: hypothesis, pip-audit, pyright, pytest, pytest-cov, ruff.
  respx se añade cuando haya cliente httpx (T06). pre-commit se usa con `uvx`.

## Trampas / gotchas
- `uv init` copia el email del git config a `authors`: se ha quitado (solo nombre).
- pip-audit (esta versión) no lee pylock.toml: CI exporta requirements.txt con `uv export`.
  `uv audit` existe pero es experimental; no se usa en CI.
- zizmor --pedantic exige `concurrency`, nombre en cada job y `cooldown` en Dependabot.
- Cobertura mínima 90 % (`--cov-fail-under`) en pytest.
- `pre-commit run -a` solo ve archivos añadidos al índice (`git add` antes).

## Hitos públicos (para la solicitud final; solo hechos verificables)
- Repo público con CI en verde (3.12/3.13, audit, zizmor) desde 2026-12-14.

## Humano pendiente
- Ajustes web del repo (docs/ACCESOS.md, fila "Fin de T01").
- Enviar el correo al Ministerio y buscar probador (docs/OUTREACH.md).
