"""Anthropic SDK (Python) with OpenTokenMarket. The same tmk_ key works.

    python anthropic_messages.py
"""
import os

from anthropic import Anthropic

# The Anthropic SDK adds /v1/messages itself, so the base URL has no /v1.
base = os.environ.get("TOKENMARKET_BASE_URL", "https://api.opentokenmarket.com/v1").removesuffix("/v1")
client = Anthropic(base_url=base, api_key=os.environ["TOKENMARKET_KEY"])

reply = client.messages.create(
    model=os.environ["TOKENMARKET_MODEL"],
    max_tokens=4096,
    messages=[{"role": "user", "content": "Say hello in one short sentence."}],
)
for block in reply.content:
    if block.type == "text":
        print(block.text)
