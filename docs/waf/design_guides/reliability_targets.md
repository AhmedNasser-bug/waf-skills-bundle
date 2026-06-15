---
title: "Related link"
date: "11/15/2023"
source_range: "L3322-L4744"
---

# Related link

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L3322-L4744)

 Related link
 Reliability checklist
 Reliability checklist
Recommendations for defining
 reliability targets
 Article   •   08/20/2024
 Applies to this Azure Well-Architected Framework Reliability checklist
 recommendation:
 RE:04   Define reliability and recovery targets for the components, the flows, and the
 overall solution. Visualize the targets to negotiate, gain consensus, set expectations,
 and drive actions to achieve the ideal state. Use the defined targets to build the
 health model. The health model defines what healthy, degraded, and unhealthy
 states look like.
 This guide describes the recommendations for defining availability and recovery target
 metrics for critical workloads and flows. You should derive reliability targets from
 workshop exercises with business stakeholders. Then refine those targets by monitoring
 and testing your workloads.
 Set realistic expectations with your internal stakeholders about workload reliability. Then
 they can use contractual agreements to communicate those expectations to customers.
 Realistic expectations also help stakeholders understand and support your architectural
 design decisions and know that you're designing to optimally meet the targets that you
 agree on.
 Consider using the following metrics to quantify your business requirements.
 Term   Definition
 Service-level
 objective (SLO)
 A measure of the performance and reliability of a workload or application. An
 SLO is a specific, measurable target that you set for particular customer
 interactions. It's a target that you set for your workload or application based
 on the quality of service that your customers expect to receive.
 Service-level
 indicator (SLI)
 A quantitative measurement of a particular aspect of a service's performance.
 You can use an SLI to measure your workload's compliance with an SLO.
 Service-level
 agreement
 (SLA)
 A contractual agreement between the service provider and the service
 customer. Failure to meet the agreement might have financial consequences
 for the service provider.
 ﾉ   Expand table
 ﾉ   Expand table
Term   Definition
 Mean time to
 recover (MTTR)
 The time taken to restore a component after a failure is detected.
 Mean time
 between failure
 (MTBF)
 The duration for which the workload can perform the expected function
 without interruption until it fails.
 Recovery time
 objective (RTO)
 The maximum acceptable time that an application can be unavailable after an
 incident.
 Recovery point
 objective (RPO)
 The maximum acceptable duration of data loss during an incident.
 Reliability targets represent the desired quality goal of a workload,   as promised to its
 users and the business stakeholders. That goal includes both availability and
 recoverability of the workload. Keep in mind that reliability targets differ from
 performance targets, but you should include performance targets in reliability targets.
 Consider the following reliability targets:
 Availability targets   define the quality standards for a system to remain accessible
 and functional. If it doesn't meet these standards, the system is considered
 unreliable. Use SLOs to help check whether your system meets these standards.
 Business and technical stakeholders collaborate to set realistic SLOs and consider
 factors like comparative analysis, user experience, and the workload profile.
 Correctness targets   ensure that the workload properly performs its functions with
 consistent quality. To measure correctness, quantify the workload's indicators so
 that you can combine them into a unified, objective score.
 Recovery targets   correspond to RTO, RPO, MTTR, and MTBF metrics, which
 quantify the effectiveness of your plans and testing for business continuity and
 disaster recovery.
 To set reliability targets, business stakeholders define broad requirements. Then,
 technical experts assess the current state of the workload and work towards achieving
 and maintaining targets through monitoring and alerts. Both parties must agree on
 realistic targets.
 Identify and score user and system flows   based on their importance to your business
 requirements. Use these scores to guide the design, review, testing, and incident
 Key design strategies
management of your workload. Set reliability targets for these flows, and understand
 that failing to meet those targets can significantly affect your business.
 Tradeoff : You might have a gap between the technical limits of your system
 and its business impact, like throughput versus transactions per second. Bridging
 this gap can be tough. Aim for a practical and cost-effective solution instead of
 overengineering.
 The overall SLO of a workload reflects the   holistic quality, including all its
 dependencies.   A mature declaration of the SLO should indicate the overall business
 target for that workload, not just a composite of those dependencies. For example, if
 customers expect 99.99% availability, the overall SLO should aim for that goal, even if
 one part only achieves 99.80%.
 Stakeholders evaluate the customer experience and consider how downtime affects
 revenue. They compare this loss to the cost of designing and operating the business
 flow. Decision makers then decide if they should spend more money on reliability to
 avoid revenue loss and maintain their reputation.
 Workload owners   use financial goals to determine objectives.   Business requirements
 map to measurable metrics. The goal is to identify a set of factors that influence the
 quality of the customer experience.
 Workload architects   make many technical decisions based on SLOs.   SLOs can:
 Serve as critical input into architectural decisions when you consider other
 dependencies.
 Provide a near real-time view and shared understanding of the health of a
 workload to enable objective discussions. They also help the workload team
 prioritize efforts to improve reliability and develop new features.
 Act as a primary signal for deployment operations, which drives automated
 rollback if problems occur and provides validation that the changes achieve the
 expected improvements to the customer experience.
 Speed up remediation and recovery by focusing on objectives, drive automated
 notification of problems to customers, and build trust between teams in your
 organization.
 Set availability objectives
Every SLO targets a specific quality criteria. Consider these common SLOs for reliability.
 This list isn't exhaustive. Add SLOs based on your business requirements.
 Success rate   measures the success of requests and processes relative to those that
 return an error or fail their task.
 Latency   measures the time between when a request for an operation is initiated
 and when the result is available or the process is complete.
 Capacity   measures concurrent usage, such as the number of throttling-based
 responses.
 Availability   measures uptime from the perspective of customers.
 Throughput   measures the minimum data transfer rate during a certain amount of
 time. Throughput is measured as a data-rate unit, such as transactions per second
 ）   Important
 You must know the difference between SLAs and SLOs. Although SLAs and SLOs
 might use or even present similar data, their intent is different. An SLA is a formal
 contract between an organization and its customers, and it has direct financial and
 legal implications if the organization fails to deliver on its promise. Organizations
 use SLOs to evaluate whether the potential downtime is within the tolerable limits.
 SLOs and SLAs share a business relationship and should be independently
 controlled. If the SLA serves as a business tactic, the organization might
 intentionally set it to a high value based on the business owner's goals. Conversely,
 SLOs can be higher. Consider mission-critical workloads as an example. This
 workload class can't afford long downtimes because the effects, including financial
 loss and even threats to human safety, are significant. Therefore, SLOs typically
 target 99.999% uptime, commonly referred to as the   five nines . If SLOs don't meet
 those targets, organizations must react quickly to mitigate failures and prevent the
 outcomes of a failed SLA.
 The   example   in this article sets a high SLA to support business goals.
 Cloud platform and technology providers publish SLAs on their offerings. You
 should consider the SLAs as part of the SLO calculation, but you shouldn't use them
 as is without understanding the SLA's scope of coverage. For more information, see
 Assess the impact of Microsoft SLAs .
 Consider common SLOs and influencing factors
(TPS) or requests per second (RPS).
 Understand the scenarios and tolerances for your workload on Azure. Both Azure
 services and application components affect the workload SLO. Combine responses from
 the following table to derive the overall SLO. Use these questions as examples to
 evaluate the workload component's utility.
 Component
 characteristics
 Customer interaction   Other factors
 - Does it expose
 request or response
 APIs?
 - Does it have   query
 APIs ?
 - Is it a   compute
 component?
 - Is it a   job
 processing
 component?
 -   Control plane and
 management plane access
 for public-facing Azure
 services.
 -   Data plane access , for
 example create, read, update,
 and delete (CRUD)
 operations.
 - Does your   release process   involve
 downtime?
 - What's the likelihood of   introducing
 bugs ? If the workload integrates with
 other systems, you might need to
 consider integration bugs.
 - How do   routine operations   like
 patching affect the availability target?
 Have you factored in partner
 dependencies?
 - Is your   staffing   sufficient to support
 constant emergency and emergency
 backup on-call rotation?
 - Does the application have   noisy
 neighbors   outside of your scope of
 control that can potentially cause
 disruptions?
 You can set SLOs at various levels, such as for each application, workload, or a specific
 flow, in your system. Set level-specific SLOs so that you can customize SLOs based on
 each component's importance.
 In software as a service (SaaS) solutions, measure SLOs per customer to optimize each
 customer's experience. Customers might have different infrastructure resources in their
 segments. For such cases, a system-wide SLO that aggregates all resources across
 customer segments might not make sense. Instead, measure SLOs that align with each
 customer's specific context. For more information, see   Tenancy models for a multitenant
 solution .
 ﾉ   Expand table
 Determine the SLO scope
 Define composite SLO targets
