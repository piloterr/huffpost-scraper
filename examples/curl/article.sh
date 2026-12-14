#!/usr/bin/env bash
# HuffPost Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/huffpost/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.huffpost.com/entry/2026-tv-shows-movies-trailers_l_695d5381e4b0b1914ed1ce5b/liveblog_6ace7c52e4b0649434791616
