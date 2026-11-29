"""Streaming with the OpenAI SDK (Python): print the answer as it arrives."""
import os

from openai import OpenAI

client = OpenAI(
    base_url=os.environ.get("TOKENMARKET_BASE_URL", "https://api.opentokenmarket.com/v1"),
    api_key=os.environ["TOKENMARKET_KEY"],
)

stream = client.chat.completions.create(
    model=os.environ["TOKENMARKET_MODEL"],
    max_tokens=4096,
    stream=True,
    messages=[{"role": "user", "content": "Count from 1 to 5, one number per line."}],
)
for chunk in stream:
    if chunk.choices and chunk.choices[0].delta.content:
        print(chunk.choices[0].delta.content, end="", flush=True)
print()
