# Perplexity Implementation Report

## Executive Summary

Search-grounded Perplexity chat client preserving citations and search controls.

## Official API Evidence

- https://docs.perplexity.ai/api-reference/chat-completions
- https://docs.perplexity.ai/guides/getting-started

## Evidence Date

2026-08-27.

## Protocol Classification

OPENAI-COMPATIBLE PRIMARY with search-grounded native extensions.

## Native Center / Coverage

Chat completions, citations, search domain/recency controls, usage, and native
metadata.

## AI SDK Applicability Matrix

| Operation | Classification |
|---|---|
| Search-grounded chat | AI SDK CHAT MAPPABLE with native citations |
| Citations/search controls | NATIVE EXTENSIONS |
| Embeddings | NATIVE ONLY / not claimed |

## Public Exports / Dependencies

`create_client`, `chat`, `perplexity_provider`, `perplexity_driver`.
Kujo `>= 1.0.2`; immutable AI SDK `github:kujolang/ai-sdk@v1.1.0`.

## Authentication / Security

`PERPLEXITY_API_KEY` Bearer auth to `api.perplexity.ai`; HTTPS, host, and
redaction controls are fixture-tested.

## Tests / Distribution

Four deterministic tests pass. Clean-room installation, lockfile reinstall,
installed smoke, and immutable tag evidence are completed by the release loop.

## Live Validation

SKIPPED — credentials/environment unavailable.

## AI SDK Changes / Kujo Changes / Kennel Changes

None.

## Contract Conformance / Limitations

See `PERPLEXITY_PROVIDER_PACKAGE_CONFORMANCE.md`. Search-grounded native data
is preserved in raw provider output; additional research/realtime APIs are out
of scope.
