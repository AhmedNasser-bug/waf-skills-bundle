# WAF Automation & Operational Excellence

This document establishes automation pipelines, testing standards, telemetry configurations, and resource hygiene procedures to align the workload with WAF's **Operational Excellence** and **Reliability** pillars.

---

## 🗺️ Knowledge Graph References (Source)
These guidelines link to core operational components in the WAF and workspace:
* [Architecture strategies for testing (L17383-L17814)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L17383-L17814)
* [Safe deployment practices (L18038-L18261)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L18038-L18261)
* [Health modeling and monitoring (L45667-L46507)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L45667-L46507)
* [Vite build config (vite.config.ts)](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/vite.config.ts)

---

## 🚀 1. Continuous Integration & Pipeline Verification

Every change submitted to the repository must pass automated verification checks before deployment.
* **Build Check**: A build script must execute successfully to verify code compilation and linting:
  ```bash
  npm run build
  ```
* **Link Validation**: All markdown documents (including this knowledge graph) must be checked for broken or invalid `file:///` links to ensure context references remain navigable.

---

## 🔒 2. Absolute Process & Resource Hygiene

To prevent CPU/Memory resource spikes and dangling server processes (such as Vite dev servers or database hooks), any automation script or agent must obey the following hygiene rules:

### A. Active Process Tracking & Registry
Keep an active log of all process IDs (PIDs) or task handles spawned during your session.

### B. Mandatory Termination at Task Conclusion
Immediately upon task completion, yield, abort, or failure, you must terminate all child processes and dev servers. Do not leave compiler watchers or dev servers hanging in the background.

### C. OS-Safe Force-Kill Protocols
Use aggressive, clean termination protocols to ensure processes do not linger in host memory:
* **Windows (PowerShell)**: Natively execute taskkill to prune the process tree:
  ```powershell
  taskkill /F /T /PID <PID>
  ```
* **Unix (Linux/macOS)**: Run kill -9 to clear the process group:
  ```bash
  kill -9 -<PGID>
  ```

### D. Handle & Socket Audits
Explicitly close all active WebSocket client loops, file system watchers, and DB connection pools before finalizing your turn.

---

## 📈 3. Observability, Health Telemetry & Alerts

Architects and developers must implement health telemetry checks to monitor the workload and auto-detect anomalies.
* **Health Endpoint**: Establish simple, lightweight `/health` check endpoints on backend services that query database availability, cache sockets, and downstream service states.
* **Alerting Metrics**: Configure alerts on Azure Monitor for:
  * **Availability**: Service failure rate > 1% in a 5-minute window.
  * **Latency**: P95 response times exceeding defined SLAs.
  * **Exceptions**: Spikes in uncaught exceptions.
* **Reference**: [Health modeling utilizing Azure Monitor (L45667-L46507)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L45667-L46507)

---

## ☁️ 4. Safe Deployment Practices (SDP)

Deployments must prioritize safety and progressive blast radius control:
* **Declarative IaC**: Deploy all infrastructure updates declaratively using version-controlled templates. Manual portal edits are prohibited.
* **Progressive Exposure**: Use canary releases, blue/green swaps, or progressive ring models.
* **Automated Rollbacks**: Configure health gates. If health checks fail during a canary rollout, automatically halt deployment and roll back immediately to the previous stable release.
* **Reference**: [Safe deployment practices (L18038-L18261)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L18038-L18261)
