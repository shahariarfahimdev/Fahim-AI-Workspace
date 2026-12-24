function ai-local { ollama run fahim-coder:latest @args }
function ai-codex-local {
    $previous = $env:CODEX_HOME
    try {
        $env:CODEX_HOME = Join-Path $HOME '.codex-local'
        codex --oss --local-provider ollama -m fahim-coder:latest --no-daemon --sandbox read-only
    } finally { $env:CODEX_HOME = $previous }
}
function ai-stop { ollama stop fahim-coder:latest; ollama stop qwen2.5-coder:3b; ollama stop llama3.2:latest }
function ai-status { ollama ps }
function ai-models { ollama list }
function ai-skydive { openai-skydive-taskbar.exe }
function ai-help {
    Write-Host 'FAHIM AI WORKSPACE' -ForegroundColor Cyan
    Write-Host 'ai-local | ai-codex-local | ai-stop | ai-status | ai-models | ai-skydive | codex'
}
