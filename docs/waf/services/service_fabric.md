---
title: "Architecture best practices for Azure"
date: "01/21/2026"
source_range: "L40990-L41911"
---

# Architecture best practices for Azure

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L40990-L41911)

 Example architecture
 Related content
Architecture best practices for Azure
 Service Fabric
 07/23/2025
 Azure Service Fabric is a distributed systems platform that makes it easy to package, deploy,
 and manage scalable and reliable microservices and containers. These resources are deployed
 onto a network-connected set of virtual or physical machines, known as a   cluster .
 This article assumes that as an architect, you've reviewed the   compute decision tree   and chose
 Service Fabric as the compute platform for your workload. The guidance in this article provides
 architectural recommendations that are mapped to the principles of the   Well-Architected
 Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resources:
 Service Fabric
 It's important to distinguish between   cluster   and   workload   in Service Fabric architectural and
 configuration guidance. The Service Fabric cluster admin and their resource provider share
 responsibility for cluster configuration. Developers handle workload configuration. This guide
 provides considerations and recommendations for both roles.
 The following design checklists and recommendations indicate whether the guidance is
 applicable to cluster architecture, workload architecture, or both.
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 > [!NOTE]
 This service guide builds on guidance in the   Azure Virtual Machines and scale sets
 service guide . Virtual machine (VM) scale sets support Service Fabric nodes. Refer to that
 service guide for recommendations about operating the compute back end for your
 Service Fabric nodes.
 Reliability
Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the reliability of Service Fabric.
 Extend the strategy to include more approaches as needed.
 Recommendation   Benefit
 (Cluster)   Azure API Management can integrate
 with Service Fabric   directly. Consider using API
 Management to expose and offload the cross-
 cutting functionality for cluster-hosted APIs.
 API Management is a feature-rich application gateway
 that helps you securely publish, manage, and monitor
 APIs that are deployed to the Service Fabric cluster.
 (Workload) For stateful workload scenarios,
 consider using the   Reliable Services   model.
 The Reliable Services model keeps your services active
 when you experience system failures or network
 problems, or if the services themselves encounter
 malfunctions. For stateful services, your state is
 preserved when malfunctions occur.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 Workload design checklist
 (Cluster) Determine the appropriate   reliability level   for your cluster based on the overall
 reliability target metric for the workload. The reliability level of the cluster that you identify
 dictates the minimum number of nodes to deploy for your primary node type. For more
 information, see   Reliability levels .
 ＂
 (Cluster) For critical workloads, consider using   availability zones   for your Service Fabric
 clusters.
 ＂
 (Cluster) For production scenarios, use the Standard managed cluster SKU with a   Silver
 durability tier , which requires at least five VMs. The Standard SKU provides greater
 reliability than the Basic SKU, which is suitable for nonproduction scenarios.
 ＂
 (Cluster) Create extra secondary node types for your workloads to isolate different
 workload types, such as front-end services and back-end services. Then you can manage
 and scale those services independently. Each   node type is backed by its own scale set .
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Security
The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design of Service Fabric.
 Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Workload design checklist
 (Cluster and workload) Familiarize yourself with Service Fabric product security guidance.
 For more information, see the following resources:
 Security best practices
 Cluster security scenarios
 Application and service security
 ＂
 (Cluster) Apply network segmentation and controls. Configure network security groups
 (NSGs) to restrict traffic flow between subnets and node types.
 ＂
 (Cluster) Use native tools to securely manage application secrets and client certificates. To
 manage application secrets, use the Service Fabric Secret Store. To manage certificates, use
 Azure Key Vault.
 ＂
 (Cluster) Consider using your   existing load balancer   so that you can use an internal load
 balancer and define different load balancers and NSGs for each node type.
 ＂
 (Cluster) Enable Microsoft Entra integration to help securely control access to the cluster.
 Users can authenticate with their Entra credentials. Alternatively, you can use cluster client
 and admin certificates. Don't distribute the cluster client certificates among Service Fabric
 Explorer users.
 ＂
 (Cluster and workload) Create a process to monitor the expiration date of client
 certificates.
 ＂
 (Cluster and workload) Maintain separate clusters for development, staging, and
 production. Production environments typically require stricter security controls than
 nonproduction environments. And isolating environments from each other adds a layer of
 secuirty if one environment is compromised.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 (Cluster) Ensure that you open the   correct
 ports   for application deployment and
 workloads.
 This configuration helps ensure secure communication
 between the Service Fabric resources and the rest of the
 workload.
 (Cluster) Use a separate   data
 encipherment certificate   to encrypt values
 when you use the Service Fabric Secret
 Store to distribute secrets.
 A separate encipherment certificate isolates certificates,
 which reduces the risk of a single point of failure and
 provides more granular access control.
 (Cluster) Apply an   access control list (ACL)
 to your client certificate for your Service
 Fabric cluster.
 An ACL provides an extra level of authentication so that you
 can better control access to certificates.
 (Cluster) Use   resource requests and limits
 to govern resource usage across the nodes
 in your cluster.
 Resource limits help ensure that one service doesn't
 consume too many resources and deprive other services.
 (Workload) Include client certificates in
 Service Fabric applications.
 Client certificates for authentication provide enhanced
 security at both the cluster and workload level.
 (Workload) Use a   managed identity   to
 authenticate Service Fabric applications to
 Azure resources.
 Managed identities help you securely manage the
 credentials in your code for authenticating to various
 services, without saving them locally on a developer's
 workstation or in source control.
 (Cluster and workload) To host untrusted
 applications:
 - Use the strongest sandboxing
 technology available.
 - Remove access to Service Fabric runtime.
 - Follow other   Service Fabric best
 practices .
 These practices help ensure that only trusted and verified
 applications can interact with critical components. They also
 reduce the impact of untrusted applications that have
 vulnerabilities or malicious code on normal cluster
 operations.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Service Fabric
 and its environment.
 Cost Optimization
 Workload design checklist
Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Recommendation   Benefit
 (Cluster) Consider a VM SKU that includes   temporary disk
 support   if you don't need to maintain statefulness.
 Optimize the resources that you pay for.
 A temporary disk instead of a managed
 disk can reduce costs for stateless
 workloads.
 (Cluster and workload) Align your   VM SKU selection   with
 workload requirements. Ensure that you identify the correct
 node types, which are   hosted on scale sets , to meet your
 requirements.
 Matching your selection to your
 workload demands helps you avoid
 paying for unnecessary and expensive
 VM SKUs.
 (Cluster and workload) Align your   disk type selection   with
 workload requirements.
 An appropriate managed disk type helps
 you avoid paying for expensive and
 unnecessary disk types.
 (Workload and cluster) Use the   Azure pricing calculator   to estimate the intial cost. The
 compute instances, storage, networking resources, and IP addresses that you choose when
 you create a Service Fabric cluster incur charges. Service Fabric itself doesn't incur charges.
 For more information about cost modeling, see the   example cost calculation process for
 application planning .
 ＂
 (Cluster) Select appropriate VM SKUs. Choose VMs based on workload characteristics. For
 example, determine whether the workload is CPU intensive or runs interruptible processes.
 ＂
 (Cluster) Select appropriate cluster SKUs. Use the Standard SKU for production
 environments and the Basic SKU for nonproduction environments, unless you have a
 specific reason to do otherwise. Use appropriate node types and sizes in each
 environment.
 ＂
 (Cluster and workload) Select appropriate managed disk tiers and sizes. Review the Well-
 Architected Framework   service guide for disk storage . To prevent unnecessary resource
 expenses, don't use VM SKUs that include temporary disk offerings.
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Operational Excellence
Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Service Fabric.
 Recommendation   Benefit
 (Workload) Use Application Insights
 to   monitor your workloads .
 Application Insights provides comprehensive application
 performance monitoring for live web applications, which enables
 you to collect and analyze application telemetry. This practice
 improves your application health and performance monitoring.
 (Cluster and workload) Use Azure
 Monitor to   monitor cluster and
 container infrastructure events .
 Azure Monitor provides comprehensive monitoring and
 diagnostic capabilities that you can use to collect and analyze
 logs and metrics from your applications and Azure infrastructure.
 Azure Monitor integrates well with the Azure platform, including
 Service Fabric.
 Workload design checklist
 (Cluster and workload) Integrate your Service Fabric components, including clusters,
 related infrastructure, and the application itself, into your monitoring and alerting
 platform. For more information, see   Monitoring best practices .
 ＂
 (Cluster and workload) Use the Service Fabric   health model   to continuously monitor the
 health of your solution. This tool should complement your overall   workload health model .
 ＂
 (Cluster and workload) Create a process to monitor the expiration date of client
 certificates. For example, a feature of Key Vault sends an email when a specific percentage
 of the certificate's lifespan elapses.
 ＂
 (Cluster and workload) Use continuous integration and continuous deployment (CI/CD)
 practices to manage your cluster deployments. Use a purposely built tool like Azure
 Pipelines or Github Actions to manage your CI/CD pipelines. These tools help you centrally
 manage all workload deployments in all environments with proper source control
 strategies.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 (Cluster) Implement appropriate
 cluster health policies   as part of your
 health modeling.
 These policies enable you to customize how failures are assessed
 in terms of cluster health. For example, you can set the maximum
 percentage of unhealthy nodes that are tolerated before the
 cluster is considered to be in error.
 (Cluster) Implement appropriate
 application and service type health
 policies   as part of your health
 modeling.
 The application health policy describes how events are evaluated
 and how the health states for applications and their child
 components are aggregated. Service Fabric considers an entity
 unhealthy if it has a health report or if any of its child
 components are in a warning or error state.
 (Cluster and workload) Use   Azure
 Chaos Studio   to inject malfunctions
 into your solution as part of your
 testing strategy.
 Purposely introducing malfunctions into your solution helps you
 identify potential failure points and practice incident response
 measures.
 (Cluster and workload) Use   Azure
 Pipelines as your CI/CD solution .
 A CI/CD solution like Azure Pipelines helps you manage your
 deployments efficiently, consistently, and safely. Azure Pipelines
 has native support for Service Fabric deployments.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency   for
 defining a baseline based on key performance indicators for Service Fabric.
 Performance Efficiency
 Workload design checklist
 (Cluster) Take advantage of performance optimization and enhancing features that your
 workload requires. For recommendations about the underlying compute platform, see the
 Virtual Machines service guide .
 ＂
 (Cluster) Deploy VMs and disk sizes that meet your perfomance requirements without
 incurring unnecessary expenses for unused capacity. Ensure that you can easily add
 capacity to meet your future growth plans.
 ＂
