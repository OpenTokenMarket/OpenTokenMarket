"""OpenAI SDK (Python) with OpenTokenMarket.

    pip install -r requirements.txt
    export TOKENMARKET_KEY="tmk_..."
    export TOKENMARKET_MODEL="MODEL_ID"   # a model ID from https://opentokenmarket.com/models
    python openai_chat.py
"""
import os

from openai import OpenAI

client = OpenAI(
    base_url=os.environ.get("TOKENMARKET_BASE_URL", "https://api.opentokenmarket.com/v1"),
    api_key=os.environ["TOKENMARKET_KEY"],
)

reply = client.chat.completions.create(
    model=os.environ["TOKENMARKET_MODEL"],
    max_tokens=4096,
    messages=[{"role": "user", "content": "Say hello in one short sentence."}],
)
print(reply.choices[0].message.content)
