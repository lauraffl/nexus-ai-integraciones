#!/usr/bin/env bash
# Uso: scripts/n8n.sh METODO RUTA [archivo.json]
# Ej.: scripts/n8n.sh GET "/workflows?limit=100&excludePinnedData=true"
set -euo pipefail
cd "$(dirname "$0")/.."; set -a; . ./.env; set +a
M=$1; P=$2; B=${3:-}
args=(-sS -X "$M" "$N8N_BASE_URL/api/v1$P" -H "Accept: application/json" -H "X-N8N-API-KEY: $N8N_API_KEY")
[ -n "$B" ] && args+=(-H "Content-Type: application/json" --data-binary "@$B")
curl "${args[@]}"
