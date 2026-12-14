# pyhospedajes

Librería y CLI en Python para construir, validar y enviar comunicaciones de
viajeros (parte de viajeros) al servicio web SES.Hospedajes del Ministerio del
Interior.

Está pensada para quien desarrolla software de gestión de alojamientos o de
autocheckin y necesita generar el XML de la comunicación sin escribirlo a mano.

## Aviso

- Proyecto no oficial. No tiene relación con el Ministerio del Interior.
- Estado: pre-alfa. Todavía no hay código funcional; solo la base del repositorio.
- Desarrollo asistido por IA con revisión humana (ver CONTRIBUTING.md).

## Estado y límites

- Validado: solo el andamiaje (lint, tipos y tests de humo en CI).
- No validado: la generación de XML, el cliente SOAP y cualquier envío real.
  Ninguna parte se ha probado contra el servicio del Ministerio.
- Alcance previsto de v0.1: parte de viajeros, consulta y anulación de lote,
  catálogos. Ver `docs/ROADMAP.md`.

## Desarrollo

Requisitos: Python 3.12 o superior y [uv](https://docs.astral.sh/uv/).

```
uv sync
uv run pytest -q
uv run ruff check .
uv run pyright
```

## Licencia

MIT. Ver `LICENSE`.
