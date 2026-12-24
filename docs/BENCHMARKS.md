# Performance notes

## Initial observations — December 24, 2026

Windows laptop: Intel Core i5-1135G7, approximately 8 GB RAM, integrated Iris Xe graphics. Ollama 0.40.25; Codex CLI 0.180.0.

| Mode | Observation | Evidence quality |
|---|---|---|
| Regular cloud Codex | 4 seconds for Java Hello World | UI-reported single completed turn |
| Local Codex + Fahim-Coder | Still working at 1 minute 43 seconds | Incomplete turn; not a completion time |
| Standalone Ollama | Generated Java output | No reliable timing recorded |

These are informal observations, not controlled comparisons. The cloud prompt differed slightly from the local prompt. No speedup ratio is claimed.

## Reproduce

Run `./scripts/benchmark.ps1 -Runs 3` from PowerShell. The script uses Ollama's loopback generate API and records cold and warm wall-clock time, prompt/output tokens and generation throughput to CSV. Cold runs unload the selected model; warm runs retain it. Close unrelated workloads, record hardware and versions, and compare medians separately by mode. The script leaves the model loaded temporarily; use `ai-stop` afterward. Cloud timing is not automated to avoid consuming paid allowance.

The benchmark harness has not yet been executed on the target Windows laptop.