Recommendation   Benefit
 (Cluster)   Exclude the Service Fabric processes
 that run on your Windows VMs from Microsoft
 Defender Antivirus if your security policies
 allow you to exclude processes and paths for
 open-source software.
 This configuration reduces the performance impact and
 resource consumption overhead that Microsoft
 Defender Antivirus incurs.
 (Cluster) Enable   autoscaling   for your cluster to
 add or reduce nodes on demand for a
 secondary node type.
 Autoscaling reduces management overhead and
 potential business impact because you can monitor and
 optimize the number of nodes that service your
 workload.
 (Cluster) Consider using   accelerated
 networking .
 Accelerated networking enables a high-performance
 path that bypasses the host from the data path, which
 reduces latency, jitter, and CPU usage for the most
 demanding network workloads.
 (Cluster) Consider using   encryption at host
 instead of Azure Disk Encryption.
 Encryption at host supports all OS types and images,
 including custom images, by encrypting your VM data
 in Azure Storage. Azure Disk Encryption doesn't support
 these features.
 (Workload) Implement the   Service Fabric
 programming models   that best suit your
 workload.
 An appropriate programming model takes advantage of
 built-in features that support workload requirements,
 like state management, concurrency, and reuse of your
 existing codebase. To maintain your deployment
 standards, choose a programming model that aligns
 with those standards.
 (Cluster and workload) Implement scaling to
 meet your business requirements. Find the
 right   scaling mechanism   for your workload.
 Scaling enables maximum resource usage for your
 solution.
 (Workload) Understand the programming models that Service Fabric supports. Choose the
 best model for your workload requirements. Each programming model has unique
 advantages and disadvantages, and your particular workload requirements might align
 with one model better than others.
 ＂
 (Workload) Use established cloud architecture patterns to design your workload. Patterns
 that complement Service Fabric application designs include   microservice ,   event-driven ,
 and   background-processing   architecture patterns.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Azure provides an extensive set of built-in policies related to Service Fabric and its
 dependencies. Some of the preceding recommendations can be audited through Azure Policy.
 For example, you can check whether:
 Service Fabric clusters are configured to be zone redundant.
 Service Fabric clusters have the   ClusterProtectionLevel   property set to   EncryptAndSign   .
 Service Fabric clusters are configured to only use Microsoft Entra ID for client
 authentication.
 For comprehensive governance, review the   Azure Policy built-in definitions for Service Fabric
 and other policies that might affect the security of clusters and applications.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Foundational architecture that demonstrates the key recommendations:   Container
 orchestration for microservices .
 Service Fabric managed cluster configuration options
 Azure application architecture fundamentals
 Deploy a Service Fabric managed cluster with an Azure Resource Manager template
 Deploy a Service Fabric managed cluster by using the Azure portal
 Azure policies
 Azure Advisor recommendations
 Example architecture
 Related content