SLOs must be   measurable   and   measured within an observability window .
 SLOs are often percentages like 99.90%, but they can also be statements. Use both
 methods to get a numerical value that includes all factors.
 An SLO consists of measurable SLIs that define acceptable factors. SLIs are metrics with
 a set threshold that can be alerted. You can collect them from a platform or an
 application. Different components emit relevant SLIs. When you choose SLIs, consider
 factors that influence the SLO.
 For example, to calculate the SLO for a flow that uses a response and request API,
 measure server latency and request-processing time. Throughput and error rates don't
 apply to continuous compute environments like virtual machines (VMs), scale sets, or
 Azure Batch.
 For control plane access, consider error rates and latency for API responses and long-
 running operations like resource creation. Data plane access depends on the APIs used,
 each with their own SLO targets.
 A good SLI shows when you might breach an SLO. It's usually measured in percentiles.
 Here are some commonly used percentiles and the estimated time of noncompliance to
 the expected availability.
 Objective   Noncompliance per
 week
 Noncompliance per
 month
 Noncompliance per
 year
 99%   1.68 hours   7.20 hours   3.65 days
 99.90%   10.10 minutes   43.20 minutes   8.76 hours
 99.95%   5 minutes   21.60 minutes   4.38 hours
 99.99%   1.01 minutes   4.32 minutes   52.56 minutes
 99.999%   6 seconds   25.90 seconds   5.26 minutes
 ﾉ   Expand table
 ）   Important
 A composite SLO value is a product distribution of the contributing factors.
 An example composite SLO is 99.95% × 99.99999% = ~99.95%.
 When you create composite SLOs for different flows, consider their varying
 criticality and relevance. Flows might have components that you deem as
A Microsoft SLA provides insight into the availability of areas that Microsoft commits to.
 SLAs don't guarantee an offering as a whole . When you evaluate SLAs, have a good
 understanding of the coverage that's provided around the published percentile.
 Consider Web Apps, a feature of Azure App Service. The feature is considered available
 when it returns a   200 OK   status in a given use case. Within that specific context and
 timeframe, it doesn't cover a financially backed guarantee on the availability of features
 like Easy Auth or slot switching. You should consider areas that aren't mentioned
 explicitly in the agreement as available by the platform's best effort.
 So, if your workload relies on deployment slots, you can't derive your SLO solely from
 the App Service SLA. As a workload team, you need to hedge and predict the uptime
 availability. However, this prediction can be uncertain, which is why closely tying your
 SLO to the platform's SLA can be problematic.
 Consider another example. If Azure Front Door has 99.99% availability, your design must
 adhere to specific criteria that's published in the agreement. For example, your back end
 must include storage, you need a   GET   operation that can retrieve a file of at least 50 KB
 in size, and you need to deploy agents across multiple places in at least five
 geographically diverse locations. This narrow use case of Azure Front Door doesn't
 guarantee features like caching, routing rules, or a web application firewall. These
 aspects fall outside the scope of the SLA.
 From a reliability perspective, multiregion deployment is an implementation of the
 principle of redundancy. The goal is to mitigate the risk of a regional outage or
 noncritical and omit from your calculations. You can justify their omission based on
 whether their brief unavailability affects the customer's experience. In some cases, a
 component might not be relevant to the use case that you consider for the SLO.
 You can omit these components from the calculation, too.
 The same principle applies to operations. Certain operations might introduce risks
 or affect the SLO, and others are insignificant. The decision should be explicit and
 built on consensus.
 For an illustrative example of how to define and measure SLOs and SLIs, see the
 Example   section.
 Assess the impact of Microsoft SLAs
 Implement multiregion targets
degraded performance. This strategy, when properly designed, can improve SLOs
 because it adds a secondary region for failover purposes.
 There are two main use cases:
 High availability pattern, in which you distribute a load across regions for more
 capacity. High availability doesn't restrict workload users to a region, and the entire
 system's performance contributes to the SLO.
 Bulkhead pattern, in which you restrict customers to specific regions to segment
 them. In such cases, treat multiregion deployments as separate deployments, or
 stamps , in each region. Measure the health of each stamp separately, with the SLIs
 that are appropriate to your workload. Consider your overall workload's SLO based
 on the health of each stamp. If you can fail over between stamps, then your overall
 workload SLO is higher because a failure in one stamp is recoverable through a
 failover to another stamp.
 Tradeoff : Determine whether the risk reduction is worth the added complexity.
 Multiregion targets also introduce operational complexities, such as coordinating
 deployments, ensuring data consistency, and handling latency. Those operations are
 significant during recovery. Your team should weigh these complexities against the
 increased resiliency.
 Pay attention to how much redundancy you need to meet high SLOs. For example,
 Microsoft guarantees higher SLAs for multiregion deployments of Azure Cosmos DB
 than it guarantees for single-region deployments.
 Definitions for realistic recovery targets, like RTO, RPO, MTTR, and MTBF metrics, rely on
 your   failure mode analysis   and your plans and testing for business continuity and
 disaster recovery . When you define these targets, factor in the platform-provided
 recovery guarantees. Microsoft publishes RTO and RPO guarantees only for some
 products, like   Azure SQL Database .
 Before you finish this work, discuss aspirational targets with stakeholders, and ensure
 that your architecture design supports the recovery targets to the best of your
 understanding. Clearly communicate to stakeholders that any flows or entire workloads
 that aren't thoroughly tested for recovery metrics shouldn't have guaranteed SLAs.
 Make sure that stakeholders understand that recovery targets can change over time as
 workloads are updated. The workload can become more complex as you add customers
 Define recovery metrics
or as you adopt new technologies to improve the customer experience. These changes
 can increase or decrease your recovery metrics.
 When you define recovery targets, define thresholds to initiate a recovery. For example,
 if a web node is unavailable for more than five minutes, automatically add a new node
 to the pool. Define thresholds for all components, and consider what the recovery for a
 specific component involves, including the effect on other components and
 dependencies. Your thresholds should also account for   transient faults   to ensure that
 you don't start recovery actions too quickly. Document and share with the stakeholders
 the potential risks, like data loss or session interruptions for customers, of recovery
 operations.
 Use the data that you gather for your reliability targets to build your health model for
 each workload and the associated critical flows. A health model defines   healthy ,
 degraded , and   unhealthy   states for the flows and workloads. When the state changes,
 the model should alert the responsible parties. For detailed design considerations and
 recommendations, see   Health modeling guidance .
 To keep your operations teams and workload stakeholders informed, create a
 visualization that reflects the real-time status and overall trends of the workload health
 model. Discuss visualization solutions with the stakeholders to ensure that you deliver
 information that they value and that's easy to consume. They might also want to see
 generated reports weekly, monthly, or quarterly.
 Azure SLAs provide the Microsoft commitments for uptime and connectivity. Different
 services have different SLAs, and sometimes products within a service have different
 SLAs. For more information, see   SLAs for online services   .
 The Azure SLA includes procedures for obtaining a service credit if your workload
 doesn't meet the SLA, along with definitions of availability for each service. That aspect
 > [!NOTE]
 MTBF can be challenging to define and guarantee. Platform as a service (PaaS) or
 SaaS models can fail and recover without any notification from the cloud provider,
 and the process can be completely transparent to you or your customers. If you
 define targets for this metric, cover only components that are under your control.
 Monitor and visualize the targets
 Azure facilitation
of the SLA acts as an enforcement policy.
 Explore the Azure Monitor   dashboards   for your visualization system.
 Contoso, Ltd. is designing a new mobile experience for their event ticketing system.
 Here's the high-level architecture.
 The Grafana logo is a trademark of its respective company. No endorsement is implied by
 the use of this mark.
 Here are some components that illustrate the concept of SLO definition. There are
 components in this architecture that aren't included in the following list. For example,
 even though Key Vault is part of the critical request flow, it isn't part of the response use
 case. If Key Vault is unavailable, the application continues to function by using secrets
 that are loaded during startup. However, if the application needs to scale, Key Vault
 availability becomes critical because new nodes need to be loaded with secrets. In this
 example, scaling operations aren't considered. Other components are omitted for
 brevity.
 Example
 Azure Pipelines
 Azure Monitor
 Logs   workspace   Private endpoints
 Application
 Insights
 Azure Managed
 Grafana
 Various managed
 identities
 Diagnostics
 settings
 
 Components
Azure Front Door   is the single point of entry that exposes an API that customers
 use to send requests.
 Azure Container Apps   is the environment that the workload team owns and uses
 to run business logic for the application.
 SQL Managed Instance   is owned and managed by another team and is a critical
 dependency of the workload.
 Azure Private Link   provides private connectivity between Azure Front Door and
 Container Apps deployments. SQL Managed Instance is also exposed to the
 application through a private endpoint.
 In this architecture, the API team defines an initial SLO target for critical flows in the
 application. They adopt the strategy that's described in   Factors that influence SLOs . They
 aim to define objectives that cover the core functionality without overly emphasizing
 supplemental features. They measure the health of three critical user flows, which
 involve all core cloud functionalities and execute code across deployments. However,
 these flows don't cover all of the code or data access. Here are the influencing factors.
 Azure availability SLO:   The financial commitment SLA for Azure serves as a proxy
 to assess platform reliability.
 Azure
 component
 Applicable SLA coverage   Not covered by
 SLA
 Adjusted
 SLO
 Azure Front
 Door
 99.99% for successful HTTP   GET
 operations
 Caching, rules
 engine
 99.98%
 Container
 Apps
 99.95% based on deployed apps that
 are reachable by the built-in ingress
 Autoscaling, token
 store capabilities
 99.95%
 SQL Managed
 Instance
 99.99% based on the connection to the
 SQL Server instance
 Performance, data
 retention
 99.80%
 Private Link   99.99% based on whole minutes when
 the private endpoint network didn't
 accept traffic or when traffic didn't flow
 between the endpoint and the Private
 Link service
 Individual failures
 lasting less than
 one minute
 99.99%
 Calculate a composite SLO
 ﾉ   Expand table
