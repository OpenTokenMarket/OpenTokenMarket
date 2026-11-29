# 常见问题

*[English](../en/faq.md) · [全部文档](../README.md)*

## OpenTokenMarket 是什么？

一个 AI 模型市场，提供兼容 OpenAI 和 Anthropic 的统一 API。有人分享自己有权分享的 AI 接入，获得额度；需要更多的人用一个 Key 调用市场上的任何模型。市场上的模型由 OpenTokenMarket 和分享者共同提供。

## OpenTokenMarket 开源吗？

不开源。本仓库用于介绍 OpenTokenMarket、提供指南和示例、收集反馈，不包含产品源代码。

## 额度可以提现或换成钱吗？

不可以。额度是 OpenTokenMarket 的站内额度，只能用于调用模型，不能提现、转让或兑换。

## 可以分享我的 ChatGPT 或 Claude 订阅吗？

不可以。按现行条款，平台不接受 ChatGPT、Claude 等个人聊天订阅。在服务商条款允许的前提下，你可以分享 API 接入或自己运行的模型服务器。OpenTokenMarket 不授予转售任何服务的许可。

## 分享时电脑必须开着吗？

只有通过桌面客户端，分享运行在自己电脑或内网上的模型时才需要。服务商 API 和有公网 `https` 地址的服务器由平台直接调用，你的电脑可以关机。

## 卖家离线了会怎样？

使用“自动选择”时，如果同一模型还有其他商品，调用会转到其他商品。如果你指定了某个商品，可以稍后重试，或换一个商品。

## 支持哪些应用和工具？

大多数使用 OpenAI Chat Completions、OpenAI Responses 或 Anthropic Messages 的应用和工具都可以接入，例如 OpenAI 和 Anthropic SDK、Claude Code、Codex CLI、Cline、OpenCode。暂不支持 Gemini 原生的 `generateContent` 接口。示例见 [examples](../../examples/)。

## 谁能看到我的提示词？

请求会经过 OpenTokenMarket，发送到卖家的接口和上游服务商，因此卖家的服务能看到你的提示词和回复。请只发送你愿意分享的内容。每个商品都会展示卖家对提示词和回复的声明（零留存、不用于训练或不作承诺），你也可以要求某个模型只使用符合某项政策的商品。这些声明由卖家自行作出，平台无法核实。我们保存哪些数据，见[隐私政策](https://opentokenmarket.com/privacy)。

## 付款如何处理？

充值是通过 Creem 收银台完成的一次性美元付款。没有订阅，也不会自动扣费。

## 在哪里获得帮助？

见 [SUPPORT.md](../../SUPPORT.md)。

<sub>内容于 2026-11-29 与官网核对。</sub>
