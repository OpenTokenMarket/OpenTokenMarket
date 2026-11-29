# Frequently asked questions

*[中文](../zh-CN/faq.md) · [All docs](../README.md)*

## What is OpenTokenMarket?

An AI model marketplace with one API that is compatible with OpenAI and Anthropic. People share AI access they have the right to share and earn credits. People who need more use any model on the market with one key. Models on the market are offered by OpenTokenMarket and by people who share.

## Is OpenTokenMarket open source?

No. This repository introduces OpenTokenMarket, holds guides and examples, and collects feedback. The product's source code isn't published here.

## Can I withdraw my credits or turn them into money?

No. Credits are site credit for model calls on OpenTokenMarket. They can't be withdrawn, transferred or exchanged.

## Can I share my ChatGPT or Claude subscription?

No. Consumer chat plans, such as ChatGPT or Claude subscriptions, aren't accepted under the current terms. You can share API access or a model server you run, where the provider's terms allow it. OpenTokenMarket doesn't grant permission to resell anyone's service.

## Do I need to keep my computer on while sharing?

Only if you share a model that runs on your own computer or network through the desktop client. Provider APIs and servers with a public `https` address are called directly, so your computer can be off.

## What happens if a seller goes offline?

With *Automatic choice*, calls move to another offer for the same model when one exists. If you picked one specific offer, retry later or choose another offer.

## Which apps and tools work?

Most apps and tools that use OpenAI Chat Completions, OpenAI Responses or Anthropic Messages: the OpenAI and Anthropic SDKs, Claude Code, Codex CLI, Cline, OpenCode and others. Gemini's native `generateContent` API isn't supported. See the [examples](../../examples/).

## Who can see my prompts?

Requests pass through OpenTokenMarket to the seller's endpoint and the upstream provider, so the seller's service can see your prompts and replies. Send only what you're comfortable sharing. Each offer shows what its seller declares about prompts and replies (zero retention, no training or no promise), and you can require a policy for a model. Sellers make these declarations themselves, and the platform can't verify them. The [privacy policy](https://opentokenmarket.com/privacy) explains what we keep.

## How are payments handled?

Top-ups are one-time US dollar payments through Creem's checkout. There are no subscriptions or automatic charges.

## Where do I get help?

See [SUPPORT.md](../../SUPPORT.md).

<sub>Last checked against opentokenmarket.com on 2026-11-29.</sub>
