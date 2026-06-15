#!/bin/bash
# WAF Operational Excellence Audit Script

WORKSPACE="${1:-.}"
OUTPUT_FILE="${2:-oe_findings.json}"
echo "[INFO] Running WAF Operational Excellence Audit on workspace: $WORKSPACE"

mkdir -p "$(dirname "$OUTPUT_FILE")"

# Define OE Regexes
CONSOLE_PATTERN="(?<!\.)console\.log\(|print\("
ENV_PATTERN="os\.environ\.get\(|process\.env\."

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
    
    # Console.log / Print
    RESULTS=$(semble search "console.log print debug" "$WORKSPACE" --top-k 20 --content code 2>/dev/null)
    while IFS= read -r line; do
        if [[ $line =~ (.*):([0-9]+):(.*) ]]; then
            file_path="${BASH_REMATCH[1]}"
            line_num="${BASH_REMATCH[2]}"
            snippet="${BASH_REMATCH[3]}"
            if [[ $snippet =~ $CONSOLE_PATTERN ]]; then
                add_finding "OPS-01" "Console Log / Print debugging" "$file_path" "$line_num" "$snippet" "Print or console.log statement found, use proper logging utility." "Low" "Low"
            fi
        fi
    done <<< "$RESULTS"

    # Environment
    RESULTS=$(semble search "env process.env os.environ" "$WORKSPACE" --top-k 20 --content code 2>/dev/null)
    while IFS= read -r line; do
        if [[ $line =~ (.*):([0-9]+):(.*) ]]; then
            file_path="${BASH_REMATCH[1]}"
            line_num="${BASH_REMATCH[2]}"
            snippet="${BASH_REMATCH[3]}"
            if [[ $snippet =~ $ENV_PATTERN ]]; then
                add_finding "OPS-02" "Missing Environment Validation" "$file_path" "$line_num" "$snippet" "Environment variables fetched without explicit check or structure." "Medium" "Low"
            fi
        fi
    done <<< "$RESULTS"
else
    # 2. Fallback to standard grep
    echo "[INFO] Semble not found. Falling back to native grep..."
    
    # Scan Console / Print
    while read -r match; do
        file_path=$(echo "$match" | cut -d: -f1)
        line_num=$(echo "$match" | cut -d: -f2)
        snippet=$(echo "$match" | cut -d: -f3-)
        add_finding "OPS-01" "Console Log / Print debugging" "$file_path" "$line_num" "$snippet" "Print/debugging statement in source file." "Low" "Low"
    done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$CONSOLE_PATTERN" "$WORKSPACE" 2>/dev/null)

    # Scan Environment
    while read -r match; do
        file_path=$(echo "$match" | cut -d: -f1)
        line_num=$(echo "$match" | cut -d: -f2)
        snippet=$(echo "$match" | cut -d: -f3-)
        add_finding "OPS-02" "Missing Environment Validation" "$file_path" "$line_num" "$snippet" "Direct environment variables fetch without schema or validation." "Medium" "Low"
    done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$ENV_PATTERN" "$WORKSPACE" 2>/dev/null)
fi

FINAL_OUTPUT="{\"operational_excellence\": $FINDINGS}"
echo "$FINAL_OUTPUT" > "$OUTPUT_FILE"
echo "[INFO] Operational Excellence audit complete. Findings written to: $OUTPUT_FILE"
echo "Total findings: $(echo "$FINDINGS" | grep -o '{"id"' | wc -l)"