The adjustment is based on several factors that depend on the workload team's
 promise to their objectives. One factor might be confidence in the platform's
 capability based on prior experience. For example, for Container Apps and Private
 Link, the team feels comfortable taking the SLA value as is.
 There are also nuanced factors. For example, the team lowers the SLO value for
 SQL Managed Instance to 99.80% to account for potential failures in their data
 operations, such as schema changes and taking backups.
 The team sets the composite SLO by calculating the impact of individual, adjusted
 SLO values. This value is 99.72%.
 There are other contributing factors. The architecture relies on Azure networking
 components like virtual networks and network security groups (NSGs) that don't
 have a published SLA. The workload team decides to consider those factors with
 99.99% availability for each component.
 A composite SLO based on predicted platform availability: 99.68% per month.
 Application code SLO:   The team acknowledges that bugs in their application code
 or stored procedures can affect system availability, and they allocate one hour of
 monthly downtime to account for code-related errors.
 They use common   downtime percentiles   to estimate the SLO for individual factors
 like code defects, scaling problems, and other code-related considerations.
 A composite SLO based on code and data availability: 99.86% per month.
 Resource and application configuration SLO:   The team recognizes that cloud
 resources and application code must be properly configured. This target includes
 setting up autoscaling rules, deploying NSG rules, and selecting the correct size of
 SKUs. To account for configuration errors, they budget 10 minutes of monthly
 downtime, which is about 99.98% availability.
 A composite SLO based on configuration availability: 99.95% per month.
 Operations SLO:   The workload team develops good DevOps culture by following
 Well-Architected Framework principles for Operational Excellence. They deploy
 cloud resources, configuration, and code every sprint.
 The team considers deployments to be a risk because they can destabilize a
 running system. There might be errors as a result of TLS certificate updates, DNS
 changes, or tool errors. The team also considers potential downtime caused by
emergency fixes. They budget a total of 20 minutes of monthly downtime, which is
 approximately 99.95% availability.
 Maintenance windows are designated time periods during which system
 maintenance or updates occur. The API is mostly unused for approximately four
 hours each day. To reduce the risk of unavailability, the team can schedule
 maintenance tasks during those less-active hours. This approach leads to a higher
 SLO, but the team decides not to include the maintenance window as part of their
 SLO.
 A composite SLO based on operations availability: 99.95% per month.
 External dependencies SLO:   The team considers SQL Managed Instance as the
 primary dependency, which already has a 99.80% availability factored into the
 overall platform availability. No other external dependencies are considered.
 A composite SLO based on external dependencies: Not applicable.
 The overall composite SLO target is set at 99.45%, which is equivalent to
 approximately four hours of downtime per month.
 To meet the SLO target of only four hours of unavailability per month, the workload
 team establishes an on-call rotation. Both customer support and synthetic transaction
 monitoring can invoke on-call site reliability engineering (SRE) support to promptly start
 recovery steps to address SLO problems.
 The SLA for the workload is 99.90% availability per month.
 The workload team's legal and finance departments set the SLA for the workload at
 99.90% availability per month, which exceeds the SLO target of 99.45%. They make this
 decision after they analyze financial payouts versus projected customer growth based
 on an attractive SLA. The SLA covers two core user flows and includes performance
 considerations, not just availability. It's a calculated risk taken by the business team to
 benefit the business, and the engineering team is aware of the commitment.
 Determine the overall composite SLO result
 Set the workload SLA
 Set the correctness SLO
Feedback
 Was this page helpful?
 The application's core user flows must be available and usably, or even competitively,
 responsive. The team sets a response time SLO specifically for the API, excluding client
 processing time and internet network traversal. They evaluate this SLO only during
 periods of availability. They choose the 75th percentile as both the SLO target and the
 performance measurement, which captures the typical customer experience and
 excludes worst-case scenarios.
 Health modeling and observability of mission-critical workloads on Azure
 Refer to the complete set of recommendations.
 Related links
 Reliability checklist
 Reliability checklist
    Yes      No
Architecture strategies for designing for
 redundancy
 09/09/2025
 Applies to this Azure Well-Architected Framework Reliability checklist recommendation:
 RE:05   Add redundancy at different levels, especially for critical flows, to help meet your reliability
 targets. Consider redundant infrastructure components such as compute and network, and
 multiple instances of your solution.
 This guide describes the recommendations for adding redundancy throughout critical flows at
 different workload layers, which optimizes resiliency. Meet the requirements of your defined
 reliability targets by applying the proper levels of redundancy to your compute, data,
 networking, and other infrastructure tiers. Apply this redundancy to give your workload a
 strong, reliable foundation to build on. When you build your workload without infrastructure
 redundancy, there's a high risk of extended downtime because of   potential failures .
 Definitions
 Term   Definition
 Redundancy   The implementation of multiple identical instances of a workload component.
 Region   An   Azure datacenter location .
 Polyglot
 persistence
 The concept of using different storage technologies by the same application or
 solution to take advantage of the best capabilities of each component.
 Data
 consistency
 The measure of how in sync or out of sync a given dataset is across multiple stores.
 Partitioning   The process of physically dividing data into separate data stores.
 Shard   A horizontal database partitioning strategy that supports multiple storage instances
 with a common schema. Data isn't replicated in all instances.
 In the context of reliability, use redundancy to contain problems that affect a single resource
 and ensure that those problems don't affect the reliability of the entire system. Use the
 information that you identified about your critical flows and reliability targets to make
 informed decisions that are required for each flow's redundancy.
 ﾉ   Expand table
 ﾉ   Expand table
For example, you might have multiple web server nodes that run at once. If the flow that they
 support is critical, all nodes might need replicas that can accept traffic immediately if a
 problem affects the entire pool, such as a full datacenter outage. Alternatively, because large-
 scale problems are rare and it's costly to deploy an entire set of replicas, you might deploy a
 limited number of replicas so that the flow operates in a degraded state until you resolve the
 problem.
 When you design for redundancy in the context of performance efficiency, distribute the load
 across multiple redundant nodes to ensure that each node performs optimally. In the context
 of reliability, build in spare capacity to absorb failures or malfunctions that affect one or more
 nodes. Ensure that the spare capacity can absorb failures for the entire time that's needed to
 recover the affected nodes. With this distinction in mind, both strategies need to work
 together. If you spread traffic across two nodes for performance and they both run at 60%
 utilization and one node fails, your remaining node is at risk of becoming overwhelmed
 because it can't operate at 120%. Spread the load out with another node to ensure that your
 performance and reliability targets are upheld.
 Trade-offs:
 More workload redundancy equates to more costs. Carefully consider adding
 redundancy and regularly review your architecture to ensure that you're managing
 costs, especially when you use overprovisioning. When you use overprovisioning as a
 resiliency strategy, balance it with a well-defined   scaling strategy   to minimize cost
 inefficiencies.
 There can be performance trade-offs when you build in a high degree of redundancy.
 For example, resources that spread across availability zones or locations can affect
 performance because you have to send traffic over high-latency connections between
 redundant resources, like web servers or database instances.
 Different flows within the same workload might have different reliability
 requirements. Flow-specific redundancy designs can potentially introduce complexity
 into the overall design.
 A low-latency redundancy design means that you accept the risk of losing those
 components in the event of a large-scale event, like a geographic disaster, that takes
 all instances offline. A geo-distant disaster recovery (DR) environment helps mitigate
 this risk but increases costs.
 Prefer serverless and fully managed services to reduce
 operational burden
Take advantage of   serverless   , software as a service (SaaS), and platform as a service (PaaS)
 solutions to easily add redundancy to your workload without needing to manage data
 replication or failover operations. These services implement redundancy transparently, which
 removes the operational burden of designing and maintaining your own redundancy
 mechanisms. When you evaluate service options, prioritize managed services that handle
 redundancy automatically over infrastructure-based approaches that require manual
 redundancy configuration.
 Azure managed services provide redundancy through different models. Each model provides
 varying levels of abstraction and operational simplicity.
 Global services with built-in redundancy:   Services like Microsoft Entra ID, Azure DNS, and
 Azure Key Vault operate as global services with automatic redundancy across multiple regions.
 These services provide inherent resilience without requiring any redundancy configuration from
 you. They automatically handle failover and recovery scenarios transparently.
 Abstracted capacity models:   Offerings like Azure Cosmos DB, Azure Databricks, and Azure
 OpenAI managed endpoints abstract the underlying infrastructure complexity behind capacity
 units, DTUs, or other logical metrics. These services automatically distribute your workload
 across multiple instances, zones, and regions while presenting a simplified billing and
 management model. You specify capacity requirements instead of managing individual
 redundant instances.
 When you architect your solution, evaluate whether a managed service option exists for each
 component before you implement infrastructure-based redundancy. Managed services reduce
 your operational overhead and often provide more robust redundancy implementations than
 custom solutions, though they might involve trade-offs in control and potentially higher costs
 for each unit of capacity.
 Deploy multiple instances of your infrastructure components and services to achieve the
 resilience that your workload needs. This fundamental redundancy strategy ensures that if one
 instance fails, other instances can continue to handle the workload. You can achieve multiple
 instances through different approaches. Some scenarios require you to manually configure
 redundancy by deploying multiple resources individually, such as multiple Azure ExpressRoute
 circuits or configuring Azure Traffic Manager in multiple regions. Other services are designed to
 support multiple instances directly, such as setting Azure Virtual Machine Scale Sets to five
 instances or configuring Azure App Service to run 10 instances. When possible, prefer services
 that provide built-in support for multiple instances and autoscaling capabilities because they
 simplify redundancy management and can respond to both reliability and performance needs.
 Build redundancy into your workload with multiple
 component instances
