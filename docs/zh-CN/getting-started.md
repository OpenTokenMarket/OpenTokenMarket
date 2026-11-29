# 快速开始：使用模型

*[English](../en/getting-started.md) · [全部文档](../README.md) · 官方文档：[opentokenmarket.com/docs](https://opentokenmarket.com/docs)*

## 1. 注册账户

[注册](https://opentokenmarket.com/register)并验证邮箱。

## 2. 准备余额

调用按 Token 计费，可以用以下任意一种方式支付：

- **美元余额**：每笔可充值 $5 至 $1,000。另收 5.5% 的服务费（最低 $0.80），付款前会显示；充值金额全额计入余额。
- **额度**：通过[分享模型](sharing.md)获得。

## 3. 选择模型

在[模型市场](https://opentokenmarket.com/market)把模型加入“我的模型”。开启“自动选择”后，每次调用都会在你设定的价格上限内，交给能提供服务的最便宜的商品。如果你调用了还没加入的模型，而它最便宜的商品不超过服务商官方价的 1.5 倍，系统会自动把它加入。

## 4. 创建 API Key

在控制台打开“API 密钥”，创建一个 Key。Key 以 `tmk_` 开头，只显示一次。

## 5. 发起调用

Base URL：`https://api.opentokenmarket.com/v1`。Anthropic SDK 和 Claude Code 使用 `https://api.opentokenmarket.com`。

```bash
export TOKENMARKET_KEY="tmk_..."
curl https://api.opentokenmarket.com/v1/chat/completions \
  -H "Authorization: Bearer $TOKENMARKET_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model": "MODEL_ID", "messages": [{"role": "user", "content": "你好"}], "max_tokens": 4096}'
```

把 `MODEL_ID` 换成[模型列表](https://opentokenmarket.com/models)中的 ID。[examples](../../examples/) 里有 curl、Python、Node.js 和编程工具的示例。

| 接口 | 格式 |
| --- | --- |
| `POST /v1/chat/completions` | OpenAI Chat Completions |
| `POST /v1/responses` | OpenAI Responses |
| `POST /v1/messages` | Anthropic Messages |
| `GET /v1/models` | 这个 Key 可以调用的模型 |
| `GET /v1/calls/{id}` | 单次调用的收据 |

Key 可以放在 `Authorization: Bearer tmk_...` 或 `x-api-key: tmk_...` 中，二选一。商品使用其他格式时，请求和回复会自动转换，流式输出也一样。无法准确转换的参数，会在预扣费用之前直接被拒绝。

## 小贴士

- **推理模型**会先思考再回答，思考内容也计入输出 Token。请把 `max_tokens` 设为 4096 或更高，否则回答可能为空或被截断。
- **收据**：每个响应都带有 `X-TokenMarket-Call-ID` 响应头。可以用 `GET /v1/calls/{id}` 或在控制台查看收据。
- **常见错误**：
  - `402`：余额不足，或这个 Key 的预算已用完。
  - `404 model_not_found`：这个 Key 的“我的模型”里没有该模型。
  - `503 supply_offline`：卖家的桌面客户端离线。如果还有其他商品，“自动选择”会改用其他商品。

  完整的错误列表见[官方文档](https://opentokenmarket.com/docs/errors)。

<sub>内容于 2026-11-29 与官网核对。</sub>
