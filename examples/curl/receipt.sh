#!/usr/bin/env bash
# Make a call, then read its receipt: tokens, unit prices and the charge.
set -euo pipefail
: "${TOKENMARKET_KEY:?Set TOKENMARKET_KEY to your tmk_ API key}"
: "${TOKENMARKET_MODEL:?Set TOKENMARKET_MODEL to a model ID from https://opentokenmarket.com/models}"
BASE_URL="${TOKENMARKET_BASE_URL:-https://api.opentokenmarket.com/v1}"

CALL_ID=$(curl -sS -o /dev/null -D - "$BASE_URL/chat/completions" \
  -H "Authorization: Bearer $TOKENMARKET_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"model\": \"$TOKENMARKET_MODEL\", \"max_tokens\": 256, \"messages\": [{\"role\": \"user\", \"content\": \"Hi\"}]}" \
  | tr -d '\r' | awk -F': ' 'tolower($1) == "x-tokenmarket-call-id" {print $2}')
if [ -z "$CALL_ID" ]; then
  echo "No X-TokenMarket-Call-ID header in the response; the call did not go through." >&2
  exit 1
fi
echo "call: $CALL_ID"

# The receipt may need a moment while the call settles.
sleep 2
curl -sS "$BASE_URL/calls/$CALL_ID" -H "Authorization: Bearer $TOKENMARKET_KEY"
echo
