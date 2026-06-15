#!/bin/bash
# WAF Performance Efficiency Audit Script

WORKSPACE="${1:-.}"
OUTPUT_FILE="${2:-perf_findings.json}"
echo "[INFO] Running WAF Performance Efficiency Audit on workspace: $WORKSPACE"

mkdir -p "$(dirname "$OUTPUT_FILE")"

# Define Performance Regexes
LOOP_PATTERN="for\s+\w+\s+in\s+.*:\s*\n\s+for\s+\w+\s+in\s+.*:\s*\n\s+for\s+\w+"
ASYNC_SYNC_PATTERN="async\s+def\s+.*:\s*\n(?:.*\n)*\s+open\(|read\(|write\("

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
    
    # Nested loops
    RESULTS=$(semble search "nested for loop list comprehension heavy execution" "$WORKSPACE" --top-k 20 --content code 2>/dev/null)
    while IFS= read -r line; do
        if [[ $line =~ (.*):([0-9]+):(.*) ]]; then
            file_path="${BASH_REMATCH[1]}"
            line_num="${BASH_REMATCH[2]}"
            snippet="${BASH_REMATCH[3]}"
            if [[ $snippet =~ $LOOP_PATTERN ]]; then
                add_finding "PERF-01" "Nested Monolithic Loops" "$file_path" "$line_num" "$snippet" "Nested loops detected which can scale exponentially. Optimize logic flow." "High" "Medium"
            fi
        fi
    done <<< "$RESULTS"

    # Async I/O Block
    RESULTS=$(semble search "async def wait write open read synchronous" "$WORKSPACE" --top-k 20 --content code 2>/dev/null)
    while IFS= read -r line; do
        if [[ $line =~ (.*):([0-9]+):(.*) ]]; then
            file_path="${BASH_REMATCH[1]}"
            line_num="${BASH_REMATCH[2]}"
            snippet="${BASH_REMATCH[3]}"
            if [[ $snippet =~ $ASYNC_SYNC_PATTERN ]]; then
                add_finding "PERF-02" "Synchronous File operations in Async code" "$file_path" "$line_num" "$snippet" "Blocking file system call inside async block halts execution event loop." "Medium" "Medium"
            fi
        fi
    done <<< "$RESULTS"
else
    # 2. Fallback to standard grep
    echo "[INFO] Semble not found. Falling back to native grep..."
    
    # Scan loops
    while read -r match; do
        file_path=$(echo "$match" | cut -d: -f1)
        line_num=$(echo "$match" | cut -d: -f2)
        snippet=$(echo "$match" | cut -d: -f3-)
        add_finding "PERF-01" "Nested Monolithic Loops" "$file_path" "$line_num" "$snippet" "High loop nesting complexity." "High" "Medium"
    done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$LOOP_PATTERN" "$WORKSPACE" 2>/dev/null)

    # Scan blocking async
    while read -r match; do
        file_path=$(echo "$match" | cut -d: -f1)
        line_num=$(echo "$match" | cut -d: -f2)
        snippet=$(echo "$match" | cut -d: -f3-)
        add_finding "PERF-02" "Synchronous File operations in Async code" "$file_path" "$line_num" "$snippet" "Blocking synchronous operations inside asynchronous method." "Medium" "Medium"
    done < <(grep -rnEI --exclude-dir={.git,node_modules,venv,.venv,jules} -P "$ASYNC_SYNC_PATTERN" "$WORKSPACE" 2>/dev/null)
fi

FINAL_OUTPUT="{\"performance_efficiency\": $FINDINGS}"
echo "$FINAL_OUTPUT" > "$OUTPUT_FILE"
echo "[INFO] Performance Efficiency audit complete. Findings written to: $OUTPUT_FILE"
echo "Total findings: $(echo "$FINDINGS" | grep -o '{"id"' | wc -l)"
