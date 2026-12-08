# Nexus AI Studio · Integraciones GHL + n8n

Plantillas y scripts para montar agentes de IA para inmobiliarias con GoHighLevel y n8n.

## Puesta en marcha
1. `cp .env.example .env` y rellena las credenciales (el `.env` está en `.gitignore`).
2. Prueba: `scripts/ghl.sh GET /locations/$GHL_LOCATION_ID` y `scripts/n8n.sh GET /workflows`.

## GHL · Crear un agente de Conversation AI
Documentación oficial: https://marketplace.gohighlevel.com/docs/ghl/conversation-ai/create-agent
1. `scripts/ghl.sh POST /conversation-ai/agents ghl/agentes/ejemplo-claude.json` → devuelve el `id` del agente.
2. Pon el `calendarId` en `ghl/agentes/accion-reserva-citas.json` y:
   `scripts/ghl.sh POST /conversation-ai/agents/<agentId>/actions ghl/agentes/accion-reserva-citas.json`

Notas:
- Cabecera `Version: v3`. El token necesita los scopes `conversation-ai.write`, `contacts.readonly`, `calendars.readonly`…
- La acción `appointmentBooking` exige en `details` todos los booleanos de la plantilla; si `sleepAfterBooking` es `true`, también `sleepTime` y `sleepTimeUnit` (deducido de los errores de validación de la API).

## SOPs
- [`sops/agente-conversacional/SOP.md`](sops/agente-conversacional/SOP.md): cómo construimos los agentes conversacionales de texto (GHL o n8n). Es la fuente única de verdad: la skill `agente-conversacional-inmobiliaria` lo lee de la rama `main` en cada ejecución, así que cualquier cambio aquí se aplica en la siguiente construcción.