When you deploy redundant infrastructure components, determine how many instances of
 each component satisfy your reliability targets. Consider whether you need multiple instances
 of all components or only specific critical components, and determine the geographical
 distribution of those instances to meet your resilience requirements. When you deploy
 redundant infrastructure, consider the following recommendations.
 Compute resources:
 Prefer services that have support for redundancy built-in. These services allow you to
 specify the number of instances that you need and might handle the distribution and
 management of those instances for you.
 Keep your compute layer   clean of any state   because individual nodes that serve requests
 might be deleted, faulted, or replaced at any time.
 Design and test your scaling strategy to match your redundancy approach.
 Data resources:
 Replicate data across geographical regions to provide resilience to regional outages and
 catastrophic failures.
 Understand the built-in   replication and redundancy capabilities of the stateful platform
 services   that you use.
 Determine whether synchronous or asynchronous data replication is necessary for your
 workload's functionality. For more information, see   Recommendations for using
 availability zones and regions .
 Distribute data geographically, as supported by your service, to minimize the effect of
 geographically localized failures.
 Automate failover after a database instance failure. You can configure automated failover
 in multiple Azure PaaS data services. Automated failover isn't required for data stores that
 support multi-region writes, like Azure Cosmos DB. For more information, see
 Recommendations for designing a DR strategy .
 Use the best   data store   for your data. Embrace polyglot persistence or solutions that use
 a combination of data store technologies. Data includes more than just persisted
 application data. It also includes application logs, events, messages, and caches.
 Consider data consistency requirements and use   eventual consistency   when requirements
 allow it. When data is distributed, use appropriate coordination to enforce strong
 consistency guarantees. Coordination can reduce your throughput and make your
 systems tightly coupled, which can make them weaker. For example, if an operation
updates two databases, instead of putting it into a single transaction scope, it's better if
 the system can accommodate eventual consistency.
 Partition data for availability.   Database partitioning   improves scalability and it can also
 improve availability. If one shard goes down, the other shards are still reachable. A failure
 in one shard only disrupts a subset of the total transactions.
 If sharding isn't an option, you can use the   Command Query Responsibility Segregation
 (CQRS) pattern   to separate your read-write and read-only data models. Add more
 redundant read-only database instances to provide more resilience.
 Networking resources:
 Decide on a reliable and scalable network topology. Use a hub-and-spoke model or an
 Azure Virtual WAN model to help you organize your cloud infrastructure into logical
 patterns that make your redundancy design easier to build and scale.
 Select the appropriate   network service   to balance and redirect requests within or across
 regions. Use global or zone-redundant load balancing services when possible to meet
 your reliability targets.
 Ensure that you have allocated sufficient IP address space in your virtual networks and
 subnets to account for planned usage, including scale-out requirements.
 Ensure that the application can scale within the port limits of the chosen application
 hosting platform. If an application initiates several outbound Transmission Control
 Protocol (TCP) or User Datagram Protocol (UDP) connections, it might exhaust all
 available ports and cause poor application performance.
 Choose SKUs and configure networking services that can meet your bandwidth and
 availability requirements. A VPN gateway's throughput varies based on their SKU. Support
 for zone redundancy is only available for some load balancer SKUs.
 Ensure that your design for handling Domain Name System (DNS) is built with a focus on
 resilience and supports redundant infrastructure.
 Beyond redundancy for individual infrastructure components and services, extend your
 redundancy strategy to the workload level by deploying multiple instances of your entire
 workload or logical groups of resources. Follow the   Deployment Stamps design pattern   to
 create repeatable, self-contained units that include all the resources required to deliver your
 workload to a specific subset of users or requirements.
 Use the Deployment Stamps pattern to streamline your
 redundancy approach
Deployment stamps represent a shift from component-level to workload-level redundancy.
 Each stamp serves as a complete unit of scale containing all necessary resources—compute,
 storage, networking, and dependencies—that can operate independently. This approach
 provides key benefits including isolated failure domains that contain blast radius, horizontal
 scaling through additional stamp deployment instead of individual component scaling, flexible
 segmentation by geography or requirements, and simplified operations through identical
 repeatable units.
 Whether you deploy stamps in an active-active model (where all stamps actively serve traffic
 simultaneously) or active-passive model (where one stamp serves traffic while others remain on
 standby), design each stamp to be a complete, self-sufficient deployment that can handle its
 designated workload independently.
 Active-active deployments maximize service availability by running multiple instances of a
 workload simultaneously, each actively handling traffic. This setup ensures immediate failover,
 eliminates downtime, and optimizes resource use by keeping all instances productive. If one
 instance fails, traffic is automatically rerouted to healthy instances without disrupting service.
 For example, an e-commerce platform during peak season can maintain seamless operations
 even if one deployment encounters problems. Active-active configurations are ideal for
 mission-critical workloads that require uninterrupted availability, but they have higher
 infrastructure costs and complexity. Advanced operational strategies are required to manage
 multiple live environments, ensure data consistency, and coordinate updates across all
 instances.
 The following sections describe configuration options for active-active deployments.
 Active-active at capacity:   Mirrored deployment stamps in two or more locations, each
 configured to handle production workloads for the location or locations that they serve
 and scalable to handle loads from other locations if a regional outage occurs.
 Networking:   Use   latency   or   weighted   global routing to spread traffic among locations.
 Data replication and consistency:   Use a globally distributed data store like   Azure
 Cosmos DB   for multi-region read and write capabilities. For relational databases, use
 readable replicas   with read-only connection strings.
 Advantage of this design:   Lower operating costs than an overprovisioned design.
 Disadvantage of this design:   Possible degradation of the user experience when scaling
 up to meet the demands of a full load if another location experiences an outage.
 Achieve zero downtime through active-active redundancy
Active-active overprovisioned:   Mirrored deployment stamps in two or more locations,
 each overprovisioned to handle production workloads for the location or locations that
 they serve and to handle loads from other locations if a regional outage occurs.
 Networking:   Use   latency   or   weighted   global routing to spread traffic among locations.
 Data replication and consistency:   Use a globally distributed data store like   Azure
 Cosmos DB   for multi-region read and write capabilities. For relational databases, use
 readable replicas   with read-only connection strings.
 Advantage of this design:   The most resilient design possible.
 Disadvantage of this design:   Higher operating costs than a scalable design.
 Common advantages of both designs:   High resiliency and low risk of full workload
 outage.
 Common disadvantages of both designs:   Higher operating costs and management
 burden because of various factors, including the necessity of managing the
 synchronization of application state and data.
 Active-passive deployment configurations provide a cost-effective way to ensure DR by
 running a primary instance that handles all traffic while keeping secondary instances idle but
 ready. These standby instances are activated only when the primary instance fails or undergoes
 maintenance. This approach minimizes resource usage while providing reliable failover
 capabilities.
 For example, a financial trading platform can use this setup to maintain service continuity. The
 primary system manages all transactions, while the secondary system remains synchronized in
 the background. If the primary system goes down, the secondary system quickly takes over and
 restores operations with minimal disruption. This approach balances reliability and cost, which
 makes it ideal for workloads that can tolerate brief recovery times without the complexity or
 expense of active-active deployments.
 Consider the following configuration options for active-passive deployments.
 Warm spare:   One primary location and one or more secondary locations. The secondary
 location is deployed with the minimum possible compute and data sizing and runs
 without load. This location is known as a   warm spare   location. After failover, the compute
 and data resources are scaled to handle the load from the primary location.
 Use an active-passive architecture design to provide DR
 resilience
Networking:   Use   priority   global routing.
 Data replication and consistency:   Replicate your database to your passive location
 and use the automatic failover capabilities of PaaS solutions like   Azure Cosmos DB   and
 Azure SQL Database .
 Advantage of this design:   Shortest recovery time among the active-passive designs.
 Disadvantage of this design:   Highest operating cost among the active-passive
 designs.
 Cold spare:   One primary location and one or more secondary locations. The secondary
 location is scaled to handle full load, but all compute resources are stopped. This location
 is known as a   cold spare   location. You need to start the resources before failover.
 Networking:   Use   priority   global routing.
 Data replication and consistency:   Replicate your database to your passive location
 and use the automatic failover capabilities of PaaS solutions like   Azure Cosmos DB   and
 SQL Database .
 Advantage of this design:   Lower operating costs than the warm spare design.
 Disadvantage of this design:   Longer recovery time than the warm spare design.
 Deploying workloads across nearby independent datacenters or datacenter sectors provides
 redundancy without compromising performance. By using geographically close but physically
 separate facilities, this setup ensures fault isolation with minimal latency impact. It provides the
 resilience of distributed infrastructure while maintaining the responsiveness of a single-site
 deployment. In Azure, availability zones provide this functionality. Availability zones are
 physically independent datacenters or datacenter sectors that are designed to let you easily
 deploy fault-tolerant, low-latency workloads.
 For latency-sensitive applications like real-time gaming, this approach enables seamless
 failover and uninterrupted user experience. Game servers distributed across local datacenters
 can instantly reroute traffic during outages, with transparent load balancing and near real-time
 data replication preserving gameplay continuity. However, this strategy does carry some risk
 because large-scale regional events can still affect all sites simultaneously.
 Distribute workloads across proximate independent
 infrastructure
 Strengthen fault tolerance with geo-distant deployments
