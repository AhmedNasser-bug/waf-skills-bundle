---
name: waf-overhaul-audit
description: >-
  Orchestrates WAF pillar audits, aggregates findings, and generates a consolidated WAF Overhaul Audit and Prioritized Remediation Roadmap document without modifying any source code.
---

# WAF Overhaul Audit & Roadmap Skill

## Overview
This orchestrator skill performs a non-destructive audit of a repository across all five WAF pillars. It aggregates all static violations, scores them based on effort vs. impact, and generates a prioritized remediation roadmap markdown document for developers to follow.

## Dependencies
- [waf-operational-excellence](../waf-operational-excellence/SKILL.md)
- [waf-security](../waf-security/SKILL.md)
- [waf-reliability](../waf-reliability/SKILL.md)
- [waf-performance-efficiency](../waf-performance-efficiency/SKILL.md)
- [waf-cost-optimization](../waf-cost-optimization/SKILL.md)
- [WAF Reference Knowledge Base](../../docs/waf/)

## Quick Start
Generate an overhaul audit and roadmap report:
*   **Bash (Linux/macOS):**
    ```bash
    ./bin/run.sh ../../my-project docs/WAF_ROADMAP.md
    ```
*   **PowerShell (Windows):**
    ```powershell
    .\bin\run.ps1 -Workspace ../../my-project -OutputReport docs/WAF_ROADMAP.md
    ```

## Utility Scripts
*   `bin/run.sh`: Bash script automating scans, scoring, and outputting compiled Markdown roadmap reports.
*   `bin/run.ps1`: PowerShell script doing the same.

## Workflow

### 1. Perform Multi-Pillar Scans
1. Run the static audit across all 5 WAF pillars to gather all raw issues:
   `./bin/run.sh <workspace_path> <output_report_path>`
2. Validate that the console output shows successful execution.

### 2. Generate Consolidated Report
1. Verify that the output report was successfully compiled and contains the following sections:
   - **Executive Summary:** Table listing the number of violations found in each of the 5 WAF pillars.
   - **Roadmap Grid:** Ranked list of findings ordered by effort vs. impact score.
   - **Detailed Logs:** File paths, line numbers, and exact code snippets for every found violation.

### 3. Documentation Review
1. Review the generated document and share it with the team.
2. The audit is non-destructive; no codebase files are modified.

## Common Mistakes
- **Modifying Files:** Accidentally executing refactoring routines. This skill is strictly read-only and must only generate documentation.
- **Paths formatting:** Writing absolute local paths into the roadmap, which prevents the report from being useful to other team members on different machines. The helper script handles this by converting paths to workspace-relative routes.
