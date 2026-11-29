// Anthropic SDK (Node.js) with OpenTokenMarket. The same tmk_ key works.
import Anthropic from "@anthropic-ai/sdk";

// The Anthropic SDK adds /v1/messages itself, so the base URL has no /v1.
const base = (process.env.TOKENMARKET_BASE_URL ?? "https://api.opentokenmarket.com/v1").replace(/\/v1$/, "");
const client = new Anthropic({ baseURL: base, apiKey: process.env.TOKENMARKET_KEY });

const reply = await client.messages.create({
  model: process.env.TOKENMARKET_MODEL,
  max_tokens: 4096,
  messages: [{ role: "user", content: "Say hello in one short sentence." }],
});
for (const block of reply.content) if (block.type === "text") console.log(block.text);
