// Streaming with the OpenAI SDK (Node.js): print the answer as it arrives.
import OpenAI from "openai";

const client = new OpenAI({
  baseURL: process.env.TOKENMARKET_BASE_URL ?? "https://api.opentokenmarket.com/v1",
  apiKey: process.env.TOKENMARKET_KEY,
});

const stream = await client.chat.completions.create({
  model: process.env.TOKENMARKET_MODEL,
  max_tokens: 4096,
  stream: true,
  messages: [{ role: "user", content: "Count from 1 to 5, one number per line." }],
});
for await (const chunk of stream) process.stdout.write(chunk.choices[0]?.delta?.content ?? "");
console.log();
