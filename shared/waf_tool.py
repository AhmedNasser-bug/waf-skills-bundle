import os
import sys
import json
import re
import argparse
from pathlib import Path

# Pillar definitions
PILLARS = [
    "operational_excellence",
    "security",
    "reliability",
    "performance_efficiency",
    "cost_optimization"
]

# Simple rule definitions for regex scanning
RULES = {
    "security": [
        {
            "id": "SEC-01",
            "name": "Hardcoded Secrets",
            "pattern": r"(?i)(password|passwd|api_key|apikey|secret|client_secret|private_key)\s*[:=]\s*['\"][a-zA-Z0-9_\-\+\/]{8,}['\"]",
            "description": "Potential hardcoded credentials, secret keys, or api tokens detected.",
            "impact": "High",
            "effort": "Low"
        },
        {
            "id": "SEC-02",
            "name": "SQL Injection Risk",
            "pattern": r"(?i)(execute|query|run)\(\s*f['\"].*\{.*\}|['\"].*['\"]\s*\+\s*\w+",
            "description": "Raw string formatting/concatenation detected in SQL or database execution query.",
            "impact": "High",
            "effort": "Medium"
        },
        {
            "id": "SEC-03",
            "name": "Insecure Protocols",
            "pattern": r"(?i)(http://|ftp://)",
            "description": "Insecure protocol (HTTP/FTP) used instead of HTTPS/SFTP.",
            "impact": "Medium",
            "effort": "Low"
        }
    ],
    "reliability": [
        {
            "id": "REL-01",
            "name": "Missing Timeout",
            "pattern": r"(?i)(requests\.(get|post|put|delete|patch)\([^)]*\))",
            "description": "Network request detected which may lack an explicit timeout argument.",
            "impact": "High",
            "effort": "Low",
            "exclude_subpattern": r"timeout\s*="
        },
        {
            "id": "REL-02",
            "name": "Bare Except Clause",
            "pattern": r"except\s*:\s*pass|except\s+Exception\s*:\s*pass",
            "description": "Silent error suppression (bare except: pass) can mask critical failures.",
            "impact": "Medium",
            "effort": "Low"
        },
        {
            "id": "REL-03",
            "name": "Uncapped Retry Loop",
            "pattern": r"while\s+True:\s*try:",
            "description": "Infinite loop without circuit-breakers or try limits could cause resource exhaustion.",
            "impact": "High",
            "effort": "Medium"
        }
    ],
    "operational_excellence": [
        {
            "id": "OPS-01",
            "name": "Console Log / Print debugging",
            "pattern": r"(?│\.)console\.log\(|print\(",
            "description": "Use of raw stdout print or console.log instead of a structured logger.",
            "impact": "Low",
            "effort": "Low"
        },
        {
            "id": "OPS-02",
            "name": "Missing Environment Validation",
            "pattern": r"os\.environ\.get\(|process\.env\.",
            "description": "Environment variables accessed without default fallbacks or structure checks.",
            "impact": "Medium",
            "effort": "Low"
        }
    ],
    "performance_efficiency": [
        {
            "id": "PERF-01",
            "name": "Nested Monolithic Loops",
            "pattern": r"for\s+\w+\s+in\s+.*:\s*\n\s+for\s+\w+\s+in\s+.*:\s*\n\s+for\s+\w+",
            "description": "Triple nested loops detected, which can scale quadratically or worse (O(N^3)).",
            "impact": "High",
            "effort": "Medium"
        },
        {
            "id": "PERF-02",
            "name": "Synchronous File operations in Async code",
            "pattern": r"async\s+def\s+.*:\s*\n(?:.*\n)*\s+open\(|read\(|write\(",
            "description": "Blocking synchronous file operations inside an async function.",
            "impact": "Medium",
            "effort": "Medium"
        }
    ],
    "cost_optimization": [
        {
            "id": "COST-01",
            "name": "Aggressive Polling Loop",
            "pattern": r"setInterval\([^,]+,\s*(?:[1-9][0-9]{0,2}|[1-4][0-9]{3})\)",
            "description": "Fast interval/polling timers (<5000ms) consume unnecessary CPU cycles and bandwidth.",
            "impact": "Medium",
            "effort": "Low"
        },
        {
            "id": "COST-02",
            "name": "Missing Storage Lifecycle / TTL",
            "pattern": r"(?i)(expireAt|ttl|expirationDays)",
            "description": "No document expiration or lifecycle configurations found in database models or storage configs.",
            "impact": "Medium",
            "effort": "Medium",
            "negate": True
        }
    ]
}

