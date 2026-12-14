# Guía de estilo (leer solo en tareas de documentación)

## README y documentación
- Primera pantalla: qué problema resuelve, para quién, y un ejemplo mínimo que funcione
  copiando y pegando (con el simulador, sin credenciales).
- Sección "Estado y límites" visible: qué está validado, qué no, y contra qué.
- Cero emojis, cero adjetivos de marketing, cero "supercharge/seamless/blazing/powerful".
- Frases cortas, voz activa, español natural; inglés técnico en el código.
- Cada afirmación debe poder comprobarse con un comando o un test.
- Declarar sin rodeos: proyecto no oficial; desarrollo asistido por IA con revisión humana.

## Código
- Módulos pequeños con una responsabilidad. Sin capas de abstracción especulativas.
- Comentarios solo para el porqué (decisiones, trampas del Ministerio). Sin docstrings
  que repitan el nombre de la función.
- Nombres de dominio fieles a la especificación; glosario ES↔EN en `docs/GLOSARIO.md`.
- Errores con mensaje útil en español y sin datos personales.
- Tests: datos ficticios obvios, golden files pequeños, Hypothesis para validadores.

## Commits y PRs
- Conventional Commits en inglés, imperativo, asunto ≤ 72 caracteres.
- El cuerpo explica el porqué cuando no es obvio. Sin listas de archivos tocados.
