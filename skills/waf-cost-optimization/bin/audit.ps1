# WAF Cost Optimization Audit PowerShell Script
param(
    [string]$Workspace = ".",
    [string]$OutputFile = "cost_findings.json"
)

Write-Host "[INFO] Running WAF Cost Optimization Audit on workspace: $Workspace"

$POLLING_PATTERN = "setInterval\([^,]+,\s*(?:[1-9][0-9]{0,2}|[1-4][0-9]{3})\)"
$TTL_PATTERN = "(expireAt|ttl|expirationDays)"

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
    
    # Polling
    $results = & semble search "setInterval polling loop timer refresh interval" $Workspace --top-k 20 --content code 2>$null
    foreach ($line in $results) {
        if ($line -match '^([^:]+):(\d+):(.*)$') {
            $file = $Matches[1]
            $line_num = $Matches[2]
            $snippet = $Matches[3]
            if ($snippet -match $POLLING_PATTERN) {
                Add-Finding "COST-01" "Aggressive Polling Loop" $file $line_num $snippet "Very fast client polling interval detected. Convert to webhooks/WebSockets." "Medium" "Low"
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
        $matchesPoll = Select-String -Path $file.FullName -Pattern $POLLING_PATTERN -AllMatches -ErrorAction SilentlyContinue
        foreach ($m in $matchesPoll) {
            Add-Finding "COST-01" "Aggressive Polling Loop" $file.FullName $m.LineNumber $m.Line "Fast polling interval match." "Medium" "Low"
        }
    }
}

# Scan TTL / Expiration absence in schema/model files
$excludePatterns = @("*.git*", "*node_modules*", "*venv*", "*.venv*", "*jules*")
$filesDb = Get-ChildItem -Path $Workspace -Recurse -File -Filter "*model*" -ErrorAction SilentlyContinue
$filesDb += Get-ChildItem -Path $Workspace -Recurse -File -Filter "*schema*" -ErrorAction SilentlyContinue
$filesDb += Get-ChildItem -Path $Workspace -Recurse -File -Filter "*config*" -ErrorAction SilentlyContinue

$cleanFiles = $filesDb | Where-Object {
    $path = $_.FullName
    $exclude = $false
    foreach ($pattern in $excludePatterns) {
        if ($path -like $pattern) { $exclude = $true; break }
    }
    -not $exclude
} | Select-Object -Unique

foreach ($file in $cleanFiles) {
    $content = [System.IO.File]::ReadAllText($file.FullName)
    if ($content -notmatch $TTL_PATTERN) {
        Add-Finding "COST-02" "Missing Storage Lifecycle / TTL" $file.FullName 0 "N/A (Rule negation)" "No data retention or document expiration setup found." "Medium" "Medium"
    }
}

# Output json
$outputObj = @{ cost_optimization = $findings }
$outputJson = $outputObj | ConvertTo-Json -Depth 5
[System.IO.File]::WriteAllText($OutputFile, $outputJson)

Write-Host "[INFO] Cost Optimization audit complete. Findings written to: $OutputFile"
Write-Host "Total findings: $($findings.Count)"
