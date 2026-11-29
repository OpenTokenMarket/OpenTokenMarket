# Sharing a model

*[中文](../zh-CN/sharing.md) · [All docs](../README.md) · Official guide: [opentokenmarket.com/docs/selling](https://opentokenmarket.com/docs/selling)*

Sharing turns AI capacity you aren't using into credits you can spend on any model on the market.

## Before you start

- **Make sure you're allowed to share it.** Many providers forbid reselling or sharing accounts. OpenTokenMarket doesn't give permission to resell or share anyone's service; that permission has to come from your provider's terms.
- **Consumer chat plans aren't accepted.** ChatGPT, Claude and similar subscriptions are separate from API access. Under the current terms you can share API access or a model server you run, where the provider allows it.
- **Your provider still bills you.** Calls served by your offer use your own provider account, at your provider's prices.

## Three ways to connect

| Where your model runs | How to connect | Your computer while you're away |
| --- | --- | --- |
| At a provider with an API | The provider's base URL and your API key | Can be off |
| On a server with a public `https` address | Its OpenAI- or Anthropic-compatible endpoint | Can be off |
| On your own machine or network (a home GPU, an office server) | The desktop client, which forwards calls | Must stay on, with the client running |

Keys are stored encrypted and used to read the model list and to serve calls to your offers. They are never shown again after you save them.

### Desktop client

The client is available for Windows and for Linux (`.deb`, for Debian and Ubuntu). A macOS build is planned. Download it from the [official guide](https://opentokenmarket.com/docs/selling).

- The installers aren't code-signed yet. On Windows, choose **More info → Run anyway** when Windows shows a warning.
- The client connects only to the address you approve.
- For an `https` server, TLS runs end to end through the client, so the client relays only encrypted traffic. For an `http` server on your own machine or network, traffic crosses your computer unencrypted.
- Closing the window keeps the client running in the notification area. While it is fully closed, your offer shows as offline and buyers are moved to other offers. If it stays disconnected for 15 minutes, you get an email.

## Publish an offer

1. Add a connection and load the provider's model list.
2. Pick a model and set its prices per million tokens, how many calls can run at once, and when it is on sale. Optionally, cap total sales or tokens, set a start and end time, or set different prices for up to four periods of the week.
3. Declare a data policy (for example, no training or zero retention) and the precision of the model weights. Declare only what you and your provider can keep to.
4. Publish. New offers are reviewed before they go live. Changing what you sell (the connection, upstream model, description, capabilities, data policy or precision) sends the offer back to review. Price and limit changes take effect immediately.

## Earning credits

- **What you earn.** Each settled paid call earns what the buyer paid, minus a **10% platform fee**. The fee is rounded down, so you keep at least 90%.
- **When.** Credits normally become available **24 hours** after the call settles, unless the call is refunded. Until then, the console shows them as pending earnings.
- **What they're for.** Credits pay for calls to any model on OpenTokenMarket and don't expire. **They aren't money:** they can't be withdrawn, transferred or refunded.
- **Records.** Every sale appears under **Sales** in the console.

You can't call your own offer from the same account. To test an offer, use a separate buyer account.

<sub>Last checked against opentokenmarket.com on 2026-11-29.</sub>
