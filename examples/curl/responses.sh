#!/usr/bin/env bash
# OpenAI Responses through OpenTokenMarket (the same key works).
set -euo pipefail
: "${TOKENMARKET_KEY:?Set TOKENMARKET_KEY to your tmk_ API key}"
: "${TOKENMARKET_MODEL:?Set TOKENMARKET_MODEL to a model ID from https://opentokenmarket.com/models}"
BASE_URL="${TOKENMARKET_BASE_URL:-https://api.opentokenmarket.com/v1}"

curl -sS "$BASE_URL/responses" \
  -H "Authorization: Bearer $TOKENMARKET_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"model\": \"$TOKENMARKET_MODEL\", \"max_output_tokens\": 4096,
       \"instructions\": \"Answer briefly.\", \"input\": \"Say hello in one short sentence.\"}"
echo
