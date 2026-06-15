# WAF Overhaul Audit Runner PowerShell Script
param(
    [string]$Workspace = ".",
    [string]$OutputReport = "WAF_OVERHAUL_ROADMAP.md"
)

Write-Host "[INFO] Running WAF Overhaul Audit on: $Workspace"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$wafTool = Join-Path $scriptDir "..\..\..\shared\waf_tool.py"

if (-not (Test-Path $wafTool)) {
    Write-Error "[ERROR] Shared waf_tool.py not found at $wafTool"
    exit 1
}

$rawOut = "raw_findings_temp.json"

Write-Host "[INFO] Scanning workspace..."
python $wafTool audit --workspace $Workspace --output $rawOut

Write-Host "[INFO] Generating compiled Markdown report..."
python $wafTool report --input-json $rawOut --output $OutputReport

# Clean up temp files
Remove-Item $rawOut -ErrorAction SilentlyContinue

Write-Host "[SUCCESS] Overhaul Audit complete! Report generated at: $OutputReport"
