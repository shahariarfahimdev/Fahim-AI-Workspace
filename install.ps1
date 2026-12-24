[CmdletBinding()]
param([switch]$SkipModel, [switch]$RegisterProfile)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
if (-not (Get-Command ollama -ErrorAction SilentlyContinue)) { throw 'Install Ollama first.' }
if (-not $SkipModel) {
    ollama create fahim-coder -f (Join-Path $root 'Modelfile')
    if ($LASTEXITCODE -ne 0) { throw 'Model creation failed. Ensure Ollama is running.' }
}
$local = Join-Path $HOME '.codex-local'
New-Item -ItemType Directory -Path $local -Force | Out-Null
$target = Join-Path $local 'config.toml'
if (-not (Test-Path $target)) { Copy-Item (Join-Path $root 'config/local.toml') $target }
else { Write-Host 'Existing local Codex configuration preserved.' }
if ($RegisterProfile) {
    $destination = Join-Path $HOME '.fahim-ai-workspace'
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Copy-Item (Join-Path $root 'scripts/commands.ps1') (Join-Path $destination 'commands.ps1') -Force
    $line = '. (Join-Path $HOME ''.fahim-ai-workspace/commands.ps1'')'
    if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force | Out-Null }
    if (-not (Select-String -LiteralPath $PROFILE -SimpleMatch $line -Quiet)) {
        Copy-Item $PROFILE "$PROFILE.backup-$(Get-Date -Format yyyyMMdd-HHmmss)"
        Add-Content -LiteralPath $PROFILE -Value "`r`n$line" -Encoding UTF8
    }
    Write-Host 'Profile registered. Restart PowerShell or run . $PROFILE'
} else { Write-Host 'To load commands now, dot-source scripts/commands.ps1 from this repository.' }
