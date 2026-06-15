# WAF Performance Efficiency Audit PowerShell Script
param(
    [string]$Workspace = ".",
    [string]$OutputFile = "perf_findings.json"
)

Write-Host "[INFO] Running WAF Performance Efficiency Audit on workspace: $Workspace"

$LOOP_PATTERN = "for\s+\w+\s+in\s+.*:\s*\n\s+for\s+\w+\s+in\s+.*:\s*\n\s+for\s+\w+"
$ASYNC_SYNC_PATTERN = "async\s+def\s+.*:\s*\n(?:.*\n)*\s+open\(|read\(|write\("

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
    
    # Loops
    $results = & semble search "nested for loop list comprehension heavy execution" $Workspace --top-k 20 --content code 2>$null
    foreach ($line in $results) {
        if ($line -match '^([^:]+):(\d+):(.*)$') {
            $file = $Matches[1]
            $line_num = $Matches[2]
            $snippet = $Matches[3]
            if ($snippet -match $LOOP_PATTERN) {
                Add-Finding "PERF-01" "Nested Monolithic Loops" $file $line_num $snippet "Nested loops detected which can scale exponentially. Optimize logic flow." "High" "Medium"
            }
        }
    }

    # Async block
    $results = & semble search "async def wait write open read synchronous" $Workspace --top-k 20 --content code 2>$null
    foreach ($line in $results) {
        if ($line -match '^([^:]+):(\d+):(.*)$') {
            $file = $Matches[1]
            $line_num = $Matches[2]
            $snippet = $Matches[3]
            if ($snippet -match $ASYNC_SYNC_PATTERN) {
                Add-Finding "PERF-02" "Synchronous File operations in Async code" $file $line_num $snippet "Blocking file system call inside async block halts execution event loop." "Medium" "Medium"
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
        # Loop nesting
        $matchesLoop = Select-String -Path $file.FullName -Pattern $LOOP_PATTERN -AllMatches -ErrorAction SilentlyContinue
        foreach ($m in $matchesLoop) {
            Add-Finding "PERF-01" "Nested Monolithic Loops" $file.FullName $m.LineNumber $m.Line "High loop nesting complexity." "High" "Medium"
        }

        # Async Block
        $matchesAsync = Select-String -Path $file.FullName -Pattern $ASYNC_SYNC_PATTERN -AllMatches -ErrorAction SilentlyContinue
        foreach ($m in $matchesAsync) {
            Add-Finding "PERF-02" "Synchronous File operations in Async code" $file.FullName $m.LineNumber $m.Line "Blocking synchronous operations inside asynchronous method." "Medium" "Medium"
        }
    }
}

# Output json
$outputObj = @{ performance_efficiency = $findings }
$outputJson = $outputObj | ConvertTo-Json -Depth 5
[System.IO.File]::WriteAllText($OutputFile, $outputJson)

Write-Host "[INFO] Performance Efficiency audit complete. Findings written to: $OutputFile"
Write-Host "Total findings: $($findings.Count)"