Architecture best practices for Azure SQL
 Database
 Azure SQL Database   is a fully managed platform as a service database engine that handles
 most database management functions without user involvement. Management functions
 include upgrades, patches, backups, and monitoring.
 The single database resource type creates a database in SQL Database. The database has its
 own set of resources and is managed via a   logical server . You can create multiple databases in
 a single resource pool by using   elastic pools .
 This article assumes that as an architect, you've reviewed the   data store options   and chose SQL
 Database as the database engine for your workload. The guidance in this article provides
 architectural recommendations that are mapped to the principles of the   Well-Architected
 Framework pillars .
 This article also assumes that you're familiar with the SQL Database core concepts. For more
 information, see   Core concepts of SQL Database   and   What's new in SQL Database? .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resources:
 SQL Database
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the reliability of SQL Database.
 Extend the strategy to include more approaches as needed.
 Reliability
 Workload design checklist
 Familiarize yourself with SQL Database product reliability guidance:   For more
 information, see the following resources:
 Business continuity overview
 ＂
High availability
 High availability and disaster recovery checklist
 Automated backups
 Choose appropriate SKU configurations:   Use the Business Critical tier for critical
 workloads because it offers the highest reliability guarantees.
 Consider the SQL Database Hyperscale tier to meet strict recovery time objective and
 recovery point objective targets when the Business Critical tier isn't practical. The
 Hyperscale tier uses storage snapshots rather than traditional database backup
 mechanisms, which provide zero downtime and rapid recovery.
 If you consistently reach database connection limits (concurrent workers, logins, and
 sessions) using optimized code, evaluate if migrating a different SKU would help.
 ＂
 Build redundancy to improve resiliency:   Enhance the availability of your databases by
 using active geo-replication, failover groups, and zone-redundancy.
 ＂
 Use native disaster recovery and backup features:   Use geo-restore to recover from a
 service outage. You can restore a database on any SQL Database server or a managed
 instance in any Azure region. Restoration uses the most recent geo-replicated backups.
 Use point-in-time restore to recover from human error. Point-in-time restore returns your
 database to an earlier point in time to recover data from inadvertent changes.
 ＂
 Monitor reliability and overall health indicators of SQL Database:   Monitor SQL Database
 in near real-time to detect reliability incidents. Use   sys.event_log   to troubleshoot
 connection failures or deadlocks. Configure alerts for failed connections.
 ＂
 Isolate connection pools in your client code:   Ensure that   connection pools   are isolated for
 distinct functional areas within your application. To isolate a pool, modify the connection
 string for a specific module, such as by adding a unique   Application Name   (for example,
 Application Name=BackgroundReporting   versus   Application Name=UserTraffic   ).
 This isolation ensures that a resource-intensive task, like a background job, doesn't
 consume all available connections and block critical user-facing operations, which
 mitigates cascading failures within that client instance.
 ＂
 Implement retry logic and backoff logic:   Use these features to handle transient faults in
 your application.
 ＂
 Shard data:   Replicate your schema across multiple databases, storing a subset of your
 data in each instance.   Sharding   can provide fault isolation, where the failure of one
 database instance does not impact the availability of other instances in the pool.
 ＂
