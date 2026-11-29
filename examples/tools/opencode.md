# OpenCode

*[All examples / 全部示例](../README.md)*

## English

OpenCode connects to OpenTokenMarket through its OpenAI-compatible provider. Add this to `~/.config/opencode/opencode.json`, or to `opencode.json` in your project:

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "model": "tokenmarket/MODEL_ID",
  "provider": {
    "tokenmarket": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "OpenTokenMarket",
      "options": {
        "baseURL": "https://api.opentokenmarket.com/v1",
        "apiKey": "{env:TOKENMARKET_KEY}"
      },
      "models": { "MODEL_ID": {} }
    }
  }
}
```

Then run `export TOKENMARKET_KEY="tmk_..."` and start `opencode`. For coding, choose a model that supports tool calling.

## 中文

OpenCode 通过兼容 OpenAI 的提供方接入 OpenTokenMarket。把上面的配置写入 `~/.config/opencode/opencode.json`，或项目中的 `opencode.json`。

然后运行 `export TOKENMARKET_KEY="tmk_..."`，再启动 `opencode`。用于编程时，请选择支持工具调用的模型。
