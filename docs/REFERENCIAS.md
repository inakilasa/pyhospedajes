# Referencias externas (solo lectura)

Clonadas en `../referencias/` (fuera de este repo, `--depth 1`, no se ejecutan ni se
instalan). Todas MIT y no oficiales. Son contraste, no fuente de verdad: manda el PDF
v3.1.2. No se copia código; se implementa a partir de la especificación.
Actualizar: `git -C ../referencias/<dir> pull`.

| Repo | Para qué sirve aquí | Tarea |
|---|---|---|
| vicentalonso/ses-hospedajes-node | Cliente SOAP en TS: sobre, cabeceras y acciones (`altaParteHospedaje`, `consultarComunicacion`, `anularComunicacion`) | T04, T05, T06 |
| tmillan123/SES-hospedajes-assistant | Python: validación y XML del parte; `docs/domain-model.md` | T03, T04 |
| danielbuitragoh/validador-ses-hospedajes | Python: reglas de validación previas (alta masiva) | T08 |
| danielbuitragoh/registro-viajeros | TS: modelo de datos, UX y notas sobre el PDF de instrucciones | T03, T11 |
| flujoai-cloud/ses-hospedajes-adapter | Python: ejemplo mínimo de envío y TLS | T06, T10 |

Datos a contrastar con el PDF (vistos en las referencias, sin verificar):
- Producción: `https://hospedajes.ses.mir.es/hospedajes-web/ws/v1/...`
- Pruebas: `https://hospedajes.pre-ses.mir.es/hospedajes-web/ws/v1/...`
- Namespaces `http://www.neg.hospedajes.mir.es/...` y `http://www.soap.servicios.hospedajes.mir.es/comunicacion`

Los PDF en `docs/oficial/` de dos de ellas parecen las instrucciones de alta masiva,
no la v3.1.2. No se redistribuyen.

## Propuestas de dependencia (no añadidas; requieren tu OK, ver CLAUDE.md)
- `respx` (dev, BSD): simular httpx sin red (T06, T07).
- `hypothesis` (dev, MPL-2.0): pruebas de propiedades de validadores (T08).
- `lxml` o `xmlschema` (MIT): validar contra XSD (T04). Decidir en T04.
- `pip-audit` (dev, Apache-2.0): auditoría de dependencias en CI (T01).
- Acción OpenSSF Scorecard (Apache-2.0): para la insignia (T13).