Deploying across geographically distributed datacenters provides the strongest protection
 against large-scale disasters by spreading workloads across regions hundreds or thousands of
 miles apart. This approach ensures business continuity during events like natural disasters,
 infrastructure failures, or geopolitical disruptions that can affect entire metropolitan areas. In
 Azure, you can deploy workloads into regions, which are spread across the globe. When you
 use this design approach, choose regions that are close to your users but are geographically
 distant, such as West US and East US.
 For example, a global financial platform can maintain uninterrupted service by routing traffic to
 unaffected regions if one area experiences a major outage. This approach maximizes resilience
 and supports regulatory compliance across jurisdictions, but it introduces higher latency,
 complex data consistency requirements, and increased operational overhead. You must weigh
 these factors carefully against the benefits of global redundancy.
 The Azure platform helps you optimize the resiliency of your workload and add redundancy by
 doing the following actions:
 Helps you select the best Azure regions for your multi-region architecture with the   Select
 Azure Regions guide .
 Provides built-in redundancy with many PaaS and SaaS solutions, some of which are
 configurable.
 Provides global managed services like Microsoft Entra ID, Azure DNS, and Key Vault that
 implement redundancy transparently without requiring configuration.
 Allows you to design and implement intra-region redundancy by using   availability zones
 and inter-region redundancy.
 Provides zone-redundant compute solutions, like   Virtual Machine Scale Sets , which can
 automatically spread your compute evenly across availability zones when you deploy
 virtual machines (VMs).
 Provides replica-aware load balancing services like   Azure Application Gateway ,   Azure
 Front Door , and   Azure Load Balancer .
 Provides easily implemented geo-replication solutions like   active geo replication   for SQL
 Database. Implement   global distribution   and transparent replication by using Azure
 Cosmos DB. Azure Cosmos DB provides two options for   handling conflicting writes .
 Choose the best option for your workload.
 Provides point-in-time restore (PITR) capabilities for many PaaS data services.
 Azure facilitation
Mitigates port exhaustion via   Azure NAT Gateway   or   Azure Firewall .
 For internal name resolution scenarios, use Azure DNS private zones, which have built-in
 zone redundancy and geo redundancy. For more information, see   Azure DNS private
 zone resiliency .
 For external name resolution scenarios, use Azure DNS public zones, which have built-in
 zone redundancy and geo redundancy.
 The public and private Azure DNS services are global services that are resilient to regional
 outages because zone data is globally available.
 For hybrid name resolution scenarios between on-premises and cloud environments, use
 Azure DNS Private Resolver. This service supports zone redundancy if your workload is
 located in a region that supports availability zones. A zone-wide outage requires no
 action during zone recovery. The service automatically self-heals and rebalances to take
 advantage of the healthy zone. For more information, see   Resiliency in Azure DNS Private
 Resolver .
 To eliminate a single point of failure and achieve a more resilient hybrid name resolution
 across regions, deploy two or more Azure DNS private resolvers across different regions.
 DNS failover, in a conditional forwarding scenario, is achieved by assigning a resolver as
 your primary DNS server. Assign the other resolver in a different region as a secondary
 DNS server. For more information, see   Set up DNS failover by using private resolvers .
 For an example of a multi-region redundant deployment, see   Baseline highly available zone-
 redundant web application .
 The following diagram shows another example.
 DNS-specific Azure facilitation
 Example
To learn more about redundancy, see the following resources:
 Azure regions guide
 Azure Storage redundancy
 Zone-redundant storage
 SQL Database active geo-replication
 Configure replication between two managed instances
 Refer to the complete set of recommendations.
 
 Related links
 Reliability checklist
 Reliability checklist
Recommendations for designing a reliable
 scaling strategy
 05/29/2025
 Applies to this Azure Well-Architected Framework Reliability checklist recommendation:
 RE:06   Implement a timely and reliable scaling strategy at the application, data, and infrastructure
 levels. Base the scaling strategy on actual or predicted usage patterns and minimize manual
 intervention.
 This guide describes the recommendations for designing a reliable scaling strategy.
 Definitions
 Term   Definition
 Vertical scaling   A scaling approach that adds compute capacity to existing resources.
 Horizontal
 scaling
 A scaling approach that adds instances of a given type of resource.
 Autoscaling   A scaling approach that automatically adds or removes resources when a set of
 conditions is met.
 The system must be designed to be horizontally scalable. Avoid making assumptions about
 instance affinity. Don't design solutions that require that the code is always running in a
 specific instance of a process. When scaling a cloud service or website horizontally, don't
 assume that a series of requests from the same source are always routed to the same instance.
 ﾉ   Expand table
 ﾉ   Expand table
 > [!NOTE]
 Scaling operations can be static (regularly scheduled daily scaling to accommodate
 normal load patterns), automatic (an automated process in response to conditions being
 met), or manual (an operator performs a one-time scaling operation in reaction to an
 unanticipated load change). Both vertical and horizontal scaling can be performed via any
 of these methods. However, automatic vertical scaling requires additional custom
 automation development and can cause downtime depending on the resources being
 scaled.
For the same reason, design services to be stateless to avoid requiring a series of requests from
 an application to always be routed to the same instance of a service. When designing a service
 that reads messages from a queue and processes them, don't make any assumptions about
 which instance of the service handles a specific message. Autoscaling could start more
 instances of a service as the queue length grows. The   Competing Consumers pattern   describes
 how to handle this scenario.
 To use critical time in autoscaling decisions, it's helpful to have a library automatically add the
 relevant information to the headers of messages while they're sent and processed. One library
 that provides this functionality is   NServiceBus   .
 To design a reliable scaling strategy for your workloads, focus on identifying load patterns for
 the user and system flows for each workload that leads to a scaling operation. Here are
 examples of different load patterns and their corresponding scaling strategies:
 Static:   Every night by 11 PM EST, the number of active users of your application falls
 below 100, and the CPU utilization for the app servers drops by 90% across all nodes. To
 handle this, you can schedule the scale down of your compute nodes to the minimum
 count (2) between 11 PM and 6 AM EST.
 Dynamic, Regular, and Predictable:   Every Monday morning, 1000 employees across
 multiple regions sign in to the ERP system. To manage this, you can schedule the scale-
 out of your compute nodes to the normal daily capacity before the first region starts
 work.
 Dynamic, Irregular, and Predictable:   A product launch happens on the first day of the
 month, and there's historical data from previous launches on how the traffic increases in
 these situations. To address this, you can define a one-time scheduled scale-up of your
 compute and database instances on the morning of a product launch, and scale back
 down after one week.
 Dynamic, Irregular, and Unpredictable:   A large-scale event causes a spike in demand for a
 product. For example, companies manufacturing and selling dehumidifiers can experience
 a sudden surge in traffic after a hurricane or other flooding event when people in affected
 areas need to dry rooms in their homes. To handle this, you can set autoscale thresholds
 to account for unplanned traffic spikes.
 Key design strategies
 Design according to load patterns
There's no one-size-fits-all scaling strategy. Different cloud services have different degrees of
 support of scaling and different approaches to scaling. For that reason, it's important to
 understand how scaling is supported and implemented across all of your workload
 components to design your overall scaling strategy. You might apply scaling strategies at the
 individual component level or at the flow level, depending on your architectural design. When
 determining how you'll implement scaling across your workload, consider these factors:
 Those components that can't be scaled out . An example would be large, relational
 databases that don't have sharding enabled and can't be refactored without significant
 impact. Document the resource limits published by your cloud provider and monitor
 those resources closely. Include those specific resources in your future planning for
 migrating to scalable services.
 The relationship of the flow’s components in terms of order of scale operations . Ensure
 that you don’t inadvertently overload a downstream component by scaling an upstream
 component first.
 Any stateful application elements that might be interrupted by a scaling operation and
 any session affinity (or session stickiness) that's implemented . Stickiness can limit your
 scaling ability and introduces single points of failure. Design your workload to be
 stateless to the extent practical.
 Potential bottlenecks . Scaling out doesn't fix every performance issue. For example, if
 your backend database is the bottleneck, it doesn't help to add more web servers.
 Identify and resolve the bottlenecks in the system first before just adding more instances.
 Stateful parts of the system are the most likely cause of bottlenecks.
 Handling long-running tasks . Design a long-running task to support both scaling out
 and scaling in. Without due care, such a task could prevent an instance of a process from
 being shut down cleanly when the system scales in. Or, it could lose data if the process
 forcibly terminates. Ideally, refactor a long-running task and break up the processing that
 it performs into smaller, discrete chunks. The   Pipes and Filters pattern   provides an
 example of how you can achieve this solution.
 Making well-informed technology choices with scaling in mind will help you ensure that your
 workload can meet your reliability targets as your workload evolves. Research the scaling
 abilities offered for different resources that offer similar functionality and choose the best
 combination for your future growth plans. For example, you might have several options for
 Adapt scaling strategies to fit individual components or flows
 Choose the right technology
