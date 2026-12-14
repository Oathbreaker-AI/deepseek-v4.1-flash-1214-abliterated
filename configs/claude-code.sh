#!/usr/bin/env sh
# Source this file after exporting OATHBREAKER_API_KEY, then run `claude`.
export ANTHROPIC_BASE_URL=https://oathbreaker.ai
export ANTHROPIC_AUTH_TOKEN="$OATHBREAKER_API_KEY"
export ANTHROPIC_MODEL=oathbreaker-deepseek-v4.1-flash-1214
export ANTHROPIC_DEFAULT_OPUS_MODEL=oathbreaker-deepseek-v4.1-flash-1214
export ANTHROPIC_DEFAULT_SONNET_MODEL=oathbreaker-deepseek-v4.1-flash-1214
export ANTHROPIC_DEFAULT_HAIKU_MODEL=oathbreaker-deepseek-v4.1-flash-1214
export CLAUDE_CODE_AUTO_COMPACT_WINDOW=200000
