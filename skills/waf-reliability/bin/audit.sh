#!/bin/bash
# WAF Reliability Audit Script

WORKSPACE="${1:-.}"
OUTPUT_FILE="${2:-rel_findings.json}"
echo "[INFO] Running WAF Reliability Audit on workspace: $WORKSPACE"

mkdir -p "$(dirname "$OUTPUT_FILE")"

# Define Reliability Regexes
TIMEOUT_PATTERN="(?i)(requests\.(get|post|put|delete|patch)\([^)]*\))"
EXCEPT_PATTERN="except\s*:\s*pass|except\s+Exception\s*:\s*pass"
RETRY_PATTERN="while\s+True:\s*try:"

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
    
    # Search Timeouts
    RESULTS=$(semble search "requests fetch get post connection timeout" "$WORKSPACE" --top-k 20 --content code 2>/dev/null)
    while IFS= read -r line; do
        if [[ $line =~ (.*):([0-9]+):(.*) ]]; then
            file_path="${BASH_REMATCH[1]}"
            line_num="${BASH_REMATCH[2]}"
            snippet="${BASH_REMATCH[3]}"
            if [[ $snippet =~ $TIMEOUT_PATTERN ]] && [[ ! $snippet =~ "timeout" ]]; then
                add_finding "REL-01" "Missing Timeout" "$file_path" "$line_num" "$snippet" "Network call without explicit timeout configured." "High" "Low"
            fi
        fi
    done <<< "$RESULTS"

    # Search Bare Exceptions
    RESULTS=$(semble search "except pass try catch error handling" "$WORKSPACE" --top-k 20 --content code 2>/dev/null)
    while IFS= read -r line; do
        if [[ $line =~ (.*):([0-9]+):(.*) ]]; then
            file_path="${BASH_REMATCH[1]}"
            line_num="${BASH_REMATCH[2]}"
            snippet="${BASH_REMATCH[3]}"
            if [[ $snippet =~ $EXCEPT_PATTERN ]]; then
                add_finding "REL-02" "Bare Except Clause" "$file_path" "$line_num" "$snippet" "Silent exception silencing masks real bugs." "Medium" "Low"
            fi
        fi
    done <<< "$RESULTS"
else
    # 2. Fallback to standard grep
    echo "[INFO] Semble not found. Falling back to native grep..."
    
    # Scan Timeouts
    while read -r match; do
        file_path=$(echo "$match" | cut -d: -f1)
        line_num=$(echo "$match" | cut -d: -f2)
        snippet=$(echo "$match" | cut -d: -f3-)
        if [[ ! "$snippet" =~ "timeout" ]]; then
            add_finding "REL-01" "Missing Timeout" "$file_path" "$line_num" "$snippet" "Network call missing timeout attribute." "High" "Low"
        fi
    done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$TIMEOUT_PATTERN" "$WORKSPACE" 2>/dev/null)

    # Scan Bare Exceptions
    while read -r match; do
        file_path=$(echo "$match" | cut -d: -f1)
        line_num=$(echo "$match" | cut -d: -f2)
        snippet=$(echo "$match" | cut -d: -f3-)
        add_finding "REL-02" "Bare Except Clause" "$file_path" "$line_num" "$snippet" "Silencing exception via bare pass." "Medium" "Low"
    done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$EXCEPT_PATTERN" "$WORKSPACE" 2>/dev/null)
fi

# Scan Retry Loop (always grep for simplicity)
while read -r match; do
    file_path=$(echo "$match" | cut -d: -f1)
    line_num=$(echo "$match" | cut -d: -f2)
    snippet=$(echo "$match" | cut -d: -f3-)
    add_finding "REL-03" "Uncapped Retry Loop" "$file_path" "$line_num" "$snippet" "Infinite loop with no backoff limits." "High" "Medium"
done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$RETRY_PATTERN" "$WORKSPACE" 2>/dev/null)

FINAL_OUTPUT="{\"reliability\": $FINDINGS}"
echo "$FINAL_OUTPUT" > "$OUTPUT_FILE"
echo "[INFO] Reliability audit complete. Findings written to: $OUTPUT_FILE"
echo "Total findings: $(echo "$FINDINGS" | grep -o '{"id"' | wc -l)"
