# Azure WAF Coding Principles

This document defines concrete code-level standards, error handling patterns, type safety constraints, and styling rules derived from the **Azure Well-Architected Framework (WAF)**. Any code written in this workspace **must** adhere strictly to these principles.

---

## 🗺️ Knowledge Graph References (Source)
These principles bridge directly to specific sections of the WAF compilation:
* [WAF Pillars Matrix](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L1557-L2032)
* [Reliability Tradeoffs](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L2033-L3321)
* [Security Hardening Guides](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L8615-L15303)
* [Safe Decommissioning Strategies](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L184-L189)

---

## ⚡ Pillar 1: Reliability & Fault Tolerance

### 1. Connection Isolation & Pooling
To prevent resource-intensive tasks from consuming all available system sockets and causing cascading connection failures, isolate connection pools in client code.
* **Rule**: Keep database-heavy or slow queries on isolated connection pools separate from standard web API traffic.
* **Reference**: [Azure SQL Database connection pooling (L33-L39)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L33-L39)

### 2. Transient Fault Handling
All network, API, and database calls **must** implement automatic retry configurations with exponential backoff and jitter.
* **Rule**: Use platform-native SDK client libraries (e.g., Azure Storage SDK) for built-in retry mechanisms instead of raw HTTP.
* **Rule**: Check exceptions' `IsTransient` property (or equivalents like HTTP status codes 429, 503, 504) to make retry decisions. Do not retry on permanent errors (e.g., 400, 401, 403, 404).
* **Reference**: [Service Bus transient fault retry strategies (L16-L21)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L16-L21) & [Blob Storage Client SDK (L22-L25)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L22-L25)

### 3. PeekLock Processing & Dead-Letter Queues (DLQ)
Ensure that consumer loops are non-destructive to prevent data loss or infinite blocks from corrupt messages.
* **Rule**: Use queue receivers in **PeekLock** (or equivalent message lock/ack) mode rather than ReceiveAndDelete.
* **Rule**: Direct corrupt or unprocessable messages (poison messages) to a Dead-Letter Queue (DLQ) after a fixed number of retries, preventing head-of-line blocking in queue loops.
* **Reference**: [Queue self-preservation with DLQ (L12-L15)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L12-L15) & [Service Bus PeekLock pattern (L16-L21)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L16-L21)

---

## 🔒 Pillar 2: Security & Resource Hardening

### 1. Zero Connections Key Exposure
Hardcoded keys and connection strings are strictly prohibited.
* **Rule**: Use Token-Based Authentication (such as Microsoft Entra ID or OAuth2) and **Managed Identity** integration when connecting to services (e.g., Azure SQL, Blob Storage, Key Vault) to eliminate static secret storage.
* **Reference**: [Azure Files credential-free administration (L147-L150)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L147-L150)

### 2. Input Sanitization & Attack Surface Reduction
* **Rule**: Validate and typecheck all inputs at system boundaries using runtime schema libraries (e.g., Zod, Valibot, or Joi).
* **Rule**: Strip verbose stack traces and system properties from production API error payloads to prevent system metadata leakage.
* **Reference**: [Resource Hardening Guidelines (L8615-L15303)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L8615-L15303)

---

## 🛠️ Pillar 3: Operational Excellence & Maintainability

### 1. Document Technical Debt & Accepted Risks
Architecture is a series of tradeoffs. Intentional shortcuts must be formalized.
* **Rule**: When choosing a simplified implementation or compromising on a pillar rule for velocity or cost reasons, document the tradeoff and accepted risk explicitly in a project backlog or a central architecture document.
* **Reference**: [Solution Architect Checklist on Technical Debt (L162-L166)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L162-L166)

### 2. Safe Decommissioning Pattern
Removing unused code, endpoints, or infrastructure resources must follow a structured, safety-first sequence to prevent unintended downtime from hidden dependencies.
* **Step 1**: **Validate Inactivity**: Verify via telemetry logs that the component is no longer receiving traffic.
* **Step 2**: **Preserve State**: Perform a final backup of databases or state stores before deletion.
* **Step 3**: **Disable Before Delete**: Disable access keys, shut down endpoints, or revoke permissions, leaving them inactive for a "watch window" period to confirm no unexpected failures occur.
* **Step 4**: **Clean Up References**: Purge all configuration keys, environment variables, documentation links, and code paths.
* **Reference**: [Safe decommissioning strategies (L184-L189)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L184-L189)

---

## 📈 Pillar 4: Performance Efficiency & Caching

### 1. Data Partitioning & Sharding
* **Rule**: Partition data collections (e.g., database tables, NoSQL collections, data streams) based on query and write usage patterns to avoid partition hotspotting.
* **Reference**: [Data partitioning guides (L481-L490)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L481-L490)

### 2. Edge Caching & Static Optimization
* **Rule**: Leverage CDN edge caching for all static assets and read-heavy database values. Add cache-control headers to prevent redundant backend server roundtrips.
* **Reference**: [Application Gateway & CDN caching (L536-L539)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L536-L539)
