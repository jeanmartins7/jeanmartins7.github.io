#!/usr/bin/env bash
# Chama a API v4 do Cloudflare. Uso: scripts/cf.sh METHOD PATH [JSON]
# O token vem de CLOUD_FLARE em ~/.env e nunca é exibido.
set -euo pipefail
TOKEN=$(grep -E '^CLOUD_FLARE=' ~/.env | head -1 | cut -d= -f2- | tr -d "\"' ")
args=(-sS -X "$1" "https://api.cloudflare.com/client/v4$2"
  -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json")
[ $# -ge 3 ] && args+=(--data "$3")
command curl "${args[@]}"