Recommendation   Benefit
 Use   active geo-replication   to create a readable
 secondary database in a different region.
 If your application supports read-only
 connection strings, use the secondary database
 to handle read-only database actions. This
 method reduces burden on the primary instance.
 If your primary database fails, you can perform a
 manual failover to the replicated database to ensure
 that your application continues to operate with
 minimal downtime. A secondary database that has a
 read-only connection improves overall performance
 and ensures higher availability for read operations.
 Use   failover groups   to automate failover from
 primary to secondary database instances.
 Failover groups provide read-write and read-only
 listener endpoints that remain unchanged during
 geo-failovers. A geo-failover switches all
 secondary databases in the group to the primary
 role. After geo-failover finishes, the Domain
 Name System (DNS) record is automatically
 updated to redirect the endpoints to the new
 region.
 Geo-failover groups simplify the deployment and
 management of geo-replicated databases, which
 ensures continuous availability without manual
 intervention. You don't have to change the
 connection string for your application after a geo-
 failover because connections are automatically routed
 to the new primary database.
 Configure your database for   zone redundancy .   Zone-redundant availability ensures your compute
 and storage components are distributed across
 multiple Azure availability zones within the primary
 region. Compute and storage components span two
 or three zones, as selected by Azure SQL Database for
 optimal resilience, in separate physical locations with
 independent power, cooling, and networking. If one
 of the availability zones experiences an outage, the
 SQL Database instance remains operational and
 automatically fails over to an operational zone
 without losing committed data.
 Implement   retry logic   in your applications. SQL
 Database is resilient to transitive infrastructure
 failures, but these failures might affect your
 connectivity. Implement backoff logic into your
 retry logic.
 Retry logic improves an application's resilience to
 temporary failures and helps the application recover
 without manual intervention. When the application
 encounters a transient error while interacting with
 SQL Database, make sure that your code can retry the
 call.
 Back up your TDE encryption keys:   When you use customer-managed keys for
 Transparent Data Encryption (TDE), back up the keys to Azure Key Vault.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Backoff logic adds delays between retries, which helps
 prevent network congestion and server overload.
 Configure   backups   for point-in-time restore
 (PITR), geo-restore, and long-term retention.
 Automated backups provide restore capabilities that
 you use as part of meeting your workload's   RTO and
 RPO   requirements. For example, you can use PITR to
 recover from human error while reserving geo-restore
 for full service outages.
 Back up your encryption keys   when you use your
 own keys. When you use your own encryption
 keys, you get full and granular control of the
 keys, but you have to manage the keys and key
 rotation. Key Vault provides a centralized
 location to manage encryption keys.
 Key Vault centrally manages your keys in one tool and
 helps prevent accidental key loss.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design of SQL Database.
 Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Security
 Workload design checklist
 Review security baselines:   To enhance the security posture of your workload, review the
 Azure security baseline for SQL Database .
 For more information about features that can help workloads meet security and
 compliance requirements, see   Built-in security and compliance features .
 ＂
 Implement strict, conditional, and auditable identity and access management:   Use
 Microsoft Entra ID for your workload's authentication and authorization needs. Microsoft
 Entra ID provides centralized authorization and access management.
 Centralize the administration of sign-ins, firewall rules, auditing rules, and threat detection
 policies for collections of databases at the   logical server   level.
 ＂
