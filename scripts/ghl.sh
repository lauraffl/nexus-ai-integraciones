#!/usr/bin/env bash
# Uso: scripts/ghl.sh METODO RUTA [archivo.json]
# Ej.: scripts/ghl.sh GET "/calendars/?locationId=$GHL_LOCATION_ID"
#      scripts/ghl.sh POST /contacts/search body.json
# Documentación oficial: https://marketplace.gohighlevel.com/docs/
set -euo pipefail
cd "$(dirname "$0")/.."; set -a; . ./.env; set +a
M=$1; P=$2; B=${3:-}
args=(-sS -X "$M" "$GHL_API_BASE$P" -H "Accept: application/json" -H "Version: ${GHL_VERSION:-v3}" -H "Authorization: Bearer $GHL_TOKEN")
[ -n "$B" ] && args+=(-H "Content-Type: application/json" --data-binary "@$B")
curl "${args[@]}"
