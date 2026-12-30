#!/usr/bin/env bash
# HuffPost Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/huffpost/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.huffpost.com/entry/bemotrizinol-sunscreens-fda-ud_l_6b2049f0e4b0a3b641e953fe
