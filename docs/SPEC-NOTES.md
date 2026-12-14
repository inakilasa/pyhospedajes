# Notas de la especificación SES.Hospedajes (servicio de comunicación v3.1.2)

Estado: PRE-RELLENO a partir de un resumen web. T02 debe verificarlo contra el PDF y
completar lo que falta. Marca con [ok] lo verificado.

## Hechos por verificar
- Pruebas:   https://hospedajes.pre-ses.mir.es/hospedajes-web/ws/v1/comunicacion
- Producción: https://hospedajes.ses.mir.es/hospedajes-web/ws/v1/comunicacion
- Autenticación: HTTP Basic (usuario:contraseña en Base64). Credenciales "WS" que
  llegan por correo al registrarse en la Sede Electrónica con "envío por servicio web".
- Transporte: TLS; el cliente debe confiar en el certificado que facilita el Ministerio.
- Operaciones: `comunicacion` (tipoOperacion A=alta, B=anulación, C=consulta de lotes),
  `consultaLote`, `consultaComunicacion`, `anulacionLote`, `catalogo`.
- Cabecera: `codigoArrendador` (máx. 10), `aplicacion` (máx. 50), `tipoOperacion`,
  `tipoComunicacion` (PV, RH, AV, RV; solo en alta).
- `solicitud`: XML validado contra su XSD, comprimido en ZIP y codificado en Base64.
- Límites: alta hasta 100 comunicaciones por petición (configurable); consultas hasta 10;
  anulacionLote un lote por petición.
- Alta y anulación son asíncronas: se devuelve `lote` y se procesa después; los errores
  de proceso llegan por correo. Respuesta: `codigo` (0 = correcto), `descripcion`, `lote`.
- Estado de lote `codigoEstado`: 1 = procesado sin errores … 6 = con errores en algunas
  comunicaciones; otros: error de cabecera/formato, inesperado, en curso, pendiente.
- Las comunicaciones que no validan no se guardan: hay que corregir y reenviar.

## Códigos de error vistos en un resumen (verificar en T02; la tabla está en la sección 5)
0 Ok · 10100 arrendador no indicado · 10103 arrendador no encontrado · 10107 usuario
incorrecto · 10111 formato de petición incorrecto (XML UTF-8, ZIP, Base64) · 10118 error de
formato del XML · 10120 arrendador no habilitado para servicio web · 10121 error de
validación · 10122 tipo de comunicación inválido (PV, RH, AV, RV) · 10130 valor inválido ·
10131 campo obligatorio ausente · 10136 demasiadas consultas · 10160 código de comunicación
no indicado · 10180 formato de código de comunicación inválido · 10999 error no controlado.
Ojo: el ejemplo de error del Anexo I devuelve el código 109, que no está en la tabla.
Los Anexos I–III traen ejemplos SOAP de alta, consulta y anulación: de ahí salen el sobre
y los espacios de nombres. Los esquemas del XML aparecen en figuras (imágenes): hacen
falta los XSD del portal.

## Pendiente de T02
- Estructura XML del parte de viajeros (PV) y de la reserva (RH): elementos, tipos,
  obligatoriedad, longitudes.
- Códigos de error (sección 5) y qué errores son reintentables.
- Catálogos disponibles vía `catalogo` y su formato.
- Si las credenciales de producción valen en el entorno de pruebas (la doc no lo dice).
- Preguntas abiertas para el humano.
