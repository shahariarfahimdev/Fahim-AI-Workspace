[CmdletBinding()]
param([ValidateRange(1,20)][int]$Runs = 3, [string]$Model = 'fahim-coder:latest', [string]$Output = 'benchmark-results.csv')
$ErrorActionPreference = 'Stop'
$prompt = 'Write a Java Hello World program. Code only.'
$rows = foreach ($mode in @('cold','warm')) {
    if ($mode -eq 'warm') { ollama run $Model $prompt | Out-Null; if ($LASTEXITCODE -ne 0) { throw 'Warmup failed' } }
    for ($i=1; $i -le $Runs; $i++) {
        if ($mode -eq 'cold') { ollama stop $Model | Out-Null; if ($LASTEXITCODE -ne 0) { throw 'Stop failed' } }
        $body = @{model=$Model;prompt=$prompt;stream=$false;keep_alive='5m';options=@{num_ctx=6144;num_predict=512;temperature=0.1}} | ConvertTo-Json -Depth 4
        $watch = [Diagnostics.Stopwatch]::StartNew()
        $r = Invoke-RestMethod -Uri 'http://127.0.0.1:11434/api/generate' -Method Post -ContentType 'application/json' -Body $body -TimeoutSec 300
        $watch.Stop()
        [pscustomobject]@{timestamp=(Get-Date -Format o);model=$Model;mode=$mode;run=$i;wall_seconds=[math]::Round($watch.Elapsed.TotalSeconds,3);prompt_tokens=$r.prompt_eval_count;output_tokens=$r.eval_count;generation_tokens_per_second=if ($r.eval_duration -gt 0) {[math]::Round($r.eval_count/($r.eval_duration/1e9),2)};done_reason=$r.done_reason}
    }
}
$rows | Export-Csv -Path $Output -NoTypeInformation
$rows | Format-Table -AutoSize
