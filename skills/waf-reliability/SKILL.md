---
name: waf-reliability
description: >-
  Audits, maintains, and refactors codebases to align with the WAF Reliability pillar, focusing on transient fault retries, circuit breakers, timeouts, and connection failovers.
---

# WAF Reliability Skill

## Overview
This skill implements the Reliability (REL) pillar of the Well-Architected Framework (WAF), integrating checklists from the WAF Knowledge Base. It enables agents to audit codebase integrations for structural resiliency (timeouts, retry policies, exception handling) and apply self-healing corrections.

## Dependencies
- [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md)
- [WAF Reliability Reference Guide](../../docs/waf/pillars/reliability.md)

## WAF Knowledge Base Integration

### Actionable Checklists (REL-01 - REL-10)
Based on WAF standards, every workload must comply with:
*   **Availability Targets (RE:01):** Meet workload SLA requirements (e.g., redundancy and active routing).
*   **Transient Fault Retries (RE:06):** Configure exponential backoff retry cycles on remote calls.
*   **Circuit Breakers (RE:07):** Integrate circuit breakers to prevent cascading downstream failures.
*   **Handling Network Timeouts:** Ensure every external integration has explicit connect and read timeout parameters defined.

For details, refer to the full [WAF Reliability Doc](../../docs/waf/pillars/reliability.md) and [WAF Coding Principles](../../docs/waf/coding_principles.md).

## Quick Start
Run a reliability audit using native script hooks:
*   **Bash (Linux/macOS):**
    ```bash
    ./bin/audit.sh ../../my-project findings.json
    ```
*   **PowerShell (Windows):**
    ```powershell
    .\bin\audit.ps1 -Workspace ../../my-project -OutputFile findings.json
    ```

## Utility Scripts
*   `bin/audit.sh`: Bash audit script using `semble` or `grep` to scan for un-timeouted calls and bare exceptions.
*   `bin/audit.ps1`: PowerShell audit script utilizing `Select-String` or `semble`.

## Workflow

### 1. Verification Mode (`--mode audit`)
1. Run `./bin/audit.sh` (or `.\bin\audit.ps1`) to perform the static scan.
2. Read `rel_findings.json` using [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md).
3. Check for unconfigured timeouts or generic catch-all blocks.

### 2. Refactoring Mode (`--mode refactor`)
1. Add explicit timeout arguments to all network client definitions.
2. Wrap raw exception blocks in clean log-and-raise statements.
3. Configure backoff retries using resilience libraries.
4. Execute test suites to verify system stability.

## Common Mistakes
- **Zero-Timeout Defaults:** Assuming HTTP clients or database connections have safe default timeouts. They can block indefinitely, freezing thread pools.
- **Untraced Catch Blocks:** Catching generic exceptions and discarding the traceback.
