# ADR 0001 — Núcleo sans-IO

Estado: aceptada

## Contexto
La librería construye XML, lo empaqueta (ZIP + Base64), lo envuelve en SOAP y procesa
respuestas. La parte de red es pequeña y es la única difícil de probar sin credenciales.

## Decisión
Separar el protocolo de la red. Construir, validar, empaquetar y parsear son funciones
puras que trabajan con bytes y modelos. El cliente HTTP (`httpx`) es una capa fina que
solo envía bytes y devuelve bytes. Es el mismo enfoque que sigue h11 para HTTP/1.1.

## Consecuencias
- Casi todo se prueba sin red ni credenciales.
- El simulador del servicio (T07) se conecta al cliente por transporte, sin tocar el núcleo.
- Se podrá ofrecer cliente asíncrono sin duplicar lógica.
- Coste: una capa más que mantener. Se acepta.