Recommendation   Benefit
 Configure the   minimum Transport
 Layer Security (TLS) version   to at least
 version 1.2, and if practical version 1.3.
 Azure is deprecating TLS versions 1.0 and 1.1 because they're
 insecure. Version 1.3 is the latest and most secure version.
 Consider designing database tables
 based on the   ledger .
 The ledger functionality provides auditing, tamper-evidence,
 and trust for all data changes.
 Configure   Always Encrypted   to protect
 sensitive data inside applications by
 delegating data access to encryption
 keys.
 Always Encrypted helps prevent encryption keys from being
 exposed to the database engine. This feature provides a
 separation between people who own the data and should have
 access to it and people who manage the data but shouldn't
 have access. For example, on-premises database
 administrators, cloud database operators, or other high-
 privileged unauthorized users shouldn't have access.
 Extend the capabilities of Always
 Encrypted by enabling   secure enclaves .
 Use secure enclaves to perform otherwise unsupported
 operations in Always Encrypted databases, inside a secure
 memory enclave on the server side.
 Use   Azure Private Link for SQL
 Database   to enforce secure
 Private Link provides private connectivity between your
 database and virtual network so that you can disable public
 Encrypt data:   Enable data encryption to safeguard confidentiality and integrity. Use
 features like   Always Encrypted   and   Always Encrypted with secure enclaves   to protect
 highly sensitive information, like credit card numbers and social security numbers. These
 features help prevent encryption keys from being exposed to the database engine.
 ＂
 Apply network segmentation and security controls:   Create intentional segmentation and
 perimeters in your network design and apply defense-in-depth principles by using
 localized network controls at all network boundaries.
 Use   virtual network rules   to control communication from specific subnets in virtual
 networks.
 Configure   SQL Database firewall rules   at the database level and server level to restrict
 access to databases. If you use an Azure firewall,   configure Azure Firewall application rules
 with SQL fully qualified domain names (FQDNs) .
 Review the   SQL Database connectivity architecture . Use the   Redirect   or   Proxy   connection
 policy   when practical.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 communication over   private endpoints .   access.
 Scan for vulnerabilities with the
 Microsoft Defender for SQL Database
 vulnerability assessment .
 The SQL vulnerability assessment is a built-in service for SQL
 Database that identifies and helps remediate potential security
 vulnerabilities. It provides actionable steps and customized
 remediation scripts based on Microsoft best practices.
 Detect anomalous activities by using
 advanced threat protection for SQL
 Database . These activities can indicate
 unusual and potentially harmful
 attempts to access or exploit
 databases.
 Advanced threat protection provides security alerts for
 anomalous activities, which helps you detect and respond to
 potential threats when they occur. Alerts are integrated into
 Microsoft Defender for Cloud.
 Track database events by using   SQL
 Database auditing .
 Enable   immutable storage   policies for
 these audit logs.
 Auditing helps you maintain regulatory compliance,
 understand database activity, and gain insight into
 discrepancies and anomalies that could indicate business
 concerns or suspected security violations.
 Immutable blob storage ensures Write-Once-Read-Many
 (WORM) compliance, preventing tampering with audit trails.
 Configure a   user-assigned managed
 identity   as the server identity.
 Managed identities for Azure resources eliminate the need to
 manage credentials in code.
 Disable SQL-based authentication and
 allow Microsoft Entra authentication
 only .
 Microsoft Entra for authentication centralizes your identity,
 access, and authorization management and provides granular
 permissions to SQL Database resources.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to SQL Database.
 Cost Optimization
 Workload design checklist
 Familiarize yourself with SQL Database cost management resources:   Review the   Plan and
 manage costs for SQL Database   article. This resource contains cost-saving strategies,
 including recommendations about how to optimize cost-effective instances and resources
 and how to choose the right billing model for your workload.
 ＂
