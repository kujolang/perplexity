# Perplexity provider hardening, November 26, 2026

Public main and release v0.1.1 started at 459184fa4ba918b41b92fc75ce08aef3800ac68d. Implementation verification ended at 59ff4f0e7a8c4f44b6dbd728f3102bdac1b813f7. The package provides native Sonar chat and an AI SDK driver. It depends on Kujo and the exact AI SDK commit f3126dded28102f40d0ddecd50a559105c66f905.

The baseline passed its three native and one driver checks. Three new native and three new driver cases failed against the old source. The review covered credential sourcing, destinations, request and response limits, redaction, sync and stream parsing, error classification, search controls, compatibility, installed exports, dependency pins, tests, examples, and the release gate. The package has no persistent store, migrations, hosted server, background service, browser interface, model download, or direct tool execution.

| Priority | Area | Finding and evidence | Resolution |
| --- | --- | --- | --- |
| P1 | Credential handling | A custom base could inherit the hosted token. A decoded error body returned echoed credentials. | Require a valid HTTPS base, apply the ambient key only to the exact official origin, disable redirects, and redact native body and error fields after parsing. A custom gateway uses its own explicit key. |
| P1 | SDK transport | The encoder omitted its protected bearer and the SDK driver had no bounded semantic streaming decoder. | Adopt the pinned package transport with its same-origin, protected-header and redirect policy. Normalize a fully framed stream with a terminal choice and keep the original search-bearing events. |
| P2 | Correctness | Malformed success responses looked successful, stream content could be omitted, and the tool-call capability advertised an unsupported mode. | Check native HTTP and response shape, reject incomplete or errored stream states, and advertise the verified chat, stream and schema modes. |
| P2 | Metadata and usage | The narrow encoder missed existing Search controls and the stream lacked an aggregate citation and cost receipt. | Preserve Search filters, schema options, earlier citation metadata, structured errors, token totals and available cost. |
| P2 | Vendor lifecycle | Support for the Sonar contract ended on September 27, 2026. Perplexity continues sync and streaming requests through compatibility. | Use the current documented hosted Sonar path, retain custom gateway behavior, and document the operational dependency on compatibility. [Vendor migration notice](https://docs.perplexity.ai/docs/agent-api/migrate-from-sonar/overview) |

## Compatibility and performance

Current source requires Kujo 1.6.0. The published tag remains immutable. Existing native exports, result dictionaries, driver protocol and ID, model choices and search options retain their contracts. The hosted path is now /v1/sonar, and explicitly configured gateways still use /chat/completions. Clients get a structured error for invalid or incomplete data. Streaming exposes parsed events. The SDK retains normalized text, receipts, and search metadata under raw.

The parser normalizes all line endings once, bounds input at 8 MiB and 65,536 chunks or frame blocks, and joins output text once. Using released Kujo 1.6.0 on Intel macOS, five samples each of 1,000, 3,000 and 6,000 Unicode CRLF fixture frames plus a terminal frame had median parse-and-assembly times of 140 ms, 389 ms and 720 ms. The old implementation had no comparable complete-stream path. Build time, peak memory and model token costs were not measured.

## Verification and follow-up

Released Kujo 1.6.0 and development Kujo 1.10.0 each passed all eight source checks, the nine native cases, four AI SDK driver cases, and clean-archive export smoke. Run the offline gate with KUJO_BIN set to the tested binary and the exact SDK installed, or with KUJO_MODULE_PATH set to an immutable checkout of the pinned SDK. The native fixtures assert bounded, no-redirect transport, separated hosted and gateway credentials, decoded error redaction, response shapes and completed streams. The driver fixtures assert protected headers, search filters, citations and typed usage. No charged API calls were used.

The AI SDK catalog should identify the package as using the transitional Sonar compatibility route until a separately verified Agent API migration can preserve the package's public behavior. Such a migration must map filters and citation receipts as well as structured outputs, model choices and stream completion. It is independent of the verified Sonar fixes. [Vendor field mapping](https://docs.perplexity.ai/docs/agent-api/migrate-from-sonar/how-to)
