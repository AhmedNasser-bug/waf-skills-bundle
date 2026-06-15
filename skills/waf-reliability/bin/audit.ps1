# WAF Reliability Audit PowerShell Script
param(
    [string]$Workspace = ".",
    [string]$OutputFile = "rel_findings.json"
)

Write-Host "[INFO] Running WAF Reliability Audit on workspace: $Workspace"

$TIMEOUT_PATTERN = "(?i)(requests\.(get|post|put|delete|patch)\([^)]*\))"
$EXCEPT_PATTERN = "except\s*:\s*pass|except\s+Exception\s*:\s*pass"
$RETRY_PATTERN = "while\s+True:\s*try:"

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
    
    # Timeouts
    $results = & semble search "requests fetch get post connection timeout" $Workspace --top-k 20 --content code 2>$null
    foreach ($line in $results) {
        if ($line -match '^([^:]+):(\d+):(.*)$') {
            $file = $Matches[1]
            $line_num = $Matches[2]
            $snippet = $Matches[3]
            if ($snippet -match $TIMEOUT_PATTERN -and $snippet -notmatch "timeout") {
                Add-Finding "REL-01" "Missing Timeout" $file $line_num $snippet "Network call without explicit timeout configured." "High" "Low"
            }
        }
    }

    # Bare Exceptions
    $results = & semble search "except pass try catch error handling" $Workspace --top-k 20 --content code 2>$null
    foreach ($line in $results) {
        if ($line -match '^([^:]+):(\d+):(.*)$') {
            $file = $Matches[1]
            $line_num = $Matches[2]
            $snippet = $Matches[3]
            if ($snippet -match $EXCEPT_PATTERN) {
                Add-Finding "REL-02" "Bare Except Clause" $file $line_num $snippet "Silent exception silencing masks real bugs." "Medium" "Low"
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
        # Timeouts
        $matchesTime = Select-String -Path $file.FullName -Pattern $TIMEOUT_PATTERN -AllMatches -ErrorAction SilentlyContinue
        foreach ($m in $matchesTime) {
            if ($m.Line -notmatch "timeout") {
                Add-Finding "REL-01" "Missing Timeout" $file.FullName $m.LineNumber $m.Line "Network call missing timeout attribute." "High" "Low"
            }
        }

        # Bare Exceptions
        $matchesExc = Select-String -Path $file.FullName -Pattern $EXCEPT_PATTERN -AllMatches -ErrorAction SilentlyContinue
        foreach ($m in $matchesExc) {
            Add-Finding "REL-02" "Bare Except Clause" $file.FullName $m.LineNumber $m.Line "Silencing exception via bare pass." "Medium" "Low"
        }
    }
}

# Scan Retry Loop (always Select-String)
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
    $matchesRetry = Select-String -Path $file.FullName -Pattern $RETRY_PATTERN -AllMatches -ErrorAction SilentlyContinue
    foreach ($m in $matchesRetry) {
        Add-Finding "REL-03" "Uncapped Retry Loop" $file.FullName $m.LineNumber $m.Line "Infinite loop with no backoff limits." "High" "Medium"
    }
}

# Output json
$outputObj = @{ reliability = $findings }
$outputJson = $outputObj | ConvertTo-Json -Depth 5
[System.IO.File]::WriteAllText($OutputFile, $outputJson)

Write-Host "[INFO] Reliability audit complete. Findings written to: $OutputFile"
Write-Host "Total findings: $($findings.Count)"
