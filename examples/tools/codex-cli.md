# Codex CLI

*[All examples / 全部示例](../README.md)*

## English

Codex CLI uses the OpenAI Responses format. Add OpenTokenMarket as a provider and choose a model that supports tool calling from the [market](https://opentokenmarket.com/market).

```toml
# ~/.codex/config.toml
model = "MODEL_ID"
model_provider = "tokenmarket"

[model_providers.tokenmarket]
name = "OpenTokenMarket"
base_url = "https://api.opentokenmarket.com/v1"
env_key = "TOKENMARKET_KEY"
wire_api = "responses"
requires_openai_auth = false
```

Then run `export TOKENMARKET_KEY="tmk_..."` and start `codex`. Offers in any format work, because the platform translates between API formats. Codex's built-in web search isn't available.

## 中文

Codex CLI 使用 OpenAI Responses 格式。把上面的配置写入 `~/.codex/config.toml`，并在[模型市场](https://opentokenmarket.com/market)选择支持工具调用的模型。

然后运行 `export TOKENMARKET_KEY="tmk_..."`，再启动 `codex`。任何格式的商品都可以使用，平台会自动转换 API 格式。Codex 内置的网页搜索不可用。
