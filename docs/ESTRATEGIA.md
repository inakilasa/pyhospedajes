# Estrategia: credibilidad, calendario y tokens

Este documento es para el humano. Las sesiones de Claude Code solo lo leen en T14 y T15.

## Qué evalúa el programa (según los términos publicados)
- Todos los solicitantes: cuenta de GitHub con 2+ años, actividad pública de OSS en los
  últimos 90 días y proyecto con licencia OSI. Cumplir umbrales no garantiza nada.
- Quien no llega a los umbrales de mantenedor puede pedir la vía discrecional de
  "impacto en el ecosistema".
- Revisan la sustancia de la actividad, descartan lo trivial, duplicado o automático,
  y consideran cómo se generó. Prohíben inflar métricas y rellenar contribuciones.
- Las decisiones son finales y no apelables; las solicitudes duplicadas no aceleran nada.
- Fuente: https://www.anthropic.com/claude-for-oss-terms

Consecuencias para el plan:
1. Se solicita UNA vez, cuando el expediente sea fuerte. Mejor tarde que débil.
2. El historial debe ser real: commits del tamaño de una tarea, decisiones escritas
   (ADR), issues reales. Nada de actividad artificial.
3. Se declara abiertamente el desarrollo asistido por IA y quién revisa y decide.
4. Solo se afirma lo verificable. El hotel está en construcción: no se declara uso en
   producción mientras no exista. Se dice "necesidad propia y piloto previsto".

## Calendario comprimido (orientativo; una tarea por día si `/usage` lo permite)
| Fecha | Hito | Señal de credibilidad |
|---|---|---|
| 14 dic | T01 repo público, CI y toolchain; correo al Ministerio; búsqueda de probador | Historial desde el día 1 |
| 15–19 dic | T02–T06: especificación, modelos, XML + validación XSD, empaquetado, cliente | Tests, ADR, commits pequeños |
| 20 dic | R1 revisión (Opus) | Revisión de seguridad documentada |
| 21–26 dic | T07–T11: simulador, validaciones, CLI, secretos, documentación | Demo sin credenciales; modelo de amenazas |
| 27 dic | T12 validación por un probador real | Evidencia contra el servicio real |
| 28–29 dic | R2 revisión previa y release 0.1.0 en PyPI | Publicación de confianza, Scorecard |
| 30 dic–7 ene | T14 comunidad y feedback; mantenimiento | Issues e interacciones externas reales |
| 8 ene | T15 puerta de solicitud | Solo si se cumple la lista de abajo |

Por qué no antes del 8 ene: la decisión es final y no apelable, y un repositorio de pocos
días, sin validación real ni interacción externa, es justo el perfil que descartan.
Las 3 semanas de historial son mi criterio, no un mínimo oficial.

Salida a Australia: entre 25 ene y 12 feb. Si la puerta no se cumple el 8 ene, hay
margen hasta el 22 ene; si tampoco, la solicitud se hace desde Australia cuando toque.
Tras la salida: mantenimiento ligero (1 tarea o issue por semana).

## Puerta de solicitud (T15): todo debe ser cierto
- [ ] Release 0.1.0 en PyPI y GitHub, con CHANGELOG.
- [ ] 3+ semanas de historial público, commits revisados por ti.
- [ ] CI en verde, Scorecard ejecutado, auditoría de dependencias limpia.
- [ ] README con "Estado y límites" honesto (qué está validado y contra qué).
- [ ] Al menos una interacción externa real (issue, PR, discusión, prueba de un tercero).
- [ ] Al menos un envío completo en el entorno de pruebas hecho por una persona real (T12). Obligatorio.
- [ ] Uso real o piloto concreto descrito sin exagerar.
- [ ] Plan de uso de Claude claro: mantenimiento, revisión de PRs, auditorías de
      seguridad, traducción de docs.
- [ ] Texto ≤ 500 palabras, escrito por ti, con la declaración de desarrollo asistido.

## Modelo y esfuerzo
- En Pro, el modelo por defecto de Claude Code es Opus 5.5, el más caro en uso. Este
  proyecto fuerza Sonnet 5.5 con esfuerzo medio en `.claude/settings.json`.
- Cada tarea declara su modelo/esfuerzo en `docs/ROADMAP.md`; `scripts/next.sh` los aplica.
- Opus solo en las dos revisiones (R1, R2). Fable no se usa (puede facturar a créditos).
- El pensamiento no se puede desactivar en los modelos 5.5: el esfuerzo es la palanca.

## Presupuesto de tokens
- Una tarea por sesión; salir y arrancar de nuevo (`/clear` cuesta cero).
- CLAUDE.md corto; instrucciones largas en archivos que solo se leen cuando toca.
- Resumen de la especificación pre-rellenado para no releer el PDF.
- Hook que recorta la salida de pytest a 100 líneas.
- Plugins mínimos: pyright-lsp (menos lecturas de archivos), context7 (docs al día),
  security-guidance (con revisión por modelo desactivada salvo en R1/R2), code-review
  (solo en R1/R2). No instalados a propósito: feature-dev, superpowers,
  pr-review-toolkit y ralph-loop, por consumo de contexto y de subagentes.
- Revisa `/usage` al acabar cada sesión; la tecla `f` aplica sus recomendaciones.
- Si llegas al límite de la ventana, Claude Code puede esperar al reinicio y continuar
  (`/rate-limit-options`).

## Referencias que sigue el proyecto
- Scientific Python Development Guide (estructura, CI, seguridad): learn.scientific-python.org
- SPEC 8, seguridad del proceso de release: scientific-python.org/specs/spec-0008
- PyPI Trusted Publishing y atestaciones; OpenSSF Scorecard y Best Practices
- zizmor para workflows de GitHub Actions; pip-audit para dependencias
- h11 como ejemplo de núcleo sans-IO
