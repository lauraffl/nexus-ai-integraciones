# Henares Hogar (demo ficticia)

Cliente inventado para probar el montaje completo. Nada de esto es un cliente real.

- `ghl/`: variables `ai_*`, cartera de demo (`ai_listings.txt`, `cartera-demo.json`), FAQ, agente (`agente.json`), calendarios, IDs.
- `n8n/`: gestor documental. WF1 alta por formulario, WF2 recepción y clasificación, WF3 recordatorios, WF4 resumen semanal, WF5 alta desde un webhook de GHL (etapa "Documentación").

Todo está sin credenciales. Los workflows de n8n se importan inactivos; las credenciales se vuelven a elegir en n8n.
Agente en modo `suggestive` hasta que Laura apruebe activarlo.