Recommendation   Benefit
 Research the available SQL Database   service tiers , and
 select the best model for each use case based on your
 capacity planning.
 An appropriate service tier can help you avoid
 wasted costs from overprovisioning.
 Optimize your queries, tables, and databases by using
 query performance insight   and   performance
 recommendations .
 Optimized operations can help reduce resource
 consumption and help you determine the
 appropriate SQL Database SKUs to meet your
 performance and budgetary requirements.
 Use the   recommended backup strategies   to fine-tune
 your backup storage consumption.
 For vCore databases in SQL Database, the storage
 that each type of backup consumes is reported on the
 database monitoring pane as a separate metric. The
 backup types include full, differential, and log
 backups. Backup storage consumption up to the
 Understand the factors that influence backup
 storage costs, such as database size, rate of
 change, and retention period. Properly configure
 back storage to optimize your backup strategy
 and minimize expenses.
 Estimate the initial cost:   As part of your cost modeling exercise, use the   Azure pricing
 calculator   to evaluate the approximate costs associated with SQL Database in your
 workload.
 ＂
 Choose the right SQL Database service tier for your workload:   Evaluate the SQL
 Database   Serverless   and   Hyperscale   tiers to better align pricing with your use case.
 Consider   elastic pools   to manage and scale multiple databases.
 ＂
 Optimize component costs:   Consider   reserved capacity for SQL Database   for static
 workloads that you intend to operate for long periods of time.
 Fine-tune backup storage consumption to avoid charges for excess usage.
 ＂
 Optimize application code costs:   Optimize queries and other operations to reduce
 resource consumption, minimize runtime, and improve overall performance.
 ＂
 Optimize scaling costs:   Incorporate cost optimization considerations into your database
 scaling strategies.
 To reduce costs, scale down databases during periods of low usage. Examples include
 seasonal workloads that have weeks or months of decreased load or workloads that are
 idle overnight.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 maximum data size for a database is included in the
 price of the database. Excess storage costs depend on
 the workload and maximum size of the individual
 databases.
 Consider using the   Serverless   tier for single databases
 that have intermittent, unpredictable usage patterns
 and can afford a delay in compute warm-up after idle
 usage periods.
 Serverless databases automatically pause and
 scale their compute resources based on
 workload demand. Billing is based on the
 amount of compute used per second. If your
 database has unpredictable or bursty usage
 patterns with periods of low or idle usage,
 serverless databases can help optimize cost and
 performance.
 Consider using the   Hyperscale   tier for all workload
 types.
 The Hyperscale tier's cloud-native architecture
 provides independently scalable compute and
 storage to support the widest variety of
 traditional and modern applications. Compute
 and storage resources in the Hyperscale tier
 substantially exceed the resources available in
 the General Purpose and Business Critical tiers.
 Hyperscale databases don't require extra SQL
 licensing costs.
 Save costs for resources by using reserved capacity .
 After you determine the total compute capacity and
 performance tier for Azure SQL databases in a region,
 use that information to reserve the capacity for one or
 three years.
 Pre-purchase compute resources to reduce
 compute costs for SQL Database. One-year
 reservations can save you up to 40%, and three-
 year reservations can save you up to 60%.
 Save on SQL licensing costs by exchanging your
 Software Assurance-enabled SQL Server licenses with
 Azure Hybrid Benefit .
 Azure Hybrid Benefit can save you up to 30% on
 licensing costs in SQL Database. And you can
 take advantage of your existing Software
 Assurance agreement as you migrate databases
 to Azure.
 Use   elastic pools   to help manage and scale multiple
 databases.
 SQL Database elastic pools are a simple, cost-
 effective solution to manage and scale multiple
 databases that have varying and unpredictable
 usage demands. The databases in an elastic pool
 are on a single server and share a set number of
 resources at a set price.
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Operational Excellence
Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to SQL Database.
 Recommendation   Benefit
 Monitor SQL Database   by using
 tools, such as database watcher,
 to detect reliability incidents.
 Quick detection of reliability incidents enables you to promptly
 identify and address performance problems, which minimizes
 disruptions to your workload.
 Use   continuous integration and
 continuous deployment
 workflows   to streamline the
 A repeatable workflow to release changes minimizes the need for
 human intervention and reduces the possibility of errors. This
 approach ensures a more reliable and efficient deployment process.
 Workload design checklist
 Familiarize yourself with SQL Database operational excellence resources:   Review the
 Monitoring and performance tuning in SQL Database   article. This article contains detailed
 monitoring guidance, including recommendations for monitoring query performance,
 configuring alerts, and using automatic tuning to enhance efficiency.
 ＂
 Use infrastructure as code (IaC) technologies:   Use IaC technologies like   Bicep and Azure
 Resource Manager templates   to deploy Azure SQL databases to achieve consistent results
 and take advantage of reusability.
 Use the latest version of the Resource Manager API to take advantage of the newest
 features, security updates, and performance improvements.
 ＂
 Monitor your SQL Database:   Use monitoring to detect reliability incidents and optimize
 performance. Start by monitoring the CPU and input/output resources that your workload
 uses. For help designing the reliability and health monitoring solution for your workload,
 see   Health modeling for workloads .
 ＂
 Optimize management of business continuity and disaster recovery:   Use Azure Backup
 to protect SQL Database and regularly test your backup strategy.
 ＂
 Use native database administration features:   Adopt SQL Database to relieve database
 administrators of many of their traditional tasks, like infrastructure-related administration,
 backup management, and high availability and disaster recovery operations. Encourage
 their growth in cloud-native administration and integration with DevOps teams as they
 adopt a data-as-code mindset.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 deployment process of SQL
 projects.
 Use   Azure Backup   to back up a
 SQL Database server.
 Azure Backup enables centralized management of business continuity
 and disaster recovery so that you can efficiently oversee your backup
 operations. Azure Backup supports long-term retention of recovery
 points to ensure that your data is preserved for extended periods. It
 also performs cross-region and cross-subscription restores, which
 enhance the flexibility and resilience of your backup strategy.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency   for
 defining a baseline based on key performance indicators for SQL Database.
 Performance Efficiency
 Workload design checklist
 Familiarize yourself with SQL Database performance efficiency resources:   Review the
 Performance Center for SQL Server Database Engine and SQL Database   and   Tune
 applications and databases for performance   articles. These articles provide insights about
 how to improve the performance of your SQL Database, including recommendations to
 optimize server configuration and query performance.
 ＂
 Select the right tier, features, and billing model:   Microsoft recommends the latest   vCore-
 based   purchasing model.
 Review resource limits. Resource limits for singe databases in each pricing tier are also
 known as   service objectives . For more information, see   vCore-based single database
 resource limits . For elastic pool resource limits, see   vCore-based elastic pool resource
 limits .
 Review the   default max degree of parallelism (MAXDOP) , and configure it as needed based
 on a migrated or expected workload.
 ＂
