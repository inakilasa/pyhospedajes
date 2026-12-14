# Contribuir

## Desarrollo asistido por IA

Este proyecto se desarrolla con ayuda de un asistente de IA (Claude Code). Cada
cambio lo revisa una persona antes de fusionarse y la CI debe pasar. Las
contribuciones externas pueden usar herramientas de IA con la misma condición:
quien envía el cambio lo ha leído, entendido y ejecutado.

## Entorno

```
uv sync
uvx pre-commit install
```

## Antes de enviar un cambio

```
uv run pytest -q
uv run ruff check .
uv run pyright
uvx pre-commit run -a
```

## Reglas

- Commits en inglés con Conventional Commits (`feat:`, `fix:`, `docs:`...).
- Tests solo con datos ficticios. Nunca datos personales ni credenciales reales.
- Una dependencia nueva se discute antes en un issue: para qué sirve, licencia y
  mantenimiento.
- No se suben PDFs ni XSD oficiales del Ministerio.
- Seguridad: ver SECURITY.md. Conducta: ver CODE_OF_CONDUCT.md.
