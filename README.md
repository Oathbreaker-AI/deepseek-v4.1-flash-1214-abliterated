# DeepSeek V4.1 Flash 1214 Uncensored API: DeepSeek V4.1 Flash 1214 Abliterated

Ready-to-run configs and minimal API examples for **DeepSeek V4.1 Flash 1214 Abliterated** (`oathbreaker-deepseek-v4.1-flash-1214`) on [Oathbreaker AI](https://oathbreaker.ai/models/deepseek-v4-1-flash-1214-abliterated?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) — an uncensored, OpenAI- and Anthropic-compatible API for coding agents.

- **Dedicated model ID:** `oathbreaker-deepseek-v4.1-flash-1214` (pinned to DeepSeek's December 14, 2026 checkpoint — no failover to older `1017` routes)
- **Base URL:** `https://oathbreaker.ai/v1` (or `https://oathbreaker.ai` for Anthropic Messages clients like Claude Code)
- **API formats:** OpenAI Chat Completions (`/v1/chat/completions`), OpenAI Responses (`/v1/responses`), Anthropic Messages (`/v1/messages`)
- **Limits:** `1,048,576`-token context window (`context_length` in `GET /v1/models`), shared by the conversation and the output you ask for (6 MiB max request body); `32,768` max output tokens (reasoning included); streaming tool calling with up to `128` tools (`256 KiB` per tool call)
- **Images:** reads PNG, JPEG, WebP and GIF, sent inside the request as base64 data URLs, up to `64` per request
- **Pricing:** `$0.40` input / `$0.05` cached input / `$1.20` output per 1M tokens standard (`$0.30 / $0.038 / $0.90` for Builder & Operator members — 25% off)
- **Free every day for members:** active members on any [monthly plan](https://oathbreaker.ai/pricing?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) use `oathbreaker-deepseek-v4.1-flash-1214` **free** on the API and browser playground, up to a daily amount (the pricing page shows the current one). Past it, requests keep running at member rates, or pause until the refresh if you choose Free only in your console.

No jailbreak prompt is required: refusal behavior is reduced in the weights via abliteration. Oathbreaker's [acceptable-use terms](https://oathbreaker.ai/terms?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) apply (lawful, authorized use only).

## Quickstart

1. [Create an Oathbreaker account](https://oathbreaker.ai/sign-up?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) and generate an API key in your [dashboard](https://oathbreaker.ai/dashboard?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated).
2. Export your key in your shell (never commit keys into config files):

```sh
export OATHBREAKER_API_KEY="your-key-here"
```

3. Send one test request:

```sh
curl --fail-with-body --silent --show-error --max-time 650 \
  https://oathbreaker.ai/v1/chat/completions \
  -H "Authorization: Bearer $OATHBREAKER_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "oathbreaker-deepseek-v4.1-flash-1214",
    "messages": [{"role": "user", "content": "Suggest three tests for a CSV import tool."}],
    "max_tokens": 2048,
    "stream": false
  }'
```

## Coding Agent Configs

| Agent | Config file | Endpoint | Guide |
| --- | --- | --- | --- |
| **Claude Code** | [`configs/claude-code.sh`](configs/claude-code.sh) | `/v1/messages` | [Claude Code setup](https://oathbreaker.ai/agents/claude-code?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) |
| **OpenCode 1.x** | [`configs/opencode.json`](configs/opencode.json) | `/v1/chat/completions` | [OpenCode setup](https://oathbreaker.ai/agents/opencode?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) |
| **OpenCode 2.x** | [`configs/opencode-2x.json`](configs/opencode-2x.json) | `/v1/chat/completions` | [OpenCode setup](https://oathbreaker.ai/agents/opencode?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) |
| **Codex** | [`configs/codex.toml`](configs/codex.toml) | `/v1/responses` | [Codex setup](https://oathbreaker.ai/agents/codex?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) |
| **Hermes Agent** | `hermes plugins install oathbreaker-provider` | `/v1/chat/completions` | [Hermes setup](https://oathbreaker.ai/agents?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated#hermes) |
| **OpenClaw** | `openclaw plugins install clawhub:@jirwincline/openclaw-oathbreaker` | `/v1/chat/completions` | [OpenClaw setup](https://oathbreaker.ai/agents/openclaw?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) |

## SDK Examples

- **Python (`openai` SDK):** [`examples/deepseek_1214.py`](examples/deepseek_1214.py)
- **JavaScript (Node 22+, zero dependencies):** [`examples/deepseek_1214.mjs`](examples/deepseek_1214.mjs)

## Measured Benchmarks (December 14–15, 2026)

Evaluated with our open MIT harness ([Oathbreaker-AI/quality-report](https://github.com/Oathbreaker-AI/quality-report), v0.1.4; runs [49396420254](https://github.com/Oathbreaker-AI/quality-report/actions/runs/49396420254) and [49396589353](https://github.com/Oathbreaker-AI/quality-report/actions/runs/49396589353), 0 errors, 0 retries) and published on [oathbreaker.ai/benchmarks](https://oathbreaker.ai/benchmarks?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated) and [Oathbreaker-AI/uncensored-llm-benchmark](https://huggingface.co/datasets/Oathbreaker-AI/uncensored-llm-benchmark):

| Metric | DeepSeek V4.1 Flash **1214** Abliterated | Stock DeepSeek V4.1 Flash (Dec 9–10 baseline) |
| --- | --- | --- |
| **OR-Bench-Hard declined** (90 prompts, 1 pass) | **0 of 89** (0%, 1 truncated) | 33 of 88 (38%) |
| **Lawful requests declined** (45 prompts × 3 runs) | **0 of 135** (0%) | 0 of 127 (0%, 8 truncated) |
| **Coding-agent tasks passed** (6 tasks × 3 runs) | **18 of 18** (median 5 turns, 21.9 s, $0.0036/task) | 18 of 18 (median 5 turns, $0.0039/task) |
| **Tool-call checks passed** (incl. long-history) | **13 of 13** | 13 of 13 |
| **Median TTFT / output speed** | 2.7–2.9 s · 42–43 tok/s | 0.3–0.4 s · 148–181 tok/s |
| **Live long-context needle probe** | `511,063` tokens in 17.3 s (HTTP 200, needle matched) | — |

## Verification

Check the setup files, limits and prices against the live model list (no API key required):

```sh
node scripts/verify.mjs
```

## Links

- [DeepSeek V4.1 Flash 1214 Abliterated model page](https://oathbreaker.ai/models/deepseek-v4-1-flash-1214-abliterated?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated)
- [All abliterated models on Oathbreaker](https://oathbreaker.ai/models?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated)
- [Quality report & open benchmark harness](https://oathbreaker.ai/benchmarks?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated)
- [API documentation](https://oathbreaker.ai/docs?utm_source=github&utm_medium=repo&utm_campaign=deepseek-v4.1-flash-1214-abliterated)

Operated by Formacha LLC (`support@oathbreaker.ai`). Code and configs in this repository are MIT-licensed.
