<img src="assets/illustrations/hero-light.svg#gh-light-mode-only" width="100%" alt="OpenTokenMarket: While some rest, others create. Share the AI you aren't using. Use the AI you need, when ideas arrive. A globe, half in darkness and half in daylight, with arcs of light linking the night side to the day side.">
<img src="assets/illustrations/hero-dark.svg#gh-dark-mode-only" width="100%" alt="OpenTokenMarket: While some rest, others create. Share the AI you aren't using. Use the AI you need, when ideas arrive. A globe, half in darkness and half in daylight, with arcs of light linking the night side to the day side.">

<h1 align="center">OpenTokenMarket</h1>

<p align="center">An AI marketplace built on mutual benefit.</p>

<p align="center">
  <a href="https://opentokenmarket.com"><b>Website</b></a> ·
  <a href="docs/README.md">Docs</a> ·
  <a href="examples/">Examples</a> ·
  <a href="https://github.com/OpenTokenMarket/OpenTokenMarket/discussions">Discussions</a> ·
  <a href="README.zh-CN.md">中文</a>
</p>

For many of us, AI is now part of how we work, learn and make things. But much of it comes in allowances that reset on a calendar, and life doesn't follow the calendar. So people stay up late to use it before it's gone, or run out just when an idea arrives.

**OpenTokenMarket is a marketplace built on mutual benefit.** People share AI access they aren't using and earn credits. People who need more can use any model on the market through one API key, at prices anyone can see. We run the market in between, so everyone can worry a little less about their AI allowance.

## Sound familiar?

<img src="assets/illustrations/story-1-light.svg#gh-light-mode-only" width="100%" alt="1:07 AM. A tired person at a laptop beside a card reading “Weekly allowance: 64% unused, resets in 23 h”. It resets tomorrow, so you keep going. You're exhausted, but unused allowance feels like money left on the table.">
<img src="assets/illustrations/story-1-dark.svg#gh-dark-mode-only" width="100%" alt="1:07 AM. A tired person at a laptop beside a card reading “Weekly allowance: 64% unused, resets in 23 h”. It resets tomorrow, so you keep going. You're exhausted, but unused allowance feels like money left on the table.">

<img src="assets/illustrations/story-2-light.svg#gh-light-mode-only" width="100%" alt="Saturday. A family on a sofa; one parent is thinking about an allowance with 58% left. Time with family, mind on the allowance. Even rest turns into planning how to use it all up.">
<img src="assets/illustrations/story-2-dark.svg#gh-dark-mode-only" width="100%" alt="Saturday. A family on a sofa; one parent is thinking about an allowance with 58% left. Time with family, mind on the allowance. Even rest turns into planning how to use it all up.">

<img src="assets/illustrations/story-3-light.svg#gh-light-mode-only" width="100%" alt="Deadline week. A person with their head in their hands, a sticky note reading “Due Fri” and a notice: “Usage limit reached. Resets in 5 days.” Out of allowance. The idea has to wait. When you need it most, it's gone until the next reset.">
<img src="assets/illustrations/story-3-dark.svg#gh-dark-mode-only" width="100%" alt="Deadline week. A person with their head in their hands, a sticky note reading “Due Fri” and a notice: “Usage limit reached. Resets in 5 days.” Out of allowance. The idea has to wait. When you need it most, it's gone until the next reset.">

## What we hope for

<img src="assets/illustrations/story-4-light.svg#gh-light-mode-only" width="100%" alt="With OpenTokenMarket. At night, one person sleeps with a cat curled on the blanket, labeled “Shared, still helping”; in daylight, another works at a laptop, labeled “One key, many models”. Rest when you're tired. Create when inspired. What you don't use can help others. When you need more, others can help you.">
<img src="assets/illustrations/story-4-dark.svg#gh-dark-mode-only" width="100%" alt="With OpenTokenMarket. At night, one person sleeps with a cat curled on the blanket, labeled “Shared, still helping”; in daylight, another works at a laptop, labeled “One key, many models”. Rest when you're tired. Create when inspired. What you don't use can help others. When you need more, others can help you.">

<img src="assets/illustrations/hope-light.svg#gh-light-mode-only" width="100%" alt="Three cards: Rest without guilt (a crescent moon), Create when inspired (a light bulb) and AI within reach (a spark above a group of people).">
<img src="assets/illustrations/hope-dark.svg#gh-dark-mode-only" width="100%" alt="Three cards: Rest without guilt (a crescent moon), Create when inspired (a light bulb) and AI within reach (a spark above a group of people).">

**Good for everyone involved:**

- **If you share,** AI access you'd otherwise leave idle earns credits for the models you'll want later.
- **If you need more,** one key gives you any model on the market, and you pay only for what you use.
- **For all of us,** less capacity goes to waste and fewer people live by a countdown.