def scan_file(file_path, pillar):
    findings = []
    if pillar not in RULES:
        return findings
        
    try:
        content = Path(file_path).read_text(encoding="utf-8", errors="ignore")
    except Exception:
        return findings
        
    lines = content.splitlines()
    
    for rule in RULES[pillar]:
        negate = rule.get("negate", False)
        pattern = rule["pattern"]
        exclude_subpattern = rule.get("exclude_subpattern")
        
        if negate:
            # Check if pattern is ABSENT from the entire file
            if not re.search(pattern, content):
                findings.append({
                    "id": rule["id"],
                    "name": rule["name"],
                    "file": str(file_path),
                    "line": 0,
                    "snippet": "N/A (Rule negation: element missing)",
                    "description": rule["description"],
                    "impact": rule["impact"],
                    "effort": rule["effort"]
                })
        else:
            # Check for regular pattern matches
            for idx, line in enumerate(lines, start=1):
                try:
                    if re.search(pattern, line):
                        # Check exclusions
                        if exclude_subpattern and re.search(exclude_subpattern, line):
                            continue
                        findings.append({
                            "id": rule["id"],
                            "name": rule["name"],
                            "file": str(file_path),
                            "line": idx,
                            "snippet": line.strip()[:150],
                            "description": rule["description"],
                            "impact": rule["impact"],
                            "effort": rule["effort"]
                        })
                except Exception:
                    pass
    return findings

def audit_directory(root_path, pillar=None, exclude_dirs=None):
    if exclude_dirs is None:
        exclude_dirs = [".git", "node_modules", "venv", ".venv", "__pycache__", "build", "dist", ".pytest_cache", "jules", ".next", ".vercel"]
        
    root = Path(root_path)
    findings = {}
    
    target_pillars = [pillar] if pillar else PILLARS
    for p in target_pillars:
        findings[p] = []
        
    # Walk directory
    for dirpath, dirnames, filenames in os.walk(root):
        # Skip excluded directories
        dirnames[:] = [d for d in dirnames if d not in exclude_dirs]
        
        for f in filenames:
            file_ext = Path(f).suffix.lower()
            # Scan only code files
            if file_ext not in [".py", ".js", ".ts", ".jsx", ".tsx", ".cs", ".go", ".json", ".yml", ".yaml"]:
                continue
                
            file_path = Path(dirpath) / f
            for p in target_pillars:
                file_findings = scan_file(file_path, p)
                findings[p].extend(file_findings)
                
    return findings

def calculate_score(finding):
    impact = finding["impact"]
    effort = finding["effort"]
    
    # Risk/Impact score calculation
    # Impact: High (3), Medium (2), Low (1)
    # Effort: Low (3), Medium (2), High (1)
    impact_weight = {"High": 3, "Medium": 2, "Low": 1}
    effort_weight = {"Low": 3, "Medium": 2, "High": 1}
    
    val_impact = impact_weight.get(impact, 1)
    val_effort = effort_weight.get(effort, 1)
    
    # Priority score is a combination of High Impact and Low Effort
    return (val_impact * 2) + val_effort

