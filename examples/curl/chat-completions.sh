#!/usr/bin/env bash
# OpenAI Chat Completions through OpenTokenMarket.
#   export TOKENMARKET_KEY="tmk_..."   # your API key
#   export TOKENMARKET_MODEL="MODEL_ID" # a model ID from https://opentokenmarket.com/models
set -euo pipefail
: "${TOKENMARKET_KEY:?Set TOKENMARKET_KEY to your tmk_ API key}"
: "${TOKENMARKET_MODEL:?Set TOKENMARKET_MODEL to a model ID from https://opentokenmarket.com/models}"
BASE_URL="${TOKENMARKET_BASE_URL:-https://api.opentokenmarket.com/v1}"

curl -sS "$BASE_URL/chat/completions" \
  -H "Authorization: Bearer $TOKENMARKET_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"model\": \"$TOKENMARKET_MODEL\", \"max_tokens\": 4096,
       \"messages\": [{\"role\": \"user\", \"content\": \"Say hello in one short sentence.\"}]}"
echo