data stores that can host the particular kind of databases you'll use. However, one choice might
 have better scaling functionality out-of-the-box than others, which could make it a better
 choice for your workload.
 Take advantage of services that automatically scale.   When practical, use SaaS services
 that automatically scale without any configuration or input. Global services like   Microsoft
 Entra ID   offer this functionality.   Serverless solutions   also offer automatic scaling and
 can be good choices for many use cases.
 Take advantage of services that offer out-of-the-box scaling.   Many PaaS services offer
 integrated, easy-to-use scaling features that you can configure to meet your reliability
 requirements. For example, you can configure   throughput scaling for Cosmos DB   to meet
 your particular requirements.
 Automate the scaling operations for your workload components to extent practical. When
 using resources that have configurable autoscaling functionality, build the configuration logic
 into your infrastructure-as-code (IaC) deployment code. When using resources that don't have
 offer autoscaling out-of-the-box, build automation to perform scaling operations using native
 automation tooling and include the automation code in your IaC code.
 If you base your autoscaling strategy on counters that measure business processes, such as the
 number of orders placed per hour or the average running time of a complex transaction,
 ensure that you fully understand the relationship between the results from these types of
 counters and the actual compute capacity requirements. It might be necessary to scale more
 than one component or compute unit in response to changes in business process counters.
 Keep in mind that autoscaling might not be the most appropriate mechanism to handle a
 sudden burst in a workload. It takes time to provision and start new instances of a service or
 add resources to a system, and the peak demand might pass by the time these extra resources
 are available. In this scenario, it might be better to throttle the service. For more information,
 see the   Throttling pattern .
 Conversely, if you need the capacity to process all requests when the volume fluctuates rapidly,
 and cost isn't a major contributing factor, consider using an aggressive autoscaling strategy
 that starts more instances more quickly. You can also use a scheduled policy that starts a
 sufficient number of instances to meet the maximum load before that load is expected.
 Automate scaling
 Choose appropriate scale units
Base your scaling strategy on scale units, which are the logical grouping of components to
 scale together and the scale increments to use (like moving from one VM SKU to another).
 Options to consider are:
 Scaling resources individually : You might need to only scale individual VMs or databases.
 Scaling a full component at the same time:   For example, you might have a microservice
 API that is composed of an App Service, database, and queues that need to scale
 simultaneously.
 Scaling the full solution : For complex or mission critical workloads, scaling the entire
 solution as a   deployment stamp   can simplify your scaling strategy. Rather than managing
 the scaling schedules and autoscaling thresholds of many distinct resources, you can
 apply a limited set of scaling definitions to a deployment stamp and then mirror that
 across stamps as needed.
 When designing your scaling strategy, keep in mind that different services scale at different
 timescales. There are some services that scale near-instantaneously and others that scale much
 slower. For example, API Management instances can take up to 45 minutes to finish their
 scaling operations. To account for the scaling operation's timescale, properly plan to perform
 the scaling operation before the expected increased load hits your workload. Other
 recommendations to consider include:
 Pre-initialize nodes that will be deployed to reduce the time required for initialization.
 Allow for a buffer time around configuration changes before you make further changes or
 use the system in an uncommon way. For example, you might deallocate an App Gateway
 backend instance via a rule change. You'll need to wait for connections to drain from that
 instance before it can be safely removed.
 Over-provision resources to handle increased load while scaling takes place. You might
 ensure that VMs normally run at 75% utilization capacity to ensure that they can handle
 increased load while horizontal scaling takes place.
 ）   Important
 Set a maximum limit on the number of scale units that can be automatically allocated to
 avoid excess costs.
 Optimize the scale unit initialization time
Fine-tune your scaling thresholds with monitoring. Use your capacity monitoring to
 ensure that your scaling thresholds to trigger scaling operations.
 Optimize the reliability of your data estate by including it in your scaling strategy. Partitioning
 data spreads a database across logical or physical storage resources, removing single points of
 failure. Choose the best partitioning strategy for your use case.
 Horizontal partitioning (sharding) : Partitions (shards) are placed in separate data stores,
 but all partitions have the same schema. Each shard holds a subset of the database. This
 is a good approach to optimize reliability as it helps facilitate load balancing and
 minimizes the burden on operations when dealing with issues. Shards can be replicated
 for higher reliability.
 Vertical partitioning : Each partition holds a subset of the fields for items in the data store.
 The fields are divided according to their usage pattern.
 Functional partitioning : Data is aggregated according to how each bounded context in
 the system uses the data.
 Consider combining these strategies when you design a partitioning scheme. For example, you
 might divide data into shards and then use vertical partitioning to further subdivide the data in
 each shard.
 Optimize your partition strategy for scalability . Analyze data access patterns to determine
 which operations require the most processing resources and balance your partitions to ensure
 that each one has enough resources to handle scalability requirements.
 For detailed guidance on partitioning and sharding, see the   design guide
 The autoscaling mechanism should monitor the autoscaling process and log the details of each
 autoscaling event (what triggered it, what resources were added or removed, and when). If you
 create a custom autoscaling mechanism, ensure that it incorporates this capability. Proactively
 analyze the information to help measure the effectiveness of the autoscaling strategy, and tune
 it if necessary.
 Scale data stores using sharding and partitioning
 Monitor your scaling operations
 Azure facilitation
An autoscaling feature is available in   many Azure services . It lets you easily configure
 conditions to automatically scale instances horizontally. Some services have limited or no built-
 in functionality to automatically scale in, so be sure to document these cases and define
 processes to deal with scaling in.
 Many Azure services offer APIs that you can use to design custom automatic scaling operations
 using   Azure Automation , such as the code samples at   Autoscale your Azure IoT Hub . You can
 use tools like KEDA for event-driven autoscaling, which is available in   Azure Kubernetes Service
 and   Azure Container Apps .
 Azure Monitor autoscale   provides a common set of autoscaling functionality for Azure Virtual
 Machine Scale Sets, Azure App Service, Azure Spring Apps and more. Scaling can be performed
 on a schedule or based on a runtime metric, such as CPU or memory usage. See the   Azure
 Monitor guide   for best practices.
 Tradeoff : Scaling up has cost implications, so optimize your strategy to scale down as
 soon as possible to help keep costs under control. Ensure that the automation you're
 employing to scale up also has triggers to scale down.
 Refer to the AKS baseline reference architecture   scaling guidance .
 Performance efficiency scaling
 Best practices for autoscale
 Refer to the complete set of recommendations.
 Tradeoffs
 Example
 Related links
 Reliability checklist
 Reliability checklist
Recommendations for self-healing and
 self-preservation
 Article   •   02/28/2025
 Applies to this Azure Well-Architected Framework Reliability checklist
 recommendation:
 RE:07   Strengthen the resiliency of your workload by implementing self-preservation and
 self-healing measures. Use built-in features and well-established cloud patterns to
 help your workload remain functional during and recover from incidents.
 This guide describes the recommendations for building self-preservation and self-
 healing capabilities into your application architecture to optimize reliability.
 Self-preservation capabilities add resilience to your workload. They reduce the likelihood
 of a full outage and allow your workload to operate normally, or in a degraded state,
 when failures occur. Self-healing capabilities help you avoid downtime by building in
 failure detection and automatic corrective actions to respond to failures.
 Definitions
 Term   Definition
 Self-healing   The ability of your workload to automatically resolve issues by recovering
 affected components and if needed, failing over to redundant infrastructure.
 Self-
 preservation
 The ability of your workload to be resilient against potential problems.
 One of the most effective strategies to protect your workload from malfunctions is to
 build redundancy into all of its components and avoid single points of failure. Being
 able to fail components or the entire workload over to redundant resources provides an
 efficient way to handle most faults in your system.
 ﾉ   Expand table
 ﾉ   Expand table
 Key design strategies
 Design for redundancy
Build redundancy at different levels, consider redundant infrastructure components such
 as compute, network, and storage; and consider deploying multiple instances of your
 solution. Depending on your business requirements, you can build redundancy within a
 single region or across regions. You can also decide whether you need an active-active
 or an active-passive design to meet your recovery requirements. See the   redundancy ,
 regions and availability zones , and   highly available multi-region design   Reliability
 articles for in-depth guidance on this strategy.
 To design your workload for self-preservation, follow infrastructure and application
 architecture design patterns to optimize your workload's resiliency. To minimize the
 chance of experiencing a full application outage, increase the resiliency of your solution
 by eliminating single points of failure and minimizing the blast radius of failures. The
 design approaches in this article provide several options to strengthen the resilience of
 your workload and meet your workload's defined   reliability targets .
 At the infrastructure level, a   redundant architecture design   should support your critical
 flows, with resources deployed across   availability zones   or   regions . Implement
 autoscaling   when possible. Autoscaling helps protect your workload against
 unanticipated bursts in activity, further reinforcing your infrastructure.
 Use the Deployment Stamps pattern or the Bulkhead pattern to minimize the blast
 radius when problems arise. These patterns help to keep your workload available if an
 individual component is unavailable. Use the following application design patterns in
 combination with your autoscaling strategy.
 Deployment Stamps pattern : Provision, manage, and monitor a varied group of
 resources to host and operate multiple workloads or tenants. Each individual copy
 is called a   stamp , or sometimes a   service unit ,   scale unit , or   cell .
 Bulkhead pattern : Partition service instances into different groups, known as   pools ,
 based on the consumer load and availability requirements. This design helps to
 isolate failures and allows you to sustain service functionality for some consumers,
 even during a failure.
 Design for self-preservation
 Infrastructure design guidance and patterns
 Application design guidance and patterns
