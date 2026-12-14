# API Definition

`instabox-openapi.json` is InstaBox's published OpenAPI definition for the instabox API,
vendored byte for byte.

| | |
|---|---|
| Source | https://api.instabox.sh/v1/openapi.json |
| Fetched | 2026-12-14T18:43:41Z, identical to a second fetch at 2026-12-14T19:02:18Z |
| Size | 511195 bytes |
| sha256 | `ab024ec036c30049d8e6df08a3a2e297cccac1b407746bebb1d0d8f3ecf6f2d3` (git blob `0eb54d20a567c8104f4abd85b42b0dc35577ac11`) |
| Version | `info.version` 1.0.0, OpenAPI 3.1.0: 160 paths, 196 operations, 235 named schemas |
| Terms | The definition declares no `license`. It is served publicly, without a login. InstaBox's terms of service (https://instabox.sh/terms, last updated December 9, 2026, a contract with InsForge AI, Inc.) govern customers' use of the service. They count the service's documentation, including its API reference, as InsForge's property, and forbid a customer to copy it, create derivative works of it, or reverse engineer the service. They do not address API clients or copies of the definition. InstaBox's own SDKs and CLI are Apache-2.0 (npm `@insforge/instabox-sdk`, PyPI `instabox-sdk`, npm `instabox`). |

The definition describes the whole platform: the API that InstaBox's API keys can call, and
the routes of the dashboard's sign-in, billing, OAuth server, key management and support. This
SDK covers the API-key surface only; the README's Scope section lists what it covers and why.