Read more in [our principles](docs/en/principles.md).

## How it works

<img src="assets/illustrations/flow-light.svg#gh-light-mode-only" width="100%" alt="A circle with OpenTokenMarket at its center and three stages around it: Share the AI you aren't using; Earn credits for any model on the market; Create when an idea arrives.">
<img src="assets/illustrations/flow-dark.svg#gh-dark-mode-only" width="100%" alt="A circle with OpenTokenMarket at its center and three stages around it: Share the AI you aren't using; Earn credits for any model on the market; Create when an idea arrives.">

In short: share AI access you have the right to share, earn credits each time someone pays to use it, and spend those credits on any model on the market. One API key works with apps and coding tools built for the OpenAI or Anthropic APIs.

<details>
<summary><b>The details</b></summary>

<br>

- **Credits.** Each settled paid call to your offer earns what the buyer paid, minus a 10% platform fee. Credits normally become available 24 hours later; the console lists them under *Earnings*. They pay for calls on OpenTokenMarket only. They are not money and can't be withdrawn or transferred.
- **Paying.** You can also top up in US dollars, from $5 to $1,000 per payment. A service fee of 5.5% (at least $0.80) is added and shown before you pay. Earned credits are used before your top-up balance. Every call is charged for the tokens the provider reports, at the seller's price with no markup, and comes with a receipt.
- **Sharing.** Connect a provider API you're entitled to share, a model server with a public `https` address, or a model on your own computer through the desktop client (that computer and the client must stay online). Your provider still bills you for the usage your offer serves.
- **Permission.** Share only what the provider's terms allow. Consumer chat plans, such as ChatGPT or Claude subscriptions, are separate from API access and aren't accepted under the current terms.

More: [credits, balance and billing](docs/en/credits-and-billing.md) · [FAQ](docs/en/faq.md)

</details>

## Get started

**I want to use models.** Sign up, top up your balance, create an API key and point your app at `https://api.opentokenmarket.com/v1`. Anthropic SDKs and Claude Code use `https://api.opentokenmarket.com`.

```bash
curl https://api.opentokenmarket.com/v1/chat/completions \
  -H "Authorization: Bearer $TOKENMARKET_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model": "MODEL_ID", "messages": [{"role": "user", "content": "Hello"}]}'
```

Replace `MODEL_ID` with an ID from the [model list](https://opentokenmarket.com/models).\
→ [Getting started](docs/en/getting-started.md) · [Examples](examples/) for curl, Python, Node.js, Claude Code, Codex CLI, OpenCode and Cline

**I want to share a model.** Connect your API access, set a price and publish. Each paid call earns credits.\
→ [Sharing guide](docs/en/sharing.md)

## Where we're going

We believe AI should be within reach the moment someone has an idea, without anyone staying up late to use it before it's gone.

Today OpenTokenMarket is a marketplace with a single API. Models on the market are offered by OpenTokenMarket and by people who share. Next, we plan to make sharing simpler, add more models and release a macOS desktop client. The goal stays the same: let idle capacity flow to where ideas are happening, in a way that works for everyone who takes part.

## In this repository

| Where | What you'll find |
| --- | --- |
| [`docs/`](docs/README.md) | Principles, getting started, sharing, billing and FAQ, in English and Chinese |
| [`examples/`](examples/) | Working examples for curl, Python, Node.js and coding tools |
| [`assets/`](assets/) | Illustrations and the logo |
| [Changelog](CHANGELOG.md) · [Support](SUPPORT.md) · [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) | Updates, help, contributing and security reports |
| [License](LICENSE) | Examples under MIT; docs and illustrations under CC BY 4.0; the name and logo are not licensed |

## Feedback and support

We welcome feedback on anything that is unclear, broken or could work better.

- [Open an issue](https://github.com/OpenTokenMarket/OpenTokenMarket/issues/new/choose) for something broken or confusing. Remove API keys and personal data first.
- [Start a discussion](https://github.com/OpenTokenMarket/OpenTokenMarket/discussions) for questions, ideas and stories.
- For your account, a payment or a refund, use **Help** in the [console](https://opentokenmarket.com/console) or email support@opentokenmarket.com.
- Report security issues privately to support@opentokenmarket.com. See [SECURITY.md](SECURITY.md).

<sub>This repository introduces OpenTokenMarket, with guides, examples and a place for feedback; the product's source code isn't published here. Credits are site credit, not money. Prices and rules can change; the <a href="https://opentokenmarket.com">website</a> has the current ones. <a href="https://opentokenmarket.com/terms">Terms</a> · <a href="https://opentokenmarket.com/privacy">Privacy</a> · <a href="https://opentokenmarket.com/refund">Refunds</a></sub>
