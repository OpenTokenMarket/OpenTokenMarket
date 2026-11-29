#!/usr/bin/env bash
# Anthropic Messages through OpenTokenMarket (the same key works).
set -euo pipefail
: "${TOKENMARKET_KEY:?Set TOKENMARKET_KEY to your tmk_ API key}"
: "${TOKENMARKET_MODEL:?Set TOKENMARKET_MODEL to a model ID from https://opentokenmarket.com/models}"
BASE_URL="${TOKENMARKET_BASE_URL:-https://api.opentokenmarket.com/v1}"

curl -sS "$BASE_URL/messages" \
  -H "x-api-key: $TOKENMARKET_KEY" \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d "{\"model\": \"$TOKENMARKET_MODEL\", \"max_tokens\": 4096,
       \"messages\": [{\"role\": \"user\", \"content\": \"Say hello in one short sentence.\"}]}"
echo
