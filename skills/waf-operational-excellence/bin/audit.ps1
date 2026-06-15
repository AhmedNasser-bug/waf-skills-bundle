# WAF Operational Excellence Audit PowerShell Script
param(
    [string]$Workspace = ".",
    [string]$OutputFile = "oe_findings.json"
)

Write-Host "[INFO] Running WAF Operational Excellence Audit on workspace: $Workspace"

$CONSOLE_PATTERN = "(?<!\.)console\.log\(|print\("
$ENV_PATTERN = "os\.environ\.get\(|process\.env\."

$findings = @()

function Add-Finding {
    param($id, $name, $file, $line, $snippet, $desc, $impact, $effort)
    $escapedSnippet = $escapedSnippet = $snippet -replace '\\', '\\\\' -replace '"', '\"'
    $escapedDesc = $desc -replace '"', '\"'
    
    $item = [PSCustomObject]@{
        id          = $id
        name        = $name
        file        = $file
        line        = [int]$line
        snippet     = $escapedSnippet.Trim()
        description = $escapedDesc
        impact      = $impact
        effort      = $effort
    }
    $script:findings += $item
}

# Check for Semble
$semblePath = Get-Command semble -ErrorAction SilentlyContinue
if ($semblePath) {
    Write-Host "[INFO] Semble search tool detected. Performing optimized search..."
    
    # Console
    $results = & semble search "console.log print debug" $Workspace --top-k 20 --content code 2>$null
    foreach ($line in $results) {
        if ($line -match '^([^:]+):(\d+):(.*)$') {
            $file = $Matches[1]
            $line_num = $Matches[2]
            $snippet = $Matches[3]
            if ($snippet -match $CONSOLE_PATTERN) {
                Add-Finding "OPS-01" "Console Log / Print debugging" $file $line_num $snippet "Print or console.log statement found, use proper logging utility." "Low" "Low"
            }
        }
    }

    # Env
    $results = & semble search "env process.env os.environ" $Workspace --top-k 20 --content code 2>$null
    foreach ($line in $results) {
        if ($line -match '^([^:]+):(\d+):(.*)$') {
            $file = $Matches[1]
            $line_num = $Matches[2]
            $snippet = $Matches[3]
            if ($snippet -match $ENV_PATTERN) {
                Add-Finding "OPS-02" "Missing Environment Validation" $file $line_num $snippet "Environment variables fetched without explicit check or structure." "Medium" "Low"
            }
        }
    }
} else {
    Write-Host "[INFO] Semble not found. Falling back to native Select-String..."
    
    $excludePatterns = @("*.git*", "*node_modules*", "*venv*", "*.venv*", "*jules*")
    $files = Get-ChildItem -Path $Workspace -Recurse -File -Include "*.py","*.js","*.ts","*.jsx","*.tsx","*.cs","*.go","*.json","*.yml","*.yaml" | 
             Where-Object { 
                 $path = $_.FullName
                 $exclude = $false
                 foreach ($pattern in $excludePatterns) {
                     if ($path -like $pattern) { $exclude = $true; break }
                 }
                 -not $exclude
             }

    foreach ($file in $files) {
        # Console / Print
        $matchesCon = Select-String -Path $file.FullName -Pattern $CONSOLE_PATTERN -AllMatches -ErrorAction SilentlyContinue
        foreach ($m in $matchesCon) {
            Add-Finding "OPS-01" "Console Log / Print debugging" $file.FullName $m.LineNumber $m.Line "Print/debugging statement in source file." "Low" "Low"
        }

        # Env variables
        $matchesEnv = Select-String -Path $file.FullName -Pattern $ENV_PATTERN -AllMatches -ErrorAction SilentlyContinue
        foreach ($m in $matchesEnv) {
            Add-Finding "OPS-02" "Missing Environment Validation" $file.FullName $m.LineNumber $m.Line "Direct environment variables fetch without schema or validation." "Medium" "Low"
        }
    }
}

# Output json
$outputObj = @{ operational_excellence = $findings }
$outputJson = $outputObj | ConvertTo-Json -Depth 5
[System.IO.File]::WriteAllText($OutputFile, $outputJson)

Write-Host "[INFO] Operational Excellence audit complete. Findings written to: $OutputFile"
Write-Host "Total findings: $($findings.Count)"
