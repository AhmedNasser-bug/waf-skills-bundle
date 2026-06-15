#!/bin/bash
# WAF Security Audit Script

WORKSPACE="${1:-.}"
OUTPUT_FILE="${2:-sec_findings.json}"
echo "[INFO] Running WAF Security Audit on workspace: $WORKSPACE"

# Ensure output directory exists
mkdir -p "$(dirname "$OUTPUT_FILE")"

# Define Security Regexes
SECRET_PATTERN="(?i)(password|passwd|api_key|apikey|secret|client_secret|private_key)\s*[:=]\s*['\"][a-zA-Z0-9_\-\+\/]{8,}['\"]"
SQLI_PATTERN="(?i)(execute|query|run)\(\s*f['\"].*\{.*\}|['\"].*['\"]\s*\+\s*\w+"
HTTP_PATTERN="(?i)(http://|ftp://)"

FINDINGS="[]"

add_finding() {
    local id="$1"
    local name="$2"
    local file="$3"
    local line="$4"
    local snippet="$5"
    local desc="$6"
    local impact="$7"
    local effort="$8"
    
    # Escape quotes for JSON
    snippet=$(echo "$snippet" | sed 's/"/\\"/g' | sed 's/\\/\\\\/g')
    desc=$(echo "$desc" | sed 's/"/\\"/g')
    
    local new_item="{\"id\":\"$id\",\"name\":\"$name\",\"file\":\"$file\",\"line\":$line,\"snippet\":\"$snippet\",\"description\":\"$desc\",\"impact\":\"$impact\",\"effort\":\"$effort\"}"
    if [ "$FINDINGS" == "[]" ]; then
        FINDINGS="[$new_item]"
    else
        FINDINGS="${FINDINGS%]},$new_item]"
    fi
}

# 1. Try to use Semble
if command -v semble &> /dev/null; then
    echo "[INFO] Semble search tool detected. Performing optimized search..."
    
    # Search Secrets
    RESULTS=$(semble search "password secret key api" "$WORKSPACE" --top-k 20 --content code 2>/dev/null)
    while IFS= read -r line; do
        if [[ $line =~ (.*):([0-9]+):(.*) ]]; then
            file_path="${BASH_REMATCH[1]}"
            line_num="${BASH_REMATCH[2]}"
            snippet="${BASH_REMATCH[3]}"
            if [[ $snippet =~ $SECRET_PATTERN ]]; then
                add_finding "SEC-01" "Hardcoded Secrets" "$file_path" "$line_num" "$snippet" "Potential hardcoded credential or key detected via Semble." "High" "Low"
            fi
        fi
    done <<< "$RESULTS"

    # Search SQL Injection
    RESULTS=$(semble search "execute query database sql f-string" "$WORKSPACE" --top-k 20 --content code 2>/dev/null)
    while IFS= read -r line; do
        if [[ $line =~ (.*):([0-9]+):(.*) ]]; then
            file_path="${BASH_REMATCH[1]}"
            line_num="${BASH_REMATCH[2]}"
            snippet="${BASH_REMATCH[3]}"
            if [[ $snippet =~ $SQLI_PATTERN ]]; then
                add_finding "SEC-02" "SQL Injection Risk" "$file_path" "$line_num" "$snippet" "Dynamic database query concatenation detected." "High" "Medium"
            fi
        fi
    done <<< "$RESULTS"

else
    # 2. Fallback to standard grep
    echo "[INFO] Semble not found. Falling back to native grep..."
    
    # Scan Secrets
    while read -r match; do
        file_path=$(echo "$match" | cut -d: -f1)
        line_num=$(echo "$match" | cut -d: -f2)
        snippet=$(echo "$match" | cut -d: -f3-)
        add_finding "SEC-01" "Hardcoded Secrets" "$file_path" "$line_num" "$snippet" "Hardcoded secret pattern match." "High" "Low"
    done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$SECRET_PATTERN" "$WORKSPACE" 2>/dev/null)

    # Scan SQL Injection
    while read -r match; do
        file_path=$(echo "$match" | cut -d: -f1)
        line_num=$(echo "$match" | cut -d: -f2)
        snippet=$(echo "$match" | cut -d: -f3-)
        add_finding "SEC-02" "SQL Injection Risk" "$file_path" "$line_num" "$snippet" "Dynamic SQL execution pattern match." "High" "Medium"
    done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$SQLI_PATTERN" "$WORKSPACE" 2>/dev/null)
fi

# Scan Insecure Protocols (always standard grep for speed/accuracy)
while read -r match; do
    file_path=$(echo "$match" | cut -d: -f1)
    line_num=$(echo "$match" | cut -d: -f2)
    snippet=$(echo "$match" | cut -d: -f3-)
    # Filter out common false positives like http://localhost or http://schemas
    if [[ ! "$snippet" =~ localhost ]] && [[ ! "$snippet" =~ schemas\.xml ]]; then
        add_finding "SEC-03" "Insecure Protocols" "$file_path" "$line_num" "$snippet" "Insecure connection protocol used." "Medium" "Low"
    fi
done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$HTTP_PATTERN" "$WORKSPACE" 2>/dev/null)

# Format the final JSON output
FINAL_OUTPUT="{\"security\": $FINDINGS}"
echo "$FINAL_OUTPUT" > "$OUTPUT_FILE"
echo "[INFO] Security audit complete. Findings written to: $OUTPUT_FILE"
echo "Total findings: $(echo "$FINDINGS" | grep -o '{"id"' | wc -l)"
