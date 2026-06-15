# WAF Context Directory & Knowledge Graph

Welcome! This directory contains the structured representation of the **Azure Well-Architected Framework (WAF)** context. It is divided into 56 modular articles categorized into operational axes to serve as a **Knowledge Graph of Context** for developers and AI agents working on this codebase.

---

## 🎯 Global Agent Directive

> [!IMPORTANT]
> **Core Instruction for All AI Agents:**
> When writing code, proposing updates, or automating processes in this workspace, you **must**:
> 1. Read and prepend the context from [prompts.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/prompts.md) to your internal system prompts.
> 2. Validate all code changes against [coding_principles.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/coding_principles.md).
> 3. Enforce and execute the automated checks defined in [automation.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/automation.md) before declaring a task complete.

---

## 🗺️ Knowledge Graph Map

The graph of files is structured as follows:

```mermaid
graph TD
    %% Main Entry
    Readme["[README.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)"]
    SourceWAF["[Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt)"]

    %% Primers
    Coding["[coding_principles.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/coding_principles.md)"]
    Prompts["[prompts.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/prompts.md)"]
    Automation["[automation.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/automation.md)"]

    %% Folders
    RoleFolder["[role/](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/role/)"]
    PillarsFolder["[pillars/](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/)"]
    DesignFolder["[design_guides/](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/)"]
    ServicesFolder["[services/](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/)"]
    AssessmentFolder["[assessment/](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/assessment/)"]

    %% Graph Connections
    Readme --> Coding
    Readme --> Prompts
    Readme --> Automation
    
    Readme --> RoleFolder
    Readme --> PillarsFolder
    Readme --> DesignFolder
    Readme --> ServicesFolder
    Readme --> AssessmentFolder

    Coding & Prompts & Automation & RoleFolder & PillarsFolder & DesignFolder & ServicesFolder & AssessmentFolder -.-> SourceWAF

    classDef default fill:#171717,stroke:#fff,stroke-width:1px,color:#fff;
    classDef main fill:#fff,stroke:#171717,stroke-width:2px,color:#171717;
    class Readme main;
```

---

## 📂 Master Table of Contents

### 1. ⚡ Primers & Directives
* **[README.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)**: Entry point and folder index.
* **[coding_principles.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/coding_principles.md)**: Actionable code-level rules and standards.
* **[prompts.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/prompts.md)**: Prescriptive system prompt templates and style checklists.
* **[automation.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/automation.md)**: DevOps pipeline checks and process hygiene.
* **[whats_new.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/whats_new.md)**: Chronological framework update log.

### 2. 🏛️ Solution Architect Role & Methodology
* **[architect_role.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/role/architect_role.md)**: Guiding principles and role deliverables.
* **[business_alignment.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/role/business_alignment.md)**: Five-step business alignment process.
* **[design_spec.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/role/design_spec.md)**: Designing architecture specifications.
* **[diagrams.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/role/diagrams.md)**: Visual diagraming best practices.
* **[consultative_role.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/role/consultative_role.md)**: Consultative project support.

### 3. 🛡️ Architectural Pillars
* **[what_is_waf.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/what_is_waf.md)**: Core definitions and framework layers.
* **[pillars_matrix.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)**: The pillar workload concerns matrix.
* **[reliability.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/reliability.md)**: Reliability design tradeoffs and targets.
* **[security.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/security.md)**: Security trade-offs and baselines.
* **[operational_excellence.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/operational_excellence.md)**: Operational targets and team topologies.
* **[performance_efficiency.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/performance_efficiency.md)**: Scale unit design and efficiency principles.

### 4. 🔀 Cross-Pillar Design Guides
* **[design_essentials.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/design_essentials.md)**: Prescriptive cross-pillar design patterns.
* **[reliability_targets.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/reliability_targets.md)**: Availability targets, SLAs, and SLOs.
* **[disaster_recovery.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/disaster_recovery.md)**: Disaster recovery planning.
* **[monitoring_alerting.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/monitoring_alerting.md)**: Monitoring and alerting indicators.
* **[data_classification.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/data_classification.md)**: Data labeling and security taxonomies.
* **[resource_hardening.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/resource_hardening.md)**: Reducing attack surfaces and port hardening.
* **[design_patterns.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/design_patterns.md)**: Strangler Fig, Sidecar, and Ambassador patterns.
* **[health_modeling.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/health_modeling.md)**: Defining state transitions and health thresholds.
* **[incident_management.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/incident_management.md)**: Deployment failure incident responses.
* **[workload_flows.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/workload_flows.md)**: Flow segmentation and criticality ratings.
* **[telemetry.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/telemetry.md)**: Telemetry collection and transient fault retries.
* **[ci_cd.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/ci_cd.md)**: Continuous integration standards and pipelines.
* **[availability_zones.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/design_guides/availability_zones.md)**: Zone-pinned, zone-redundant, and multi-region deployment.

### 5. 🔌 Service Guides
* **[app_gateway.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/app_gateway.md)**: Application Gateway v2 load balancing and routing.
* **[app_insights.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/app_insights.md)**: App Performance Management (APM) telemetry.
* **[container_apps.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/container_apps.md)**: Serverless container configurations and scaling.
* **[cosmos_db.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/cosmos_db.md)**: Partitioning, replication, and consistency.
* **[databricks.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/databricks.md)**: Spark analytics and Delta Lake configurations.
* **[mysql.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/mysql.md)**: MySQL flexible server HA and replicas.
* **[postgresql.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/postgresql.md)**: PostgreSQL HA and database vacuuming rules.
* **[disk_storage.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/disk_storage.md)**: Managed disk storage scaling and tiers.
* **[event_hubs.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/event_hubs.md)**: Real-time event streaming and ingestion.
* **[expressroute.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/expressroute.md)**: Dedicated network circuits and path redundancy.
* **[files.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/files.md)**: SMB/NFS cloud file shares and synchronization.
* **[front_door.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/front_door.md)**: Global CDN load balancing and Security Copilot.
* **[aks.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/aks.md)**: Managed Kubernetes nodes and static CNI blocks.
* **[load_balancer.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/load_balancer.md)**: Layer-4 load balancing and SNAT ports.
* **[service_bus.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/service_bus.md)**: Enterprise message brokering and lock patterns.
* **[service_fabric.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/service_fabric.md)**: Stateful microservices and cluster operations.
* **[sql_managed_instance.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/sql_managed_instance.md)**: Instance-scoped database engines and VNets.
* **[traffic_manager.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/traffic_manager.md)**: Global DNS routing and failovers.
* **[virtual_network.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/services/virtual_network.md)**: Subnet configurations and Network Watcher.

### 6. 📝 Assessments
* **[assessment.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/assessment/assessment.md)**: Executing Well-Architected Reviews and Milestone tracking.
