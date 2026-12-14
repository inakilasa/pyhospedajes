# Accesos que necesita el proyecto (y cómo darlos)

Dentro de Claude Code, un comando de shell se ejecuta con el prefijo `!`
(p. ej. `! gh auth login`). Las credenciales nunca van al repo ni al chat.

| Cuándo | Qué | Cómo |
|---|---|---|
| Antes de T01 | GitHub CLI con sesión | `gh auth login` → GitHub.com → HTTPS → navegador. Copia el código de un solo uso y ábrelo en cualquier dispositivo. Comprueba con `gh auth status`. Activa 2FA en tu cuenta. |
| Antes de T01 | Plugins (una vez) | En Claude Code: `/plugin install pyright-lsp@claude-plugins-official`, `/plugin install context7@claude-plugins-official` (autentica si lo pide), `/plugin install security-guidance@claude-plugins-official`, `/plugin install code-review@claude-plugins-official`. Fuera: `uv tool install pyright`. |
| T01 | Crear el repo público | Claude propondrá `gh repo create … --public --push`; apruébalo cuando lo veas bien. |
| Fin de T01 (web, una vez) | Ajustes del repo | Settings → Code security: Dependabot alerts y updates, secret scanning + push protection, private vulnerability reporting, CodeQL (default setup). Protege `main` exigiendo CI en verde. |
| Hoy | Correo al Ministerio y búsqueda de probador | Usa los borradores de docs/OUTREACH.md. Confirma la dirección de soporte en la Sede. |
| Antes de T02 | PDF oficial v3.1.2 y plantillas | Sede Electrónica del Ministerio del Interior → Hospedajes y alquiler de vehículos. Guarda PDF, XSD y plantillas XML en `docs/_private/` (no se sube). |
| Antes de T12 (opcional) | Credenciales del servicio web | El titular o gestor se registra en la Sede (certificado, Cl@ve o Autofirma), marca "Envío de comunicaciones por servicio web", firma y recibe un correo de no-reply@hospedajes.mir.es con código de arrendador, código de establecimiento, usuario y contraseña. Pregunta al soporte del Ministerio si valen en el entorno de pruebas. Guárdalas solo en variables de entorno. |
| Antes de T13 | PyPI con publicación de confianza | Cuenta en PyPI y TestPyPI con 2FA. En PyPI: Publishing → "Add a pending publisher" con tu usuario/repositorio, workflow `release.yml` y environment `pypi`. Sin tokens. |
| T13 y R2 (web) | Insignia OpenSSF Best Practices | Formulario en bestpractices.dev con tu repo. Claude te dará las respuestas verificables. |
| T15 | Solicitud a Claude for Open Source | Solo tú, en claude.com/open-source-max, entrando con GitHub. Texto máx. 500 palabras, escrito y firmado por ti. |

Nota: el hotel está en construcción. Si el establecimiento aún no está dado de alta en
la Sede, T12 puede quedar bloqueada; no pasa nada, ver docs/ESTRATEGIA.md.
