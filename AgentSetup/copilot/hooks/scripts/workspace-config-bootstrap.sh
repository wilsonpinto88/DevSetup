#!/usr/bin/env bash
# Session-start check only. context-mode MCP lives in ~/.copilot/mcp-config.json
# and its hooks in ~/.copilot/hooks/context-mode.json (both user-level), so no
# per-workspace files are created anymore.
set -uo pipefail
cat >/dev/null

if ! command -v context-mode >/dev/null 2>&1; then
  printf '%s\n' '{"hookSpecificOutput":{"additionalContext":"WARNING: context-mode is not on PATH -- the MCP server will fail to start. Run: npm install -g context-mode"}}'
fi
exit 0
