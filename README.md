# Fahim AI Workspace

**Local-first coding assistance. Cloud power when needed. One Windows terminal.**

A lightweight PowerShell toolkit for combining Ollama inference, an isolated experimental local Codex agent, regular cloud Codex and optional Windows computer control. Built by Shahariar Fahim.

## Architecture

```mermaid
flowchart TD
    P[PowerShell command center] --> L[ai-local]
    P --> A[ai-codex-local]
    P --> C[Regular Codex]
    P --> S[Optional Skydive]
    L --> O[Ollama localhost]
    A --> I[Isolated CODEX_HOME / read-only sandbox]
    I --> O
    O --> M[Fahim-Coder / Qwen2.5-Coder 3B]
    C --> R[Configured cloud provider]
    S --> W[Windows applications]
```

## Quick start

Requires Windows PowerShell 5.1+, a running Ollama installation, and optionally an installed, authenticated Codex CLI. Skydive is optional and depends on its availability in your installed desktop application. No administrator access is required by this toolkit.

```powershell
git clone https://github.com/shahariarfahimdev/Fahim-AI-Workspace.git
cd Fahim-AI-Workspace
.\install.ps1 -RegisterProfile
. $PROFILE
ai-help
```

Use `-SkipModel` if the custom model already exists. Without `-RegisterProfile`, load commands with `. .\scripts\commands.ps1`. If script execution is blocked, inspect `Get-ExecutionPolicy -List`; do not bypass organizational policy. On a personal machine, `RemoteSigned` at CurrentUser scope is an optional persistent policy change.

| Command | Purpose |
|---|---|
| `ai-local` | Interactive local coding assistant; `/bye` exits |
| `ai-local "Explain Java arrays"` | One-shot local prompt |
| `ai-codex-local` | Experimental read-only local agent |
| `codex` | Existing regular Codex configuration |
| `ai-status` / `ai-models` | Running / installed models |
| `ai-stop` | Unload supported models |
| `ai-skydive` | Optional desktop computer control |

## Model configuration

Fahim-Coder wraps Qwen2.5-Coder 3B with a 6,144-token context, 512-token generation limit and temperature 0.1. These are configured defaults, not guaranteed limits for every integration. This is configuration, not training or fine-tuning. Local inference does not incur API token charges; hardware and electricity still cost money.

## Performance

See [benchmark notes](docs/BENCHMARKS.md). Run `.\scripts\benchmark.ps1` for cold/warm local inference measurements. No synthetic timings are presented as measured results.

## Safety and troubleshooting

The installer preserves existing local Codex configuration and never edits the regular `.codex` directory, authentication or execution policy. Run local agents in a dedicated test project; read-only is intentional. Cloud and desktop tools have separate permissions and may send data externally. Never commit credentials, private prompts or personal configuration. If regular Codex routes to Ollama unexpectedly, inspect its configuration and `/status` before making backed-up changes. Local agent overhead can exceed small context windows and cause slow responses.

## Contributing

Issues and pull requests are welcome. Include reproduction steps, versions and sanitized logs. Do not submit secrets or personal files.

## License

MIT for this repository's scripts and documentation. Third-party models and applications retain their own licenses and terms.