Recommendation   Benefit
 Apply   performance recommendations   to optimize your
 SQL Database or address workload problems.
 Use these recommendations to improve
 database performance.
 Configure   automatic tuning   to automatically optimize
 your database performance. Automatic tuning is a
 feature that monitors queries, adapts to changing
 workloads, and applies tuning recommendations
 automatically.
 Continuous performance tuning based on AI
 and machine learning can optimize
 performance and stabilize workloads.
 Use the   query store   to help optimize the performance
 of your queries. The query store helps you quickly find
 performance differences that query plan changes
 cause, which simplifies performance troubleshooting.
 The query store continuously collects detailed
 information about all queries. This capability
 simplifies troubleshooting query performance
 because you can use this information to quickly
 diagnose and address query performance
 problems.
 Use the   query performance insight   tool to identify the
 top resource-consuming and long-running queries in
 your workload. Query performance insight provides
 details about database queries by CPU, duration, and
 Query performance insight provides deep
 insight into database query metrics such as
 CPU, duration, and implementation count. This
 Optimize workload design and application code for performance:   Consider offloading
 read-only actions to   read-only replicas .
 Applications that connect to SQL Database should use the latest connection providers, for
 example the latest   OLE DB driver   or   ODBC driver .
 Use connection pooling within your application code. Connection pooling significantly
 reduces the overhead of establishing new connections. Most drivers, like ADO.NET, enable
 it by default.   Monitor Azure SQL Database   connection performance and resource usage to
 identify bottlenecks, such as excessive idle connections or insufficient pool limits.
 When you use elastic pools, familiarize yourself with   resource governance .
 ＂
 Evaluate auditing scope:   For large OLTP workloads or environments with many databases,
 consider using database-level auditing instead of server-level auditing. Server-level
 auditing consolidates logs into a single folder, which can degrade performance.
 ＂
 Prefer native SQL functions:   You can improve query performance by reducing application
 processing overhead while providing SQL standard compliance. This is a concern for
 international applications that require Unicode support.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 implementation count. And you can view the history of
 resource usage.
 feature reduces the time that you spend
 troubleshooting database performance.
 Use built-in tools to   diagnose and troubleshoot high
 CPU usage . These tools can help identify the causes of
 high CPU usage and optimize Transact-SQL queries.
 Properly tuned applications and databases lead
 to more efficient operations and potentially
 lower costs.
 Understand how   blocking   and   deadlocking   problems
 affect your database performance.
 Resolving blocking and deadlocking problems
 helps your database operate more efficiently,
 eliminates bottlenecks, and improves
 performance.
 Review the Azure portal usage reporting, and scale
 single databases   or   elastic pools   as appropriate.
 Regularly review usage reports to ensure that
 you use your resources efficiently. This practice
 helps identify underused resources, which can
 reduce costs.
 Use   in-memory database objects   to enhance the
 performance of your workloads in scenarios like high-
 performance, online transaction-processing
 applications and real-time analytics.
 In-memory technologies enable you to improve
 the performance of your workload and
 potentially reduce database costs.
 Azure provides an extensive set of built-in policies related to SQL Database. A set of Azure
 policies can audit some of the preceding recommendations. For example, you can check
 whether:
 Microsoft Entra-only authentication is enabled by default during creation.
 Zone redundancy is enabled to enhance availability and resilience.
 Long-term, geo-redundant backup should be enabled for Azure SQL databases.
 Setting the minimal TLS version to 1.2 improves security by ensuring that SQL Database
 can only be accessed from clients that use TLS 1.2. Don't use earlier versions of TLS
 because they have well-documented security vulnerabilities.
 SQL servers should have auditing enabled to ensure that you capture the operations
 performed against your SQL assets.
 For comprehensive governance, review the built-in definitions for SQL Database policies that
 are listed in   Azure Policy built-in definitions .
 Azure policies
 Azure Advisor recommendations
Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Foundational architecture that demonstrates the key recommendations:   Baseline highly
 available zone-redundant web application .
 Tutorial: Secure a database in SQL Database
 SQL Database features
 Resolve Transact-SQL differences during migration to SQL Database
 Azure Database Migration Guides
 Video: Data exposed
 Last updated on   01/21/2026

---
## 🔗 Related Context Links

* **Pillars**: [Reliability](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/reliability.md) | [Security](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/security.md) | [Performance Efficiency](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/performance_efficiency.md)
* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
