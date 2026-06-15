#!/bin/bash
# WAF Overhaul Audit Runner

WORKSPACE="${1:-.}"
OUTPUT_REPORT="${2:-WAF_OVERHAUL_ROADMAP.md}"
echo "[INFO] Running WAF Overhaul Audit on: $WORKSPACE"

# Resolve path to waf_tool.py
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WAF_TOOL="$SCRIPT_DIR/../../../shared/waf_tool.py"

if [ ! -f "$WAF_TOOL" ]; then
    echo "[ERROR] Shared waf_tool.py not found at $WAF_TOOL"
    exit 1
fi

RAW_OUT="raw_findings_temp.json"

# Step 1: Run comprehensive audit
echo "[INFO] Scanning workspace..."
python "$WAF_TOOL" audit --workspace "$WORKSPACE" --output "$RAW_OUT"

# Step 2: Compile report
echo "[INFO] Generating compiled Markdown report..."
python "$WAF_TOOL" report --input-json "$RAW_OUT" --output "$OUTPUT_REPORT"

# Clean up temp files
rm -f "$RAW_OUT"

echo "[SUCCESS] Overhaul Audit complete! Report generated at: $OUTPUT_REPORT"
exit 0
