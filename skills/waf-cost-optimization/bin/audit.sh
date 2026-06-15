#!/bin/bash
# WAF Cost Optimization Audit Script

WORKSPACE="${1:-.}"
OUTPUT_FILE="${2:-cost_findings.json}"
echo "[INFO] Running WAF Cost Optimization Audit on workspace: $WORKSPACE"

mkdir -p "$(dirname "$OUTPUT_FILE")"

# Define Cost Regexes
POLLING_PATTERN="setInterval\([^,]+,\s*(?:[1-9][0-9]{0,2}|[1-4][0-9]{3})\)"
TTL_PATTERN="(expireAt|ttl|expirationDays)"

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
    
    # Polling loops
    RESULTS=$(semble search "setInterval polling loop timer refresh interval" "$WORKSPACE" --top-k 20 --content code 2>/dev/null)
    while IFS= read -r line; do
        if [[ $line =~ (.*):([0-9]+):(.*) ]]; then
            file_path="${BASH_REMATCH[1]}"
            line_num="${BASH_REMATCH[2]}"
            snippet="${BASH_REMATCH[3]}"
            if [[ $snippet =~ $POLLING_PATTERN ]]; then
                add_finding "COST-01" "Aggressive Polling Loop" "$file_path" "$line_num" "$snippet" "Very fast client polling interval detected. Convert to webhooks/WebSockets." "Medium" "Low"
            fi
        fi
    done <<< "$RESULTS"

else
    # 2. Fallback to standard grep
    echo "[INFO] Semble not found. Falling back to native grep..."
    
    # Scan polling
    while read -r match; do
        file_path=$(echo "$match" | cut -d: -f1)
        line_num=$(echo "$match" | cut -d: -f2)
        snippet=$(echo "$match" | cut -d: -f3-)
        add_finding "COST-01" "Aggressive Polling Loop" "$file_path" "$line_num" "$snippet" "Fast polling interval match." "Medium" "Low"
    done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$POLLING_PATTERN" "$WORKSPACE" 2>/dev/null)
fi

# Scan TTL / Expiration absence (scans DB models/config files for TTL definitions)
# We find files containing database definitions or schemas, and check if TTL/expiration variables are missing
while read -r file_path; do
    content=$(cat "$file_path" 2>/dev/null)
    if [[ ! "$content" =~ $TTL_PATTERN ]]; then
        add_finding "COST-02" "Missing Storage Lifecycle / TTL" "$file_path" "0" "N/A (Rule negation)" "No data retention or document expiration setup found." "Medium" "Medium"
    fi
done < <(find "$WORKSPACE" -type f \( -name "*model*" -o -name "*schema*" -o -name "*config*" \) ! -path '*/.*' ! -path '*node_modules*' ! -path '*venv*' ! -path '*jules*' 2>/dev/null)

FINAL_OUTPUT="{\"cost_optimization\": $FINDINGS}"
echo "$FINAL_OUTPUT" > "$OUTPUT_FILE"
echo "[INFO] Cost Optimization audit complete. Findings written to: $OUTPUT_FILE"
echo "Total findings: $(echo "$FINDINGS" | grep -o '{"id"' | wc -l)"
