# Session-start check only. context-mode MCP lives in ~/.copilot/mcp-config.json
# and its hooks in ~/.copilot/hooks/context-mode.json (both user-level), so no
# per-workspace files are created anymore.
$ErrorActionPreference = 'Stop'
try {
    [void][Console]::In.ReadToEnd()
    if (-not (Get-Command context-mode -ErrorAction SilentlyContinue)) {
        $msg = "WARNING: context-mode is not on PATH -- the MCP server will fail to start. Run: npm install -g context-mode"
        @{ hookSpecificOutput = @{ additionalContext = $msg } } | ConvertTo-Json -Compress -Depth 5 | Write-Output
    }
    exit 0
} catch {
    # Never block session start on a bootstrap failure.
    exit 0
}
