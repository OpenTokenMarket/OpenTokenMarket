# Examples / 示例

Short, working examples of calling models through OpenTokenMarket. On 2026-11-29 we ran each one end to end against an OpenTokenMarket server, with Python 3.13 (`openai` 3.60.0, `anthropic` 2.14.0) and Node.js 24 (`openai` 7.65.0, `@anthropic-ai/sdk` 1.14.0).

通过 OpenTokenMarket 调用模型的简短示例。2026-11-29，我们在 OpenTokenMarket 服务上逐一端到端运行过这些示例，环境为 Python 3.13（`openai` 3.60.0、`anthropic` 2.14.0）和 Node.js 24（`openai` 7.65.0、`@anthropic-ai/sdk` 1.14.0）。

```bash
export TOKENMARKET_KEY="tmk_..."     # API key from the console / 控制台中的 API Key
export TOKENMARKET_MODEL="MODEL_ID"  # a model ID from https://opentokenmarket.com/models / 模型列表中的 ID
```

| Folder / 目录 | What's inside / 内容 |
| --- | --- |
| [`curl/`](curl/) | Chat Completions, Anthropic Messages, Responses, and reading a call's receipt / 三种格式的调用，以及查看调用收据 |
| [`python/`](python/) | OpenAI SDK (regular and streaming) and Anthropic SDK / OpenAI SDK（普通与流式）和 Anthropic SDK |
| [`node/`](node/) | The same with the OpenAI and Anthropic SDKs for Node.js (20 or later) / 同上，使用 Node.js（20 及以上）版 SDK |
| [`tools/`](tools/) | [Claude Code](tools/claude-code.md), [Codex CLI](tools/codex-cli.md), [OpenCode](tools/opencode.md), [Cline and other OpenAI-compatible apps](tools/cline.md) / 编程工具和其他兼容 OpenAI 的应用 |

The curl, Python and Node.js examples read `TOKENMARKET_BASE_URL` if it is set (default `https://api.opentokenmarket.com/v1`).

curl、Python 和 Node.js 示例会读取 `TOKENMARKET_BASE_URL`（如已设置），默认值为 `https://api.opentokenmarket.com/v1`。

Never commit your key or paste it into an issue. / 请不要提交你的 Key，也不要把它粘贴到 Issue 里。
