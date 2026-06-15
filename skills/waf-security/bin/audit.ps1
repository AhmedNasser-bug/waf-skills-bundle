# WAF Security Audit PowerShell Script
param(
    [string]$Workspace = ".",
    [string]$OutputFile = "sec_findings.json"
)

Write-Host "[INFO] Running WAF Security Audit on workspace: $Workspace"

$SECRET_PATTERN = '(?i)(password|passwd|api_key|apikey|secret|client_secret|private_key)\s*[:=]\s*[''"][a-zA-Z0-9_\-\+\/]{8,}[''"]'
$SQLI_PATTERN = '(?i)(execute|query|run)\(\s*f[''"].*\{.*\}|[''"].*[''"]\s*\+\s*\w+'
$HTTP_PATTERN = '(?i)(http://|ftp://)'

$findings = @()

function Add-Finding {
    param($id, $name, $file, $line, $snippet, $desc, $impact, $effort)
    $escapedSnippet = $snippet -replace '\\', '\\\\' -replace '"', '\"'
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
    
    # Secrets
    $results = & semble search "password secret key api" $Workspace --top-k 20 --content code 2>$null
    foreach ($line in $results) {
        if ($line -match '^([^:]+):(\d+):(.*)$') {
            $file = $Matches[1]
            $line_num = $Matches[2]
            $snippet = $Matches[3]
            if ($snippet -match $SECRET_PATTERN) {
                Add-Finding "SEC-01" "Hardcoded Secrets" $file $line_num $snippet "Potential hardcoded credential or key detected via Semble." "High" "Low"
            }
        }
    }

    # SQL Injection
    $results = & semble search "execute query database sql f-string" $Workspace --top-k 20 --content code 2>$null
    foreach ($line in $results) {
        if ($line -match '^([^:]+):(\d+):(.*)$') {
            $file = $Matches[1]
            $line_num = $Matches[2]
            $snippet = $Matches[3]
            if ($snippet -match $SQLI_PATTERN) {
                Add-Finding "SEC-02" "SQL Injection Risk" $file $line_num $snippet "Dynamic database query concatenation detected." "High" "Medium"
            }
        }
    }
} else {
    Write-Host "[INFO] Semble not found. Falling back to native Select-String..."
    
    # Exclude directories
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
        # Scan Secrets
        $matchesSec = Select-String -Path $file.FullName -Pattern $SECRET_PATTERN -AllMatches -ErrorAction SilentlyContinue
        foreach ($m in $matchesSec) {
            Add-Finding "SEC-01" "Hardcoded Secrets" $file.FullName $m.LineNumber $m.Line "Hardcoded secret pattern match." "High" "Low"
        }

        # Scan SQL Injection
        $matchesSqli = Select-String -Path $file.FullName -Pattern $SQLI_PATTERN -AllMatches -ErrorAction SilentlyContinue
        foreach ($m in $matchesSqli) {
            Add-Finding "SEC-02" "SQL Injection Risk" $file.FullName $m.LineNumber $m.Line "Dynamic SQL execution pattern match." "High" "Medium"
        }
    }
}

# Scan Insecure Protocols (always Select-String)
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
    $matchesHttp = Select-String -Path $file.FullName -Pattern $HTTP_PATTERN -AllMatches -ErrorAction SilentlyContinue
    foreach ($m in $matchesHttp) {
        if ($m.Line -notmatch "localhost" -and $m.Line -notmatch "schemas\.xml") {
            Add-Finding "SEC-03" "Insecure Protocols" $file.FullName $m.LineNumber $m.Line "Insecure connection protocol used." "Medium" "Low"
        }
    }
}

# Format and write JSON output
$outputObj = @{ security = $findings }
$outputJson = $outputObj | ConvertTo-Json -Depth 5
[System.IO.File]::WriteAllText($OutputFile, $outputJson)

Write-Host "[INFO] Security audit complete. Findings written to: $OutputFile"
Write-Host "Total findings: $($findings.Count)"
