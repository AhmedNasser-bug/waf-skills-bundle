---
name: waf-operational-excellence
description: >-
  Audits, maintains, and refactors codebases to align with the WAF Operational Excellence pillar, focusing on logging, health checks, safe deployments, and CI/CD pipelines.
---

# WAF Operational Excellence Skill

## Overview
This skill implements the Operational Excellence (OE) pillar of the Well-Architected Framework (WAF), integrating guidelines from the WAF Knowledge Base. It enables agents to audit codebases for operational hygiene (telemetry, environment configuration verification, health endpoints) and apply refactoring fixes.

## Dependencies
- [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md)
- [WAF Operational Excellence Reference Guide](../../docs/waf/pillars/operational_excellence.md)

## WAF Knowledge Base Integration

### Actionable Checklists (OE-01 - OE-11)
Based on WAF standards, every workload must comply with:
*   **Infrastructure-as-Code (OE:01):** Deploy all resources using templates; prohibit manual edits.
*   **Rollback Automation (OE:05):** Configure pipelines to automatically halt and roll back if key health indicators fail.
*   **Health Modeling (OE:06):** Maintain check endpoints (`/health`) that query databases and internal sockets.
*   **Structured Telemetry (OE:09):** Write logs using structured JSON formats instead of raw print/console messages.
*   **Telemetry Isolation (OE:10):** Mask keys and secrets prior to logging.

For details, refer to the full [WAF Operational Excellence Doc](../../docs/waf/pillars/operational_excellence.md) and [WAF Coding Principles](../../docs/waf/coding_principles.md).

## Quick Start
Run an operational excellence audit using native script hooks:
*   **Bash (Linux/macOS):**
    ```bash
    ./bin/audit.sh ../../my-project findings.json
    ```
*   **PowerShell (Windows):**
    ```powershell
    .\bin\audit.ps1 -Workspace ../../my-project -OutputFile findings.json
    ```

## Utility Scripts
*   `bin/audit.sh`: Bash audit script using `semble` or `grep` to scan for direct console logging and raw env checks.
*   `bin/audit.ps1`: PowerShell audit script utilizing `Select-String` or `semble`.

## Workflow

### 1. Verification Mode (`--mode audit`)
1. Run `./bin/audit.sh` (or `.\bin\audit.ps1`) to run the static scan.
2. Read `oe_findings.json` using [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md).
3. Document print statement usage and missing environment load schemas.

### 2. Refactoring Mode (`--mode refactor`)
1. Replace console prints and basic logs with a structured logging module.
2. Wrap config fetches in schema validation models (e.g. `pydantic`, `dotenv`).
3. Add health endpoints if missing.
4. Execute tests to ensure code is operationally sound.

## Common Mistakes
- **Print Statements in Production:** Leaving debugging raw print/console calls in codebase files.
- **Unverified Configurations:** Loading config parameters at runtime without verifying their structure or presence.
