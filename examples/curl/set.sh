#!/usr/bin/env bash
# Brickwatch Set API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./set.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/brickwatch/set" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.brickwatch.net/en-FR/set/75192/Millennium-Falcon.html
