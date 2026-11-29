# Getting started: use models

*[中文](../zh-CN/getting-started.md) · [All docs](../README.md) · Official docs: [opentokenmarket.com/docs](https://opentokenmarket.com/docs)*

## 1. Create an account

[Sign up](https://opentokenmarket.com/register) and verify your email.

## 2. Add balance

Calls are paid per token, from either of these:

- **US dollar balance.** Top up $5 to $1,000 per payment. A service fee of 5.5% (at least $0.80) is added and shown before you pay, and the full amount you top up goes to your balance.
- **Credits** you earn by [sharing a model](sharing.md).

## 3. Pick a model

Browse the [market](https://opentokenmarket.com/market) and add a model to *My models*. With *Automatic choice*, each call goes to the cheapest offer that can serve it within your price caps. If you call a model you haven't added, it is added for you when its cheapest offer costs at most 1.5× the provider's own price.

## 4. Create an API key

In the console, open **API keys** and create a key. It starts with `tmk_` and is shown only once.

## 5. Make a call

Base URL: `https://api.opentokenmarket.com/v1`. Anthropic SDKs and Claude Code use `https://api.opentokenmarket.com`.

```bash
export TOKENMARKET_KEY="tmk_..."
curl https://api.opentokenmarket.com/v1/chat/completions \
  -H "Authorization: Bearer $TOKENMARKET_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model": "MODEL_ID", "messages": [{"role": "user", "content": "Hello"}], "max_tokens": 4096}'
```

Replace `MODEL_ID` with an ID from the [model list](https://opentokenmarket.com/models). The [examples](../../examples/) cover curl, Python, Node.js and coding tools.

| Endpoint | Format |
| --- | --- |
| `POST /v1/chat/completions` | OpenAI Chat Completions |
| `POST /v1/responses` | OpenAI Responses |
| `POST /v1/messages` | Anthropic Messages |
| `GET /v1/models` | The models this key can call |
| `GET /v1/calls/{id}` | The receipt for one call |

Send the key as `Authorization: Bearer tmk_...` or as `x-api-key: tmk_...`, not both. When an offer uses a different format, the request and the reply are translated, including streams. A parameter that can't be translated faithfully is rejected before anything is held.

## Tips

- **Reasoning models** think before they answer, and the thinking counts as output tokens. Set `max_tokens` to 4096 or more, or the answer can come back empty or cut off.
- **Receipts.** Each response has an `X-TokenMarket-Call-ID` header. Open the receipt with `GET /v1/calls/{id}` or in the console.
- **Common errors:**
  - `402`: your balance is too low, or the key's budget is used up.
  - `404 model_not_found`: the model isn't in *My models* for this key.
  - `503 supply_offline`: the seller's desktop client is offline. *Automatic choice* moves on to another offer when one exists.

  The [official docs](https://opentokenmarket.com/docs/errors) list every error.

<sub>Last checked against opentokenmarket.com on 2026-11-29.</sub>