Avoid building monolithic applications in your application design. Use loosely coupled
 services or microservices that communicate with each other via well-defined standards
 to reduce the risk of extensive problems when malfunctions happen to a single
 component. For example, you may standardize the use of a service bus to handle all
 asynchronous communication. Standardizing communication protocols ensures that
 applications design is consistent and simplified, which makes the workload more reliable
 and easier to troubleshoot when malfunctions happen. When practical, prefer
 asynchronous communication between components over synchronous communication
 to minimize timeout issues, like dead-lettering.
 Use industry-proven patterns to help you develop your design standards and simplify
 aspects of the architecture. Design patterns that can help support reliability can be
 found in the   Reliability patterns   article.
 To design your workload for self-healing, implement failure detection so automatic
 responses are triggered and critical flows gracefully recover. Enable logging to provide
 operational insights about the nature of the failure and the success of the recovery. The
 approaches that you take to achieve self-healing for a critical flow depend on the
 reliability targets   that are defined for that flow and the flow's components and
 dependencies.
 At the infrastructure level, your critical flows should be supported by a redundant
 architecture design, with automated failover enabled for components that support it.
 You can enable automated failover for the following types of services:
 Compute resources : Azure Virtual Machine Scale Sets and most platform as a
 service (PaaS) compute services can be configured for automatic failover.
 Databases : Relational databases can be configured for automatic failover with
 solutions like Azure SQL failover clusters, Always On availability groups, or built-in
 capabilities with PaaS services. NoSQL databases have similar clustering capabilities
 and built-in capabilities for PaaS services.
 Storage : Use   redundant storage options   with automatic failover.
 Design for self-healing
 Infrastructure design guidance
 Application design guidance
In addition to using   design patterns   that support reliability, other strategies that can
 help you develop self-healing mechanisms include:
 Use checkpoints for long-running transactions : Checkpoints can provide
 resiliency if a long-running operation fails. When the operation restarts, for
 example if it's picked up by another virtual machine, it can resume from the last
 checkpoint. Consider implementing a mechanism that records state information
 about the task at regular intervals. Save this state in durable storage that can be
 accessed by any instance of the process running the task. If the process is shut
 down, the work that it was performing can be resumed from the last checkpoint by
 using another instance. There are libraries that provide this functionality, such as
 NServiceBus   and   MassTransit   . They transparently persist state, where the
 intervals are aligned with the processing of messages from queues in Azure Service
 Bus.
 Implement automated self-healing actions:   Use automated actions that are
 triggered by your monitoring solution when pre-determined health status changes
 are detected. For example, if your monitoring detects that a web app isn't
 responding to requests, you can build automation through a PowerShell script to
 restart the app service. Depending on your team's skill set and preferred
 development technologies, use a webhook or function to build more complex
 automation actions. See the   Event-based cloud automation   reference architecture
 for an example of using a function to respond to database throttling. Using
 automated actions can help you recover quickly and minimize the necessity of
 human intervention.
 Despite your self-preservation and self-healing mechanisms, you may still encounter
 situations where one or more components malfunction to the extent that they become
 unavailable for some amount of time. In these cases, ideally, your workload can maintain
 enough functionality for business to continue in a degraded state. To ensure that this is
 possible, design and implement a graceful degradation mode. This is a distinct workflow
 that is enabled in reaction to failed components. Considerations for the design and
 implementation include:
 Failure detection and automated initiation:   Your monitoring and alerting systems
 should detect degraded and failed components, so use those signals to build a
 workflow that determines when switching to your graceful degradation mode is
 necessary. The workflow should then automatically reroute calls to and from
 affected components to alternative components, or other similar actions.
 Implement a graceful degradation mode
Implement a degraded user experience:   Include a notification mechanism for
 users in your graceful degradation mode to ensure that they know what
 functionality remains and what has changed. This typically is reflected in messages
 tied to different functions of the workload, like a pop-up when adding items to a
 cart, for example.
 Build alternatives paths to complete your workload's essential functions:   Reflect
 on your workload's   critical flows   and determine how you can maintain those flows
 when core components are unavailable. For example, if a database is down, the
 application might switch to a read-only mode using cached data. To further
 illustrate this example, if a payment gateway is down, using cached data might
 allow users to save their cart and complete the purchase later.
 Transient faults , like network timeouts, are a common issue for cloud workloads, so
 having mechanisms in place to handle them can minimize downtime and
 troubleshooting efforts as you operate your workload in production. Since most
 operations that fail due to a transient fault will succeed if sufficient time is allowed
 before retrying the operation, using a retry mechanism is the most common approach
 for dealing with transient faults. When designing your retry strategy, consider the
 following:
 Refer to the   Transient faults   design guide for a full review of recommendations and
 considerations.
 Background jobs are an effective way to enhance the reliability of a system by
 decoupling tasks from the user interface (UI). Implement a task as a background job if it
 doesn't require user input or feedback and if it doesn't affect UI responsiveness.
 Common examples of background jobs are:
 CPU-intensive jobs, such as performing complex calculations or analyzing
 structural models.
 I/O-intensive jobs, such as running multiple storage operations or indexing large
 files.
 Batch jobs, such as updating data regularly or processing tasks at a specific time.
 Long-running workflows, such as completing an order or provisioning services and
 systems.
 Implement mechanisms for handling transient faults
 Implement background jobs
Feedback
 Was this page helpful?
 Refer to the   background jobs   design guide for detailed guidance for a full review of
 recommendations and considerations.
 Most Azure services and client SDKs include a retry mechanism. But they differ because
 each service has different characteristics and requirements, so each retry mechanism is
 tuned to a specific service. For more information, see   Recommendations for transient
 fault handling .
 Use   Azure Monitor action groups   for notifications, like email, voice or SMS, and to
 trigger automated actions. When you're notified of a failure, trigger an Azure
 Automation runbook, Azure Event Hubs, an Azure function, a logic app, or a webhook to
 perform an automated healing action.
 For example use cases of some patterns, see the   reliable web app pattern for .NET .
 Follow   these steps to deploy a reference implementation   .
 Reliability patterns
 Handle transient faults
 Develop background jobs
 Cloud design patterns
 Design for self-healing
 Refer to the complete set of recommendations.
 Azure facilitation
 Example
 Related links
 Reliability checklist
 Reliability checklist
    Yes      No
Architecture strategies for designing a
 reliability testing strategy
 Applies to this Azure Well-Architected Framework Reliability checklist recommendation:
 RE:08   Test for resiliency and availability scenarios by applying the principles of chaos engineering.
 Ensure that your graceful degradation implementation and scaling strategies are effective
 by performing active malfunction and simulated load testing.
 This guide describes the recommendations for designing a reliability testing strategy to
 validate and optimize the reliability of your workload. Reliability testing focuses on the
 resiliency and availability of your workload, specifically the critical flows that you identify when
 you design your solution. This guide provides general testing guidance and guidance that's
 specific to fault injection and chaos engineering.
 Definitions
 Term   Definition
 Availability   The amount of time that an application workload runs in a healthy state without
 significant downtime.
 Chaos
 engineering
 The practice of subjecting applications and services to real-world stresses and failures.
 The goal of chaos engineering is to build and validate resilience to unreliable
 conditions and missing dependencies.
 Fault injection   The act of introducing an error to a system to test the resiliency of the system.
 Recoverability   The ability to restore normal operations after a disruption within agreed recovery time
 (RTO) and recovery point (RPO) targets.
 Resiliency   The ability of a workload to withstand faults (transient errors, infrastructure outages,
 demand spikes) and continue operating within an acceptable user experience.
 Routinely perform testing to validate existing thresholds, targets, and assumptions. When
 a major change occurs in your workload, run regular testing. Perform most testing in
 testing and staging environments. It's also beneficial to run a subset of tests against the
 ﾉ   Expand table
 ﾉ   Expand table
 Test reliability preparedness
