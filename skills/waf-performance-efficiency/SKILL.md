---
name: waf-performance-efficiency
description: >-
  Audits, maintains, and refactors codebases to align with the WAF Performance Efficiency pillar, focusing on horizontal scale, query optimization, caching patterns, connection pooling, and non-blocking I/O.
---

# WAF Performance Efficiency Skill

## Overview
This skill implements the Performance Efficiency (PERF) pillar of the Well-Architected Framework (WAF), integrating checklists from the WAF Knowledge Base. It enables agents to audit codebase bottlenecks (monolithic loops, blocking sync I/O in async context, caching issues) and refactor them.

## Dependencies
- [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md)
- [WAF Performance Efficiency Reference Guide](../../docs/waf/pillars/performance_efficiency.md)

## WAF Knowledge Base Integration

### Actionable Checklists (PE-01 - PE-12)
Based on WAF standards, every workload must comply with:
*   **Scale Unit Design (PE:01):** Build stateless compute components to scale horizontally.
*   **Autoscaling Thresholds (PE:02):** Set rules based on CPU and memory queues.
*   **Database Caching (PE:03):** Implement cache-aside patterns (Redis) for database read hotspots.
*   **Non-blocking Async I/O (PE:07):** Ensure I/O threads are not blocked by synchronous kernel operations in async methods.
*   **Connection Reuse (PE:09):** Enable connection pooling on database sockets.

For details, refer to the full [WAF Performance Efficiency Doc](../../docs/waf/pillars/performance_efficiency.md) and [WAF Coding Principles](../../docs/waf/coding_principles.md).

## Quick Start
Run a performance audit using native script hooks:
*   **Bash (Linux/macOS):**
    ```bash
    ./bin/audit.sh ../../my-project findings.json
    ```
*   **PowerShell (Windows):**
    ```powershell
    .\bin\audit.ps1 -Workspace ../../my-project -OutputFile findings.json
    ```

## Utility Scripts
*   `bin/audit.sh`: Bash audit script scanning for blocking I/O and nested loops.
*   `bin/audit.ps1`: PowerShell audit script utilizing `Select-String` or `semble`.

## Workflow

### 1. Verification Mode (`--mode audit`)
1. Run `./bin/audit.sh` (or `.\bin\audit.ps1`) to run the static scan.
2. Review findings using [rtk](file:///C:/Users/enjoy/.gemini/config/plugins/rtk/skills/rtk/SKILL.md).
3. Document any heavy nesting loops or blocking operations in async environments.

### 2. Refactoring Mode (`--mode refactor`)
1. Map out nested loops using dictionary lookups (O(N) lookup instead of O(N^2) scans).
2. Swap blocking sync methods (`open`, `read`, `write`) inside async blocks with async handlers.
3. Configure query indexes and pool limits on databases.
4. Execute performance validation tests.

## Common Mistakes
- **Sync Operations in Async Code:** Calling blocking file/database socket operations inside an async event loop, halting overall connection processing.
- **Over-caching:** Caching highly dynamic, rapidly updating datasets, leading to cache invalidation overhead.
