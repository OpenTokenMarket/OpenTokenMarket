// OpenAI SDK (Node.js) with OpenTokenMarket.
//   npm install
//   TOKENMARKET_KEY=tmk_... TOKENMARKET_MODEL=MODEL_ID node chat.mjs
import OpenAI from "openai";

const client = new OpenAI({
  baseURL: process.env.TOKENMARKET_BASE_URL ?? "https://api.opentokenmarket.com/v1",
  apiKey: process.env.TOKENMARKET_KEY,
});

const reply = await client.chat.completions.create({
  model: process.env.TOKENMARKET_MODEL,
  max_tokens: 4096,
  messages: [{ role: "user", content: "Say hello in one short sentence." }],
});
console.log(reply.choices[0].message.content);