production system. Plan a one-to-one parity of key test environments with the production
 environment.
 Automate testing to help ensure consistent test coverage and reproducibility. Automate
 common testing tasks and integrate them into your build processes. Manually testing
 software is tedious and susceptible to error, but you can conduct manual exploratory
 testing. For cases in which you need to develop automated testing, use manual testing to
 determine the scope of the tests to develop.
 Adopt a shift-left testing approach to perform resiliency and availability testing early in
 the development cycle.
 Adapt a simple documentation format, so it's easy for everyone to understand the
 process and the results of every regular test.
 Share the documented results with the appropriate teams, like operational teams,
 technology leadership, business stakeholders, and disaster recovery stakeholders. The
 results should inform the refinement of reliability targets, such as service-level objectives
 (SLOs), service-level agreements (SLAs), recovery time objectives (RTOs), and recovery
 point objectives (RPOs).
 Create a regular testing cadence for your backups. Restore the data to isolated systems to
 help ensure that the backups are valid and that restores are functional.
 Document and share recovery time metrics with your disaster recovery stakeholders to
 ensure that expectations for recovery are appropriate.
 Use industry standard   deployment testing procedures   to help ensure that you have an
 automated, predictable, and efficient deployment process.
 Test your workload's ability to withstand transient failures. For more information, see
 Recommendations for handling transient faults .
 Test your workload's ability to respond to changes in load patterns and spikes in usage.
 Use this information to help you test your   scaling strategy . For information about load
 and stress testing, see   Recommendations for testing .
 Test how your workload handles failures in dependent services or other dependencies by
 using fault injection.
 Test and validate how your   self-healing and self-preservation design   responds to
 malfunctions. Test automated and manual recovery operations.
 Test your   disaster recovery plan   to respond to catastrophic failures and other major
 incidents.
Test your workload's ability to degrade gracefully and minimize the blast radius of
 component malfunction by using fault injection.
 When your workload is offline due to planned maintenance or an unplanned outage, you have
 a unique opportunity to perform testing and improve your understanding of your workload.
 The following sections provide recommendations for each scenario.
 When you have planned maintenance windows for updates or patches, you can test
 components and flows that aren't involved in the maintenance work. Perform tests without the
 potential risk of unexpectedly degrading the workload or taking it offline altogether. If you
 have enough time during your maintenance window, you can also test the components and
 flows that are involved in the maintenance after the maintenance work is complete.
 Use every outage incident as an opportunity to learn more about your workload and improve
 its resiliency by following these steps, ordered by priority:
 Get the workload back online for your customers. To do so, you might perform a
 workaround for the issue, resolve the issue, or initiate the recovery processes.
 Determine the root cause of the outage and address it. If you can fix the root cause as
 part of the investigation, document the root cause and the measures that you took to fix
 it. If the issue requires taking an additional maintenance window at a later time, ensure
 that your mitigation measures can handle the expected load by thoroughly testing it.
 Ensure that you have set up sufficient monitoring to cover your mitigation measures.
 If applicable, look for the same issue, or configuration weaknesses that might be affected
 by similar issues, across all the components in your workload. Use this opportunity to
 proactively address those components. Consult your incident history to detect patterns of
 similar issues across your workload.
 Use your findings to improve your testing strategy. Ensure that you have successfully
 addressed the root cause and similar problems by directly testing the same failure.
 Take advantage of planned and unplanned outages
 Planned maintenance
 Unplanned outage
 Use fault injection and chaos engineering
Fault-injection testing follows the principles of chaos engineering by highlighting the
 workload's ability to react to component failures. Perform fault-injection testing in pre-
 production and production environments. Apply testing to infrastructure and application
 layers. Apply the information that you learned   Recommendations for performing failure mode
 analysis   to ensure that you test only faults that you prioritize and that you have mitigation
 strategies that address faults. The key guidelines of chaos engineering are:
 Be proactive.   Don't wait for failures to happen. Try to anticipate failures by conducting
 chaos experiments to discover and fix issues before they affect your production
 environment.
 Embrace failure.   Accept and learn from the failures that occur in your system. See failures
 as a natural part of complex systems and use them as opportunities to learn and improve
 your system's reliability.
 Break the system.   Deliberately inject faults or stress into your system to test its resilience.
 Simulate real-world failures or disruptions to test and improve your workload's recovery
 capabilities.
 Identify and address single points of failure early.   As you test, consult and update your
 failure mode analysis   to validate and address faults in your documentation. Apply
 reliability approaches, like redundancy and segmentation, to increase your workload's
 availability and minimize downtime.
 Install guardrails and graceful mitigation.   Implement safety measures, like the Circuit
 Breaker pattern or the Throttling pattern, to increase availability. Implement graceful
 degradation approaches that enable business continuity during failures.
 Minimize the blast radius.   Implement fault isolation strategies to help ensure that, even if
 a failure occurs, its scope is limited. The system continues to function with minimal effect
 on your customers.
 Build immunity.   Use chaos engineering experiments to improve your workload's ability to
 prevent and recover from failures.
 Chaos engineering is an integral part of workload team culture and an ongoing practice, not a
 short-term tactical effort in response to a single outage. Follow this standard method when
 you design your chaos experiments:
 1.   Start with a hypothesis. Each experiment should have a clear goal, like testing a given
 flow's ability to withstand the loss of a particular component.
 2.   Measure baseline behavior. Ensure that you have consistent reliability and performance
 metrics for the flow and components involved in a given experiment to compare with the
 degraded state when running your experiment.
3.   Inject a fault or faults. The experiment should intentionally target specific components
 that can be recovered quickly and you should have an informed expectation of the effect
 that the fault injection will cause to help control the experiment's blast radius.
 4.   Monitor the resulting behavior. Gather telemetry about the individual flow components
 and the end-to-end flow behavior that the experiment targets to properly understand the
 effects of the fault. Compare the metrics that you gather with the baseline metrics for a
 full picture of the fault injection results.
 5.   Document the process and observations. Keeping detailed records of your experiments
 will inform the future decisions about the workload design, ensuring that you address the
 gaps that have been revealed over time.
 6.   Identify and act on the result. Plan for remediation steps that can be added to your
 workload backlog as improvements. Ensure that design improvement plans are reviewed
 and tested in nonproduction environments according to the same processes as other
 deployments.
 Periodically validate your process, architecture choices, and code to quickly detect technical
 debt, integrate new technologies, and adapt to changing requirements.
 When you conduct fault-injection experiments, you:
 Confirm that monitoring is in place and alerts are set up.
 Validate your process of assigning a directly responsible individual (DRI) to take
 ownership of an incident.
 Ensure that your documentation and investigation processes are up to date.
 Integrate the following recommendations and considerations to optimize your chaos testing
 strategy:
 Challenge system assumptions. With testing, you try to improve the resiliency of your
 workload and your workload design strategies. Look for opportunities to inject faults into
 components and flows that you assume are reliable based on past experiences. They
 might not be reliable in your new workload.
 Validate change, such as the topology, platform, and resources. Without thorough testing,
 including fault-injection testing, you might have an incomplete picture of your workload
 after changes are made. For example, you might inadvertently introduce new
 dependencies or broken existing dependencies in ways that aren't immediately apparent.
 Use SLA buffers. Limit chaos testing to stay within your SLAs and avoid potential
 reputation or financial effects from outages. Your flow and component recovery targets
 help define the scope of your testing.
 Establish an error budget as an investment in chaos and fault injection. Your error budget
 is the difference between achieving 100 percent of the SLO and achieving the agreed
upon SLO.
 Stop the experiment if it goes beyond scope. Unknown results are an expected outcome
 of chaos experiments. Strive to achieve balance between collecting substantial result data
 and affecting as few production users as possible.
 Work closely with development teams to ensure the relevance of the injected failures. Use
 past incidents or issues as a guide. Examine dependencies and evaluate the results when
 you remove those dependencies.
 Identify and document previously undiscovered dependencies between different
 components within your workload that are revealed through chaos testing.
 Adjust recovery plans as necessary to account for dependencies that are discovered
 during chaos testing.
 Use the results from your experiments and tests as the basis for new experiments and
 tests. As unexpected behaviors arise, new tests might target those behaviors directly and
 give you the opportunity to design remediation strategies for them.
 Tradeoff : Fault-injection testing in production can be disruptive and can potentially
 cause downtime. Be transparent with stakeholders about this possibility and ensure that
 you have safeguards in place to terminate experiments and roll back plans to quickly
 reverse the failures that you introduce. To guard against unintended outages in production,
 ensure that you plan for sufficient   redundancy   and that your stakeholders understand the
 cost tradeoff.
 Azure Test Plans   is an easy-to-use, browser-based test management solution that provides all
 the capabilities required for planned manual testing, user acceptance testing, exploratory
 testing, and gathering feedback from stakeholders.
 Azure Chaos Studio   is a managed service that uses chaos engineering to help you measure,
 understand, and improve your cloud application and service resilience. Azure Chaos Studio
 reached general availability at Ignite 2023 and has lots of features to help you get started with
 Fault injection and resiliency testing for your application using Azure infrastructure.
 Connection monitor   is a feature of   Azure Network Watcher   that you can use for synthetic
 monitoring and real-time testing of network connectivity across both Azure and hybrid
 environments. In chaos engineering scenarios, connection monitor can be used to inject faults
 into targeted network components and continuously measure key metrics such as latency and
 packet loss. This capability allows teams to observe how disruptions affect network reliability,
 Azure facilitation
both for individual flow components and across end-to-end network paths. To assess the
 impact of faults and identify areas for improvement, compare connection monitor telemetry
 with baseline metrics.
 Backup and disaster recovery for Azure applications
 Checklist for reliability testing
 Test applications for availability and resiliency
 Refer to the complete set of recommendations.
 Last updated on   11/15/2023

---
## 🔗 Related Context Links

* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
* **WAF README**: [WAF README](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)
