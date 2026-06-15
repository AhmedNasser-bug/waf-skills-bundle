---
name: waf-security
description: >-
  Audits, maintains, and refactors codebases to align with the WAF Security pillar, focusing on secret scanning, parameterizing database queries, input validation, and secure communication protocols.
---

# WAF Security Skill

## Overview
This skill implements the Security (SEC) pillar of the Well-Architected Framework (WAF), integrating guidelines from the WAF Knowledge Base. It enables agents to audit codebases for security vulnerabilities (hardcoded secrets, SQL injection risks, insecure protocols, missing input validation) and automatically refactor them.

## Dependencies
- [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md)
- [WAF Security Reference Guide](../../docs/waf/pillars/security.md)
- [WAF Coding Principles](../../docs/waf/coding_principles.md)

## WAF Knowledge Base Integration

### Actionable Checklists (SEC-01 - SEC-10)
Based on WAF standards, every workload must comply with:
*   **Identity & Access Management (SE:01):** Restrict scopes and keys. Avoid subscription-level owner permissions.
*   **Network Hardening (SE:02):** Prohibit open port `22` (SSH) and `3389` (RDP) from public internet.
*   **Encryption in Transit (SE:03):** Enforce TLS 1.2 or 1.3 across all endpoints.
*   **SQL Injection Prevention (SE:07):** Parameterize database queries without exception.
*   **Secret Scans (SE:08):** Use environment variable storage instead of checking keys into source control.

For details, refer to the full [WAF Security Doc](../../docs/waf/pillars/security.md) and [WAF Coding Principles](../../docs/waf/coding_principles.md).

## Quick Start
Run a security audit using native script hooks:
*   **Bash (Linux/macOS):**
    ```bash
    ./bin/audit.sh ../../my-project findings.json
    ```
*   **PowerShell (Windows):**
    ```powershell
    .\bin\audit.ps1 -Workspace ../../my-project -OutputFile findings.json
    ```

## Utility Scripts
Each skill directory bundles its own executable shell utilities under `bin/`:
*   `bin/audit.sh`: Bash audit script using `semble` search (if available) with fallback to `grep`.
*   `bin/audit.ps1`: PowerShell audit script utilizing `Select-String` or `semble`.

## Workflow

### 1. Verification Mode (`--mode audit`)
1. Execute `./bin/audit.sh` (or `.\bin\audit.ps1`) to run static analysis.
2. Review findings in the generated JSON file using [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md).
3. Document any issues regarding secrets, protocols, or unparameterized queries.

### 2. Refactoring Mode (`--mode refactor`)
1. Swap plain-text passwords or keys with `os.getenv` or configuration bindings.
2. Parameterize database query structures.
3. Update connection URIs to use secure HTTPS/SFTP endpoints.
4. Run automated tests to verify code integrity.

## Common Mistakes
- **Nested Inclusions:** Leaving configuration files containing secrets in directories that lack a `.gitignore` entry.
- **Incomplete Prepared Statements:** Bypassing parameter binding on complex string joins.