def main():
    parser = argparse.ArgumentParser(description="WAF Auditing and Scoring Engine CLI helper")
    parser.add_argument("command", choices=["audit", "score", "report"])
    parser.add_argument("--workspace", default=".", help="Target workspace path")
    parser.add_argument("--pillar", choices=PILLARS, help="Specific WAF pillar to run")
    parser.add_argument("--input-json", help="Input audit findings JSON file path")
    parser.add_argument("--output", help="Output destination file path")
    
    args = parser.parse_args()
    workspace = Path(args.workspace).resolve()
    
    if args.command == "audit":
        findings = audit_directory(workspace, pillar=args.pillar)
        output_data = json.dumps(findings, indent=2)
        if args.output:
            Path(args.output).write_text(output_data, encoding="utf-8")
            print(f"Success: Audit report written to {args.output}")
        else:
            print(output_data)
            
    elif args.command == "score":
        if not args.input_json:
            print("Error: --input-json is required for scoring", file=sys.stderr)
            sys.exit(1)
            
        try:
            data = json.loads(Path(args.input_json).read_text(encoding="utf-8"))
        except Exception as e:
            print(f"Error loading input JSON: {e}", file=sys.stderr)
            sys.exit(1)
            
        flat_findings = []
        for p, p_findings in data.items():
            for f in p_findings:
                f["pillar"] = p
                f["score"] = calculate_score(f)
                flat_findings.append(f)
                
        # Sort by score desc
        flat_findings.sort(key=lambda x: x["score"], reverse=True)
        
        output_data = json.dumps(flat_findings, indent=2)
        if args.output:
            Path(args.output).write_text(output_data, encoding="utf-8")
            print(f"Success: Scored findings written to {args.output}")
        else:
            print(output_data)
            
    elif args.command == "report":
        if not args.input_json:
            print("Error: --input-json is required for report generation", file=sys.stderr)
            sys.exit(1)
            
        try:
            data = json.loads(Path(args.input_json).read_text(encoding="utf-8"))
        except Exception as e:
            print(f"Error loading input JSON: {e}", file=sys.stderr)
            sys.exit(1)
            
        # Compile a markdown report
        md = []
        md.append("# Well-Architected Framework (WAF) Overhaul Audit & Roadmap\n")
        md.append(f"**Target Workspace:** `{workspace}`\n")
        
        # Summary table
        md.append("## Executive Summary\n")
        md.append("| Pillar | Findings Count | Status |")
        md.append("| :--- | :---: | :--- |")
        for p in PILLARS:
            cnt = len(data.get(p, []))
            status = "⚠️ Needs Improvement" if cnt > 0 else "✅ Compliant"
            md.append(f"| {p.replace('_', ' ').title()} | {cnt} | {status} |")
        md.append("\n---\n")
        
        # Priorities and Roadmap
        md.append("## Prioritized Remediation Roadmap\n")
        md.append("The following WAF improvements are ranked based on **Impact vs. Effort** (High Impact + Low Effort = High Priority):\n")
        
        flat_findings = []
        for p, p_findings in data.items():
            for f in p_findings:
                f["pillar"] = p
                f["score"] = calculate_score(f)
                flat_findings.append(f)
        flat_findings.sort(key=lambda x: x["score"], reverse=True)
        
        if not flat_findings:
            md.append("No WAF violations or optimization candidates detected! Excellent job.\n")
        else:
            md.append("| Priority | Pillar | Rule | Target File | Impact | Effort | Score |")
            md.append("| :---: | :--- | :--- | :--- | :---: | :---: | :---: |")
            for idx, f in enumerate(flat_findings, start=1):
                file_rel = os.path.relpath(f["file"], workspace)
                md.append(f"| #{idx} | {f['pillar'].replace('_', ' ').title()} | {f['name']} | `{file_rel}:{f['line']}` | {f['impact']} | {f['effort']} | {f['score']} |")
            
            md.append("\n### Detailed Findings\n")
            for idx, f in enumerate(flat_findings, start=1):
                file_rel = os.path.relpath(f["file"], workspace)
                md.append(f"#### #{idx}. [{f['pillar'].replace('_', ' ').title()}] {f['name']}")
                md.append(f"- **File:** `{file_rel}:{f['line']}`")
                md.append(f"- **Description:** {f['description']}")
                md.append(f"- **Impact:** `{f['impact']}` | **Effort:** `{f['effort']}`")
                md.append(f"- **Snippet:**\n```\n{f['snippet']}\n```\n")
                
        report_content = "\n".join(md)
        if args.output:
            Path(args.output).write_text(report_content, encoding="utf-8")
            print(f"Success: Roadmap report generated and written to {args.output}")
        else:
            print(report_content)

if __name__ == "__main__":
    main()
