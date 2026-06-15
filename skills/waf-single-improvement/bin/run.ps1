# WAF Single Improvement Runner PowerShell Script
param(
    [string]$Workspace = "."
)

Write-Host "[INFO] Running WAF Single Improvement analysis on: $Workspace"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$wafTool = Join-Path $scriptDir "..\..\..\shared\waf_tool.py"

if (-not (Test-Path $wafTool)) {
    Write-Error "[ERROR] Shared waf_tool.py not found at $wafTool"
    exit 1
}

$rawOut = "raw_findings_temp.json"
$scoredOut = "scored_findings_temp.json"

Write-Host "[INFO] Scanning workspace..."
python $wafTool audit --workspace $Workspace --output $rawOut

Write-Host "[INFO] Scoring and ranking violations..."
python $wafTool score --input-json $rawOut --output $scoredOut

# Parse and print top candidate
$scoredData = Get-Content $scoredOut -Raw -ErrorAction SilentlyContinue | ConvertFrom-Json -ErrorAction SilentlyContinue

Remove-Item $rawOut -ErrorAction SilentlyContinue
Remove-Item $scoredOut -ErrorAction SilentlyContinue

if ($scoredData -and $scoredData.Count -gt 0) {
    $top = $scoredData[0]
    Write-Host "================================================================="
    Write-Host "🔥 TOP HIGH-PRIORITY WAF IMPROVEMENT CANDIDATE DETECTED:" -ForegroundColor Yellow
    Write-Host "  - Pillar:      $($top.pillar)"
    Write-Host "  - Rule:        $($top.name)"
    Write-Host "  - File:        $($top.file):$($top.line)"
    Write-Host "================================================================="
    Write-Host "[SUCCESS] High priority target isolated. Ready for --mode refactor."
} else {
    Write-Host "[INFO] No WAF violations detected. Your repository is compliant!"
}
