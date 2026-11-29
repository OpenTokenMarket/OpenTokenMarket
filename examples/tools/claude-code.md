# Claude Code

*[All examples / 全部示例](../README.md)*

## English

Claude Code uses the Anthropic Messages format. Point it at OpenTokenMarket and choose a model that supports tool calling from the [market](https://opentokenmarket.com/market). Set `TOKENMARKET_KEY` to your key first.

```bash
# A key left in ANTHROPIC_API_KEY would be sent too, so clear it first.
unset ANTHROPIC_API_KEY
export ANTHROPIC_BASE_URL="https://api.opentokenmarket.com"
export ANTHROPIC_AUTH_TOKEN="$TOKENMARKET_KEY"
export ANTHROPIC_MODEL="MODEL_ID"
# Claude Code also sends background tasks and subagents to other model slots.
# Point them at a model in your My models, or those requests fail with model_not_found.
export ANTHROPIC_SMALL_FAST_MODEL="MODEL_ID"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="MODEL_ID"
export ANTHROPIC_DEFAULT_SONNET_MODEL="MODEL_ID"
export ANTHROPIC_DEFAULT_OPUS_MODEL="MODEL_ID"
export CLAUDE_CODE_SUBAGENT_MODEL="MODEL_ID"
claude
```

In Windows PowerShell, set each variable with `$env:NAME = "value"` and clear the old key with `Remove-Item Env:ANTHROPIC_API_KEY -ErrorAction SilentlyContinue`. On the console's **API keys** page, **Set up** fills these in for your key and model, for macOS/Linux, PowerShell and CMD.

Offers in any format work, because the platform translates them to Anthropic Messages. A revoked or rotated key is refused at once, but Claude Code retries a `401` several times over a minute or two before it gives up.

## 中文

Claude Code 使用 Anthropic Messages 格式。把它指向 OpenTokenMarket，并在[模型市场](https://opentokenmarket.com/market)选择支持工具调用的模型。请先把 `TOKENMARKET_KEY` 设为你的 Key，然后运行上面的命令。

- Windows PowerShell 中，用 `$env:NAME = "value"` 设置每个变量，用 `Remove-Item Env:ANTHROPIC_API_KEY -ErrorAction SilentlyContinue` 清除旧的 Key。
- 在控制台“API 密钥”页面点“接入方法”，会按你的 Key 和模型生成 macOS/Linux、PowerShell 和 CMD 的命令。
- Claude Code 的后台任务和子代理会使用其他模型槽位。请把它们都设为“我的模型”中的模型，否则这些请求会返回 `model_not_found`。
- 任何格式的商品都可以使用，平台会自动转换为 Anthropic Messages。Key 被撤销或轮换后会立即失效，但 Claude Code 会在一两分钟内多次重试 `401`，然后才停止。
