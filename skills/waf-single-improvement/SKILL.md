---
name: waf-single-improvement
description: >-
  Orchestrates WAF pillar audits, ranks issues based on impact vs effort, and executes a single high-priority, non-destructive improvement to the codebase.
---

# WAF Single Improvement Skill

## Overview
This orchestrator skill automates WAF improvements in a highly controlled, single-change manner. It executes audits using all five WAF pillar skills, scores all identified issues, isolates the single best candidate (highest impact, lowest risk/effort), applies the refactoring change, and verifies that the system continues to work correctly.

## Dependencies
- [waf-operational-excellence](../waf-operational-excellence/SKILL.md)
- [waf-security](../waf-security/SKILL.md)
- [waf-reliability](../waf-reliability/SKILL.md)
- [waf-performance-efficiency](../waf-performance-efficiency/SKILL.md)
- [waf-cost-optimization](../waf-cost-optimization/SKILL.md)

## Quick Start
Find and isolate the top WAF improvement target:
*   **Bash (Linux/macOS):**
    ```bash
    ./bin/run.sh ../../my-project
    ```
*   **PowerShell (Windows):**
    ```powershell
    .\bin\run.ps1 -Workspace ../../my-project
    ```

## Utility Scripts
*   `bin/run.sh`: Bash script automating scans, scoring, and outputting the top target.
*   `bin/run.ps1`: PowerShell script doing the same.

## Workflow

### 1. Audit and Score
1. Execute the comprehensive static audit across all 5 pillars using the local shell script:
   `./bin/run.sh <workspace_path>`
2. Read the console output to view the top candidate detected.

### 2. Candidate Selection
1. Review the details (Pillar, Rule, File, Line) of the isolated candidate.
2. If no candidate is found, report that the codebase is fully compliant across all checks.

### 3. Execution & Refactoring
1. Invoke the specific WAF pillar skill corresponding to the selected issue (e.g. `waf-security` for security findings).
2. Apply the refactoring guidelines for that rule (e.g., parameterizing a query, adding retry logic) using [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md) to edit the targeted file and line.

### 4. Verification
1. Run local test suites (e.g., `pytest`, `npm test`) to ensure the refactored code has zero regressions.
2. If tests pass, record the completed task details and log the success. If tests fail, roll back the changes immediately to preserve codebase integrity.

## Common Mistakes
- **Applying Multiple Changes:** Trying to fix multiple issues at once. This defeats the "single improvement" principle and makes debugging regressions difficult.
- **Skipping Verification:** Committing a refactored candidate without running the test suite, potentially introducing syntax or runtime errors.
