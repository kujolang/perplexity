# Perplexity Provider for Kujo

[![Version](https://img.shields.io/badge/version-0.2.0-black)](https://github.com/kujolang/perplexity/releases/tag/v0.2.0)
[![License](https://img.shields.io/badge/license-MIT-black)](LICENSE)
[![built with Kujo](https://img.shields.io/badge/built%20with-Kujo-black)](https://github.com/kujolang/kujo)

Perplexity search-grounded chat provider for Kujo, preserving citations,
search filters, usage, and native response metadata. The supported Kujo runtime for current source is 1.6.0 or newer.

## Install

Verified offline with Kujo 1.11.0 and Kennel 1.2.1. The package pins AI SDK commit f3126dded28102f40d0ddecd50a559105c66f905. This commit is newer than AI SDK v1.2.0. The driver tests require the pinned SDK and fail with v1.2.0.

```bash
kennel add github:kujolang/perplexity@v0.2.0
kennel install
```

## 30-second quick start

```kujo
from perplexity import create_client, chat

client := create_client({
    "api_key": env("PERPLEXITY_API_KEY"),
    "model": "sonar-pro",
})

result := chat(client, {
    "messages": [{"role": "user", "content": "What is Kujo?"}],
})
print(result["data"])
```

## Native Provider API

The native client keeps the Sonar response object, including citations and search results.

```kujo
from perplexity import create_client, chat

client := create_client({"model": "sonar", "api_key": env("PERPLEXITY_API_KEY")})
result := chat(client, {
    "messages": [{"role": "user", "content": "Summarize today's AI news."}],
    "search_domain_filter": ["openai.com", "huggingface.co"],
    "return_citations": true,
})
```

## AI SDK integration

The public provider factory maps compatible chat semantics; citations and search
metadata remain in native provider data.

```kujo
from perplexity import perplexity_provider
from src.ai_sdk import create_client, chat_completion

provider := perplexity_provider({"model": "sonar-pro"})
client := create_client(provider, env("PERPLEXITY_API_KEY"))
result := chat_completion(client, [{"role": "user", "content": "Hello."}], {})
print(result["output_text"])
print(result["raw"]["citations"])
```

## Authentication and security

Set `PERPLEXITY_API_KEY` for the official HTTPS origin. A custom HTTPS gateway
requires its own explicitly supplied key. Requests disable redirects, and the
native client bounds bodies and redacts the configured credential from returned
data and errors. The SDK uses the hardened package transport and preserves
citations and search results under `raw`.

The hosted client uses `/v1/sonar`. Existing custom gateways keep the
`/chat/completions` suffix. Perplexity ended Sonar support in September 2026.
Its compatibility endpoint continues to serve synchronous and streaming
requests while Perplexity migrates them internally. Native streaming results
expose complete parsed events in the `events` field.

[Perplexity's Sonar migration notice](https://docs.perplexity.ai/docs/agent-api/migrate-from-sonar/overview)

## Testing and docs

```bash
bash scripts/release_quality_gate.sh
```

See [`docs/`](docs/) for evidence and limitations.
