#!/bin/bash
# WAF Single Improvement Runner

WORKSPACE="${1:-.}"
echo "[INFO] Running WAF Single Improvement analysis on: $WORKSPACE"

# Resolve path to waf_tool.py
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WAF_TOOL="$SCRIPT_DIR/../../../shared/waf_tool.py"

if [ ! -f "$WAF_TOOL" ]; then
    echo "[ERROR] Shared waf_tool.py not found at $WAF_TOOL"
    exit 1
fi

RAW_OUT="raw_findings_temp.json"
SCORED_OUT="scored_findings_temp.json"

# Step 1: Run comprehensive audit
echo "[INFO] Scanning workspace..."
python "$WAF_TOOL" audit --workspace "$WORKSPACE" --output "$RAW_OUT"

# Step 2: Score findings
echo "[INFO] Scoring and ranking violations..."
python "$WAF_TOOL" score --input-json "$RAW_OUT" --output "$SCORED_OUT"

# Step 3: Print top candidate
TOP_CANDIDATE=$(python -c "
import json
try:
    data = json.load(open('$SCORED_OUT', encoding='utf-8'))
    if data:
        print(f\"CANDIDATE_FOUND:{data[0]['pillar']}:{data[0]['file']}:{data[0]['line']}:{data[0]['name']}\")
    else:
        print(\"NO_CANDIDATE\")
except Exception as e:
    print(f\"ERROR:{e}\")
")

# Clean up temp files
rm -f "$RAW_OUT" "$SCORED_OUT"

if [[ "$TOP_CANDIDATE" == CANDIDATE_FOUND:* ]]; then
    IFS=':' read -r tag pillar file line name <<< "$TOP_CANDIDATE"
    echo "================================================================="
    echo "🔥 TOP HIGH-PRIORITY WAF IMPROVEMENT CANDIDATE DETECTED:"
    echo "  - Pillar:      $pillar"
    echo "  - Rule:        $name"
    echo "  - File:        $file:$line"
    echo "================================================================="
    echo "[SUCCESS] High priority target isolated. Ready for --mode refactor."
    exit 0
elif [ "$TOP_CANDIDATE" == "NO_CANDIDATE" ]; then
    echo "[INFO] No WAF violations detected. Your repository is compliant!"
    exit 0
else
    echo "[ERROR] Failed to run candidate parsing: $TOP_CANDIDATE"
    exit 1
fi
