---
name: waf-cost-optimization
description: >-
  Audits, maintains, and refactors codebases to align with the WAF Cost Optimization pillar, focusing on resource scaling, avoiding polling waste, storage lifecycle, and serverless compute efficiency.
---

# WAF Cost Optimization Skill

## Overview
This skill implements the Cost Optimization (CO) pillar of the Well-Architected Framework (WAF), integrating checklists from the WAF Knowledge Base. It enables agents to audit resource allocation config parameters, database retention lifecycles, and polling loops to reduce unnecessary spending.

## Dependencies
- [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md)
- [WAF Cost Optimization Reference Guide](../../docs/waf/pillars/cost_optimization.md)

## WAF Knowledge Base Integration

### Actionable Checklists (CO-01 - CO-10)
Based on WAF standards, every workload must comply with:
*   **Cost Modeling (CO:01):** Establish cost models and budget alerts at subscription/group levels.
*   **Idle Resource Detection (CO:03):** Identify and shutdown underutilized compute layers (e.g. VMs with <5% CPU).
*   **Data Lifecycle Retention (CO:07):** Ensure obsolete logs and databases are automatically tiered or deleted.
*   **Aggressive Polling Reduction:** Replace short loop polling (`setInterval`) with asynchronous event handlers.
*   **Autoscaling Database Limits (CO:10):** Enforce lower scale and limits on active databases.

For details, refer to the full [WAF Cost Optimization Doc](../../docs/waf/pillars/cost_optimization.md) and [WAF Coding Principles](../../docs/waf/coding_principles.md).

## Quick Start
Run a cost audit using native script hooks:
*   **Bash (Linux/macOS):**
    ```bash
    ./bin/audit.sh ../../my-project findings.json
    ```
*   **PowerShell (Windows):**
    ```powershell
    .\bin\audit.ps1 -Workspace ../../my-project -OutputFile findings.json
    ```

## Utility Scripts
*   `bin/audit.sh`: Bash audit script scanning for fast interval loops and missing TTL variables.
*   `bin/audit.ps1`: PowerShell audit script utilizing `Select-String` or `semble`.

## Workflow

### 1. Verification Mode (`--mode audit`)
1. Run `./bin/audit.sh` (or `.\bin\audit.ps1`) to run the static scan.
2. Read the results from `cost_findings.json` using [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md).
3. Check for high-frequency client-side polling loops or storage models lacking a TTL expiry field.

### 2. Refactoring Mode (`--mode refactor`)
1. Adjust interval timers in polling hooks (e.g. increase timer to 60+ seconds or transition to push notifications).
2. Add expiration dates or collection index properties to MongoDB models or SQL tables.
3. Configure container scaling limits in infrastructure configurations.
4. Execute tests to verify operations.

## Common Mistakes
- **Constant Background Polling:** Leaving interval hooks running when a browser tab is out of focus, wasting server compute.
- **Accidental Archive Truncation:** Setting short lifecycle rules that delete records required for regulatory audit.
