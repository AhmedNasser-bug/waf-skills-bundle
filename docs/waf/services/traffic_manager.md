---
title: "Architecture best practices for Azure Traffic"
date: "11/21/2025"
source_range: "L42869-L44002"
---

# Architecture best practices for Azure Traffic

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L42869-L44002)

 Example architecture
 Related content
Architecture best practices for Azure Traffic
 Manager
 08/17/2025
 Azure Traffic Manager is a global load balancer that can distribute traffic across multiple Azure
 regions, zones within a region, or datacenters within those zones. It uses the Domain Name
 System (DNS) protocol to establish a communication path between a client and your
 workload's endpoints. After the connection is established, clients can connect directly to the
 endpoint without the help of Traffic Manager.
 This article assumes that as an architect, you've reviewed the   load-balancing options in Azure
 and chose Azure Traffic Manager for your workload, which is deployed across multiple regions
 in either an active-active or active-passive model. The guidance in this article provides
 architectural recommendations that are mapped to the principles of the   Well-Architected
 Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resource:
 Traffic Manager
 > [!NOTE]
The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures.
 Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the nature of your application
 and the criticality of its components. Extend the strategy to include more approaches as
 needed.
 For workloads that host HTTP applications, Azure Front Door is a natural choice because
 of its features, such as a content delivery network, Transport Layer Security (TLS)
 termination, and an integrated firewall.
 Compared to Azure Front Door, Traffic Manager is easier to set up, configure, and
 maintain. Traffic Manager doesn't have an endpoint that you can control directly. Unlike
 Front Door, which handles client requests, Traffic Manager only connects clients to a
 workload's endpoint.
 But this simplicity comes with tradeoffs that can introduce complexities in an architecture.
 For instance, you might need to implement extra security measures to block Open
 Worldwide Application Security Project (OWASP) attack types. A Web Application Firewall
 (WAF) in Azure Front Door or Azure Application Gateway provides this capability. Or you
 might add a cache, which can speed up content delivery but adds complexity because you
 must manage a data store.
 For more information, see   Well-Architected Framework perspective on Azure Front Door .
 Reliability
 Workload design checklist
 Account for potential failures.   Traffic Manager is designed to be resilient. But it can still be
 a single point of failure for your workload. To mitigate this risk, define a secondary path to
 an alternate service that becomes active if Traffic Manager is unavailable. To avoid routing
 problems, don't use Traffic Manager and the alternate service together.
 ＂
 Have a good understanding of service-level agreement (SLA) coverage.   When you
 evaluate   Traffic Manager SLAs   , understand the coverage related to the published
 percentile. For example, SLA ensures all DNS queries consistently resolve to healthy
 endpoints with zero tolerance for DNS failures. However, your DNS lookups might fail
 ＂
multiple times. Those failures aren't considered downtime until a full minute of continuous
 DNS lookup failures occur.
 Incorporate redundancy in your workload architecture.   If your service is exposed through
 a public IP address, use Traffic Manager to implement redundancy across Azure regions,
 on-premises, and other clouds. For example, you might have an on-premises application
 that has a secondary instance in the cloud. If the on-premises system fails, the cloud
 instance can become active, which helps ensure continuity.
 ＂
 Use a reliable deployment architecture to support redundancy.   As a load balancer, Traffic
 Manager distributes traffic across workload endpoints based on how you configure its
 routing method. You define this configuration in a Traffic Manager profile. The profile is a
 core component of your deployment strategy. You can use the appropriate profile
 configuration to implement an active-active model or an active-passive model that has a
 warm spare.
 Each profile specifies a single traffic-routing method. Some scenarios require more
 sophisticated traffic routing. You can combine Traffic Manager profiles to take advantage
 of more than one traffic-routing method.
 For more information, see   Traffic Manager routing methods .
 ＂
 Evaluate the caching duration of DNS responses.   The time-to-live (TTL) setting for DNS
 lookups in Traffic Manager determines how long downstream DNS resolvers cache DNS
 responses. The default TTL might result in longer caching times than necessary, potentially
 causing downtime if an endpoint fails. Reduce the TTL to increase the frequency of cache
 updates. This method can help mitigate downtime but increases the frequency of DNS
 lookups.
 ＂
 Avoid sending traffic to unhealthy or compromised instances.   Review the built-in health
 probing features in Traffic Manager.
 For HTTPS and HTTP applications, implement the Health Endpoint Monitoring pattern to
 provide a custom page within your application. Based on specific checks, the page returns
 an appropriate HTTPS status code. In addition to the availability of the endpoint, your
 health check should monitor all dependencies of your application. Don't report errors for
 services where your workload performs graceful degradation or recovery automatically.
 Otherwise, the health probe might trigger failover when it's not needed.
 For other applications, Traffic Manager uses the Transmission Control Protocol (TCP) to
 determine the availability of the endpoint.
 After a Traffic Manager failover, have a process where you verify that all workload
 subsystems are healthy before manually failing back. Otherwise, you might create a
 ＂
Recommendation   Benefit
 Deploy multiple endpoints   in the Traffic Manager profiles,
 and enable them. If an endpoint isn't enabled, it's not
 probed for health checks or included in the traffic-routing
 rotation. Place these endpoints in different regions.
 Redundant instances help ensure
 availability if one endpoint fails.
 Evaluate the various   traffic-routing methods . Configure one
 or a combination of methods to align with your
 deployment strategy. Traffic Manager applies the chosen
 method to each DNS query and uses the method to
 determine which endpoint is returned in the DNS response.
 - The   weighted method   distributes traffic based on the
 configured weight coefficient. This method supports
 active-active models.
 - The   priority-based method   configures the primary region
 to receive traffic and send it to the secondary region as a
 backup. This method supports active-passive models.
 - The   geographic method   routes traffic based on the
 geographic origin of the DNS query. To cover all regions,
 configure at least one endpoint with the   All (World)
 property.
 An optimized routing method helps ensure
 that you distribute traffic efficiently across
 your endpoints.
 You can support your active-active or
 active-passive deployment model goals. An
 efficient routing method helps ensure that
 secondary regions can handle traffic or act
 as a backup.
 Geographical routing helps direct users to
 the nearest endpoint based on their
 location. It helps ensure that traffic is
 efficiently managed and not lost.
 Set the   DNS TTL interval   duration to a low value, preferably
 less than 60 seconds. To optimize performance, adjust the
 A low TTL duration helps ensure more
 frequent downstream DNS resolver cache
 situation where the application flips back and forth between back ends.
 For more information, see   Health Endpoint Monitoring pattern   and   Understand Traffic
 Manager probes .
 Determine your outage tolerance.   If a back end becomes unavailable, some time can pass
 before Traffic Manager recognizes the failure and stops directing traffic to the unavailable
 endpoint. There's a period of time when client requests can't be served. Use this tolerance
 to configure probe settings, which determine how quickly you want to start your business-
 continuity operations.
 ＂
 Include the endpoints as part of your resiliency testing.   Simulate unavailable endpoints
 to see how Traffic Manager handles failures. Suppose your workload uses a load balancer
 like Application Gateway in a private virtual network. You can use network security group
 (NSG) rules in Azure Chaos Studio to simulate failures of the endpoint. You can block
 access to the subnet where Application Gateway resides.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 health probe timing and the DNS record TTL.   updates and quicker failover. It also
 minimizes downtime and improves the
 overall responsiveness of your application.
 Set up health probes to   monitor the endpoint .
 - Don't enable   AlwaysServe   , which disables endpoint
 monitoring and sends requests to the endpoint, regardless
 of its health state.
 - Set the   probing interval   value. Consider the tradeoff
 between how fast you can detect failures and the number
 of requests to the endpoint. The number of requests can
 be substantial because Traffic Manager is a global service
 that pings simultaneously from various locations.
 - Set the   probe timeout   value. Consider how long to wait
 before declaring the endpoint unhealthy. Include false
 positives in the number of failures.
 Health probes make sure that only healthy
 instances serve user requests. They also
 help determine whether failures are
 nontransient and how quickly failover
 operations should take place.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design of Traffic Manager.
 Security
 Workload design checklist
 Review security baselines.   To enhance your security posture, review the   security baseline
 for Traffic Manager .
 ＂
 Prevent unauthorized modification of traffic routing.   Treat Traffic Manager profiles as
 critical workload resources because they contain the configuration settings for routing
 traffic. Only authorized identities should have access to these profiles. Implement   role-
 based access control (RBAC)   on the control plane to restrict tasks like creating, deleting, or
 modifying resources. Only authorized identities should have the authority to enable or
 disable endpoints. Unauthorized access can result in configuration changes and potentially
 reroute traffic to malicious implementations.
 ＂
 Protect applications from threats at the network edge.   Traffic Manager doesn't provide
 built-in security features, like a WAF. To help secure HTTP applications, you should
 implement traffic inspection at the endpoint level.
 ＂
Recommendation   Benefit
 Add application gateways to the
 workload endpoints .
 To implement security inspection
 with a firewall for HTTP applications,
 add application gateways to the
 workload endpoints.
 You can inspect inbound HTTP traffic to help protect the
 application from common attacks.
 Create an alias record   in Azure DNS
 for your workload's apex domain
 name to reference a Traffic Manager
 profile.
 Alias records tightly couple the lifecycle of a DNS record with an
 Azure resource. This configuration helps prevent dangling
 references if the workload is decommissioned. If the Traffic
 Manager profile is deleted, the DNS alias record becomes an
 empty record set. It no longer references the deleted resource.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Traffic
 Manager and its environment.
 A typical architecture might include Traffic Manager and multiple endpoints. For each
 endpoint, an application gateway that handles TLS termination and other security
 functions provides protection. For a reference architecture that demonstrates that pattern,
 see   Multiregion load balancing with Traffic Manager, Azure Firewall, and Application
 Gateway .
 Harden DNS entries.   Traffic Manager can be susceptible to attacks that manipulate DNS
 data, which can redirect traffic to malicious sites and cause security problems. A common
 threat is a subdomain takeover, in which a DNS record points to a deprovisioned Azure
 resource. To prevent subdomain takeovers, use Azure DNS alias records and couple the
 lifecycle of a DNS record with an Azure resource.
 For more information, see   Prevent dangling DNS entries .
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Cost Optimization
Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Recommendation   Benefit
 Use the   pricing calculator   to estimate costs
 of Traffic Manager features.
 You can have a more accurate cost model and set
 governance around resources, if necessary.
 Enable the   traffic view dashboard   during your
 optimization efforts.
 The feature helps you better understand usage patterns.
 Use this data for performance tuning to help meet your
 workload targets.
 Enable features at the right time, and apply the right tier
 to avoid underusing resources.
 Choose between fast or slow pings for   health
 probes , depending on your recovery metrics.
 Fast pings detect failures quicker but cost
 more. Slow pings are slower but cost less.
 Don't disable pings.
 Ping less frequently to optimize cost and reduce the load
 on workload endpoints.
 Workload design checklist
 Evaluate the cost of features.   The traffic view dashboard feature shows where your clients
 connect from and the associated latency. This information helps optimize performance
 and refine your design, which contributes to operational excellence and system efficiency.
 However, it incurs extra costs. For more information, see   Traffic view billing .
 Also consider the cost associated with health probes. Traffic Manager pings your defined
 endpoints from various locations to check their availability. You can choose slow pings and
 fast pings. Fast pings detect failures quicker but incur higher costs. They also add more
 load on the workload because health checks are more frequent.
 ＂
 Evaluate the cost of your routing strategy.   For example, if most clients access your
 endpoint from a high-latency region, you could create another endpoint closer to those
 users and adjust the routing method in Traffic Manager. This practice reduces latency so
 that you can process more requests with less capacity, which leads to cost savings.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management.
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Operational Excellence
 Workload design checklist
 Collect and analyze operational data as part of your workload monitoring.   Capture
 relevant Traffic Manager logs and metrics. Use this data to troubleshoot, understand traffic
 behaviors, and fine-tune routing logic.
 ＂
 View traffic data for profiles.   This data helps pinpoint areas for improvement, like
 expanding your Azure presence in high-latency regions. It also highlights traffic patterns
 across different regions to help you determine where to increase or decrease investment.
 ＂
 Implement disaster recovery operations . Your disaster recovery implementation can be
 designed to reroute network/web traffic from the main site to a backup site. This disaster
 recovery method can be implemented using Azure DNS and Azure Traffic Manager (DNS).
 In the event of a disaster, if the primary endpoint becomes degraded, Traffic Manager
 redirects traffic to a healthy secondary endpoint. By default, Traffic Manager gives priority
 to the primary endpoint, but it can also be set up with extra failover endpoints or load
 balancers to distribute the traffic load. For more information, see   Set up disaster recovery
 and outage detection .
 ＂
 Avoid automatic-failback operations.   When you do a failback, don't use automatic
 failback, which immediately switches back to the original endpoint in the primary when it's
 available. Instead, disable the original endpoint, and use the secondary endpoint until you
 want to switch. This approach provides time for stabilization. Immediate failback can
 create extra load and delays.
 For more information, see   Multiregion load balancing reference architecture .
 ＂
 Test configuration settings.   Misconfigurations can affect all aspects of the workload,
 especially reliability. Test the configurations with multiple clients at various locations. For
 more information, see   Verify Traffic Manager settings .
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Enable diagnostic logs   for a Traffic
 Manager profile.
 Use   tools   to replay logs and analyze the
 health check data.
 Diagnostic logs provide insights about the behavior of the
 Traffic Manager profile. For example, you can identify the
 reasons for individual probe time-outs against an endpoint.
 Enable the   traffic view dashboard . Get
 insights about where your clients connect
 from and the associated latency.
 This information helps optimize performance and cost
 because you can refine your design.
 Take advantage of the   Heat Map REST API ,
 which provides data about client locations
 and latency.
 This approach offers flexibility, such as setting a specific
 time period. You can add data to custom tooling or
 dashboards. You can also use this API to integrate with
 external tools.
 Disable the endpoints for operational
 activities . For example, you might disable
 failback after a failover to do maintenance
 or testing.
 Disabling the endpoint from the load balancer is beneficial
 for operational tasks because you can't stop live traffic.
 During maintenance, instances don't receive traffic if you
 disable the endpoint. This approach prevents automatic
 failback.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for Traffic Manager.
 Performance Efficiency
 Workload design checklist
 Measure the performance impact of your configuration.   Traffic Manager doesn't interfere
 with the direct connection between the client and your endpoint. The main performance
 impact is the initial DNS lookup. The TTL setting affects how often this lookup occurs. A
 lower TTL means more frequent DNS resolutions, which can slightly affect performance. If
 you set the TTL to zero, every request requires a DNS lookup, which adds a small delay
 before accessing the endpoint.
 ＂
Recommendation   Benefit
 Use the   performance routing method   when you have
 endpoints in different geographic locations.
 This method prioritizes sending traffic to the
 endpoint that has the lowest latency. This
 method helps ensure fast service for users.
 Use specialized tools to optimize performance.
 Measure the performance of your   DNS lookups . To
 analyze the performance of traffic, use the   traffic view
 dashboard   or the   Heat Map REST API .
 DNS latency measurement tools perform a full
 DNS lookup and provide performance data. You
 can use this data to set the TTL duration and
 optimize performance.
 Combine traffic methods with   nested profiles   for
 optimal performance, as determined by your
 workload requirements.
 An optimized routing method helps ensure that
 traffic is directed to the most responsive and
 closest endpoints. This approach helps improve
 application performance and user experience.
 Use the real user measurements feature   to view
 network latency measurements to Azure regions. This
 feature is available at no extra cost.
 You can make data-driven routing decisions to
 direct queries to the Azure region that provides
 the lowest latency.
 Set the   DNS TTL interval   to a higher value.   Clients can cache the results for a longer period
 of time, which reduces the need to resolve DNS
 each time.
 Azure provides an extensive set of built-in policies related to Traffic Manager and its
 dependencies. Some of the preceding recommendations can be audited through Azure Policy.
 For example, you can check whether:
 Because Traffic Manager operates at the DNS level, it doesn't support session affinity.
 Traffic Manager might direct users to different endpoints for each call. If you need session
 affinity, you must persist state to a separate data store.
 For more information, see   Performance considerations for Traffic Manager .
 Adjust traffic-routing behavior to optimize performance.   A single profile can have
 multiple endpoints, but you can apply only one routing method at a time.
 For more complex scenarios, consider creating a hierarchy of profiles to combine different
 routing methods. For example, you might prioritize regions and then use performance-
 based routing within regions.
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Azure policies
Resource logs are enabled to track activities.
 Logs for Traffic Manager profiles are sent to Azure Event Hubs.
 For comprehensive governance, review the   Azure Policy built-in definitions for Azure
 networking services .
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 You might have to make design tradeoffs if you use the approaches in the pillar checklists.
 Here are some examples of advantages and drawbacks.
 Reliability and Performance Efficiency
 The TTL setting for DNS lookups.   The default TTL setting can result in longer caching
 times. Long caching times can cause downtime if an endpoint fails because the
 application continues to attempt a connection to the failed endpoint for the TTL duration.
 Reduce the TTL to help mitigate this problem. A lower TTL has more frequent updates
 and quicker failover, but it increases the frequency of DNS lookups. This approach can
 affect performance and increase the load on DNS servers.
 Reliability and Cost Optimization
 Health probes.   Traffic Manager uses health probes to ping your endpoints from various
 locations to check their availability. You can choose slow pings or fast pings. Fast pings
 detect failures quicker but add cost. Slow pings take longer to detect failures but cost
 less. Balance the speed of failure detection and recovery with the associated costs.
 Foundational architecture that demonstrates the key recommendations:   Multiregion load
 balancing with Traffic Manager, Azure Firewall, and Application Gateway .
 Azure Advisor recommendations
 Tradeoffs
 Example architecture
Consider the following resources that demonstrate the recommendations in this article.
 Use the following reference architecture as an example of how you can apply this article's
 guidance to a workload:
 Multiregion load balancing with Traffic Manager, Azure Firewall, and Application
 Gateway
 Use the following product documentation to improve your implementation expertise:
 Traffic Manager
 Next step
Architecture best practices for Azure
 Virtual Machines and scale sets
 Azure Virtual Machines is a type of compute service that you can use to create and run virtual
 machines (VMs) on the Azure platform. It provides flexibility in different SKUs, operating
 systems, and configurations with various billing models.
 This article assumes that as an architect, you've reviewed the   compute decision tree   and chose
 Virtual Machines as the compute service for your workload. The guidance in this article
 provides architectural recommendations that are mapped to the principles of the   Well-
 Architected Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resources:
 Virtual Machines
 Azure Virtual Machine Scale Sets
 Disks are a crucial dependency for VM-based architectures but aren't covered in this article. For
 more information, see   Architecture best practices for Azure Disk Storage .
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 Azure Virtual Machine Scale Sets
 Virtual machine
 Public internet
 Virtual network
 Key vaults
 Application
 gateways
 Azure Virtual Machine Scale Sets subnet
 Disks
 Azure
 Cosmos DB
 Azure Monitor Microsoft Entra ID
 
 Reliability
Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the SKUs and features of VMs
 and their dependencies. Extend the strategy to include more approaches as needed.
 Workload design checklist
 Review Virtual Machines quotas and limits   that might pose design restrictions. VMs have
 specific limits and quotas, which vary based on the type of VM or the region. There might
 be subscription restrictions, such as the number of VMs per subscription or the number of
 cores per VM. If other workloads share your subscription, then your ability to consume
 data might be reduced. Check limits on   VMs ,   virtual machine scale sets , and   managed
 disks .
 ＂
 Conduct a failure mode analysis   to minimize points of failure by analyzing VM
 interactions with the network and storage components. Choose configurations like
 ephemeral operating system (OS) disks to localize disk access and avoid network hops.
 Add a load balancer to enhance self-preservation by distributing network traffic across
 multiple VMs, which improves availability and reliability.
 ＂
 Calculate your composite service-level objectives (SLOs) based on Azure service-level
 agreements (SLAs).   Ensure that your SLO isn't higher than the   Azure SLAs   to avoid
 unrealistic expectations and potential problems.
 Be aware of the complexities that dependencies introduce. For example, some
 dependencies, like virtual networks and network interface cards (NICs), don't have their
 own SLAs. Other dependencies, such as an associated data disk, have SLAs that integrate
 with VM SLAs. You should consider these variations because they can affect VM
 performance and reliability.
 Factor in the critical dependencies of VMs on components like disks and networking
 components. If you understand these relationships, then you can determine the critical
 flows that affect reliability.
 ＂
 Create state isolation.   Workload data should be on a separate data disk to prevent
 interference with the OS disk. If a VM fails, you can create a new OS disk with the same
 data disk, which ensures resilience and fault isolation. For more information, see
 Ephemeral OS disks .
 ＂
 Make VMs and their dependencies redundant across zones.   If a VM fails, the workload
 should continue to function because of redundancy. Include dependencies in your
 ＂
redundancy choices. For example, use the built-in redundancy options that are available
 with disks. Use zone-redundant IP addresses to ensure data availability and high uptime.
 Avoid workload designs that depend on a single VM, as that VM will not be resilient to
 planned or unplanned maintenance or reliability events.
 Be ready to scale up and scale out   to prevent service-level degradation and to avoid
 failures.   Virtual Machine Scale Sets   have autoscale capabilities that create new instances as
 required and distribute the load across multiple VMs and availability zones.
 ＂
 Explore the automatic recovery options.   Azure supports health degradation monitoring
 and self-healing features for VMs. For example, scale sets provide   automatic instance
 repairs . In more advanced scenarios, self-healing involves using Azure Site Recovery,
 having a passive standby to fail over to, or redeploying from infrastructure as code (IaC).
 The method that you choose should align with the business requirements, your
 organizational operations, and support your ability to conduct   recovery drills . For more
 information, see   VM service disruptions .
 ＂
 Rightsize the VMs and their dependencies.   Understand your VM's expected work to
 ensure that it's not undersized and can handle the maximum load. Have extra capacity to
 mitigate failures.
 ＂
 Create a comprehensive disaster recovery plan.   Disaster preparedness involves creating a
 comprehensive plan and deciding on a technology for recovery.
 Dependencies and stateful components, such as attached storage, can complicate
 recovery. If disks go down, then that failure affects the VM's functioning. Include a clear
 process for these dependencies in your recovery plans.
 ＂
 Distribute applications across VMs   For example, in an N-tier workload, don't put
 applications or storage services from different tiers on the same VMs, instead run each tier
 on different VMs. Design your workload with a single responsibility principal in mind,
 which allows you to tune the reliability characteristics and recovery strategy per VM
 grouping.
 ＂
 Run operations with rigor.   Reliability design choices must be supported by effective
 operations based on the principles of monitoring, resiliency testing in production,
 automated application VM patches and upgrades, and consistency of deployments. For
 operational guidance, see   Operational Excellence .
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 (Scale set)   Use Virtual Machine Scale
 Sets in   Flexible orchestration mode   to
 deploy VMs.
 Future-proof your application for scaling and take advantage of
 the high availability guarantees that spread VMs across fault
 domains in a region or an availability zone.
 (VMs)   Implement health endpoints
 that emit instance health statuses on
 VMs.
 (Scale set)   Enable automatic repairs   on
 the scale set by specifying the
 preferred repair action.
 Consider setting a time frame during
 which automatic repairs pause if the
 VM's state changes.
 Maintain availability even if an instance is deemed unhealthy.
 Automatic repairs initiate recovery by replacing the faulty
 instance.
 Setting a time window can prevent inadvertent or premature
 repair operations.
 (Scale set)   Enable overprovisioning   on
 scale sets.
 Overprovisioning reduces deployment times and has a cost
 benefit because the extra VMs aren't billed.
 (Scale set) Preallocate instances with
 standby pools .
 Standby pool instances remain dormant but are ready to take
 over workloads if a failure occurs. This capability enhances the
 system's reliability.
 (Scale set) Allow Flexible orchestration
 to   spread the VM instances   across as
 many fault domains as possible.
 This option isolates fault domains. During maintenance periods,
 when one fault domain is updated, VM instances are available
 in the other fault domains.
 (Scale set)   Deploy across availability
 zones   on scale sets. Set up at least two
 instances in each zone.
 Zone balancing   equally spreads the
 instances across zones.
 The VM instances are provisioned in physically separate
 locations within each Azure region that are tolerant to local
 failures.
 Keep in mind that, depending on resource availability, there
 might be an uneven number of instances across zones. Zone
 balancing supports availability by making sure that, if one zone
 is down, the other zones have sufficient instances.
 Two instances in each zone provide a buffer during upgrades.
 (Scale set) To enhance service uptime
 while maintaining control over the cost
 implications of upgrades, enable
 MaxSurge .
 New instances are created in batches by using the latest scale
 model. After the new instances are healthy, the old instances
 are deleted in batches. This process continues until all instances
 are updated, which ensures no downtime during updates.
 (VMs) Protect VMs that cannot be
 easily rebuilt from IaC and
 bootstrapping with   Azure Backup
 Instant Restore .
 Having virtual machine snapshots in an Azure Recovery
 Services vault allows you implement your RPO requirements to
 recover state on disks attached to a faulted VM.
 (VMs) Take advantage of the   capacity
 reservations feature .
 Capacity is reserved for your use and is available within the
 scope of the applicable SLAs. You can delete capacity
Recommendation   Benefit
 reservations when you no longer need them, and billing is
 consumption based.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design of Virtual Machines.
 Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Security
 Workload design checklist
 Review the security baselines   for   Linux   and   Windows   VMs and   Virtual Machine Scale Sets .
 As part of your baseline technology choices, consider the security features of the VM SKUs
 that support your workload.
 ＂
 Ensure timely and automated security patching and upgrades.   Make sure updates are
 automatically rolled out and validated by using a well-defined process. Use a solution like
 Azure Automation   to manage OS updates and maintain security compliance by making
 critical updates.
 ＂
 Identify the VMs that hold state.   Make sure that data is classified according to the
 sensitivity labels that your organization provides. Protect data by using security controls
 like appropriate levels of at-rest and in-transit encryption. If you have high sensitivity
 requirements, consider using high-security controls like double encryption and Azure
 confidential computing to protect data-in-use.
 ＂
 Provide segmentation   to the VMs and scale sets by setting network boundaries and
 access controls. Place VMs in resource groups that share the same lifecycle.
 ＂
 Apply access controls to the identities   that try to reach the VMs and also to the VMs that
 reach other resources. Use Microsoft Entra ID for authentication and authorization needs.
 Put strong passwords, multifactor authentication, and role-based access control (RBAC) in
 place for your VMs and their dependencies, like secrets, to permit allowed identities to
 perform only the operations that are expected of their roles.
 ＂
Recommendation   Benefit
 (Scale set)   Assign a managed identity to scale sets .   All
 VMs in the scale set get the same identity through the
 specified VM profile.
 (VMs) You can also   assign a managed identity to
 When VMs communicate with other resources,
 they cross a trust boundary. Scale sets and VMs
 should authenticate their identity before
 communication is allowed. Microsoft Entra ID
 handles that authentication by using managed
 identities.
 Restrict resource access based on conditions by using Microsoft Entra Conditional Access.
 Define the conditional policies based on duration and the minimum set of required
 permissions.
 Use network controls to restrict ingress and egress traffic.   Isolate VMs and scale sets in
 Azure Virtual Network and define network security groups to filter traffic. Protect against
 distributed denial of service (DDoS) attacks. Use load balancers and firewall rules to
 protect against malicious traffic and data exfiltration attacks.
 Use   Azure Bastion   to provide more secure connectivity to the VMs for operational access.
 Communication to and from the VMs to platform as a service (PaaS) solutions should be
 over private endpoints.
 ＂
 Reduce the attack surface   by hardening OS images and removing unused components.
 Use smaller images and remove binaries that aren't required to run the workload. Tighten
 the VM configurations by removing features, like default accounts and ports, that you
 don't need.
 ＂
 Protect secrets   such as the certificates that you need to protect data in transit. Consider
 using the Azure Key Vault extension for   Windows   or   Linux   that automatically refreshes the
 certificates stored in a key vault. When it detects a change in the certificates, the extension
 retrieves and installs the corresponding certificates.
 ＂
 Threat detection.   Monitor VMs for threats and misconfigurations. Use   Defender for
 Servers   to capture VM and OS changes, and maintain an audit trail of access, new
 accounts, and changes in permissions.
 ＂
 Threat prevention.   Protect against malware attacks and malicious actors by implementing
 security controls like firewalls, antivirus software, and intrusion detection systems.
 Determine whether a   Trusted Execution Environment (TEE)   is required.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 individual VMs   when you create them and then add it
 to a scale set if needed.
 (Scale set)   Choose VM SKUs that have security
 features.
 For example,   some SKUs support BitLocker encryption ,
 and   confidential computing   provides encryption of
 data-in-use.
 Review the features to understand the limitations.
 Azure-provided features are based on signals
 that are captured across many tenants and can
 protect resources better than custom controls.
 You can also use policies to enforce those
 controls.
 (VMs, scale set)   Apply organization-recommended
 tags   in the provisioned resources.
 Tagging   is a common way to segment and
 organize resources and can be crucial during
 incident management. For more information,
 see   Purpose of naming and tagging .
 (VMs, scale set)   Set a security profile   with the security
 features that you want to enable in the VM
 configuration.
 For example, when you specify   encryption at host   in
 the profile, the data that's stored on the VM host is
 encrypted at rest and flows are encrypted to the
 storage service.
 The features in the security profile are
 automatically enabled when the VM is created.
 For more information, see   Azure security
 baseline for Virtual Machine Scale Sets .
 (VMs, scale set)   Enable Trusted Launch on your Virtual
 Machines.   Trusted Launch   provides hardware-based
 security features including secure boot and virtual
 Trusted Platform Module (vTPM) for enhanced security
 posture without requiring infrastructure redeployment.
 You can enable Trusted Launch on existing Virtual
 Machine Scale Sets** through   in-place upgrade
 capabilities .
 Enhanced security through hardware-based
 security capabilities that can be retrofitted to
 existing infrastructure without service
 disruption, enabling organizations to improve
 compliance posture while maintaining
 operational continuity.
 (VMs)   Choose secure networking options   for your
 VM's network profile.
 Don't directly associate public IP addresses to your
 VMs and don't enable IP forwarding.
 Ensure that all virtual network interfaces have an
 associated network security group.
 You can set segmentation controls in the
 networking profile.
 Attackers scan public IP addresses. This activity
 makes VMs vulnerable to threats.
 (VMs)   Choose secure storage options   for your VM's
 storage profile.
 Enable disk encryption   and data-at-rest encryption by
 default. Disable public network access to the VM disks.
 Disabling public network access helps prevent
 unauthorized access to your data and
 resources.
Recommendation   Benefit
 (VMs, scale set)   Include extensions in your VMs   that
 protect against threats.
 For example,
 - Key Vault extension for   Windows   and   Linux
 -   Microsoft Entra ID authentication
 -   Microsoft Antimalware for Azure Cloud Services and
 Virtual Machines
 - Azure Disk Encryption extension for   Windows   and
 Linux .
 The extensions are used to bootstrap the VMs
 with the right software that protects access to
 and from the VMs.
 Microsoft-provided extensions are updated
 frequently to keep up with the evolving security
 standards.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Virtual
 Machines and its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Cost Optimization
 Workload design checklist
 Estimate realistic costs.   Use the   pricing calculator   to estimate the costs of your VMs.
 Identify the best VM for your workload by using the VM selector. For more information,
 see   Linux   and   Windows   pricing.
 ＂
 Implement cost guardrails.   Use governance policies to restrict resource types,
 configurations, and locations. Use RBAC to block actions that can lead to overspending.
 ＂
 Choose the right resources.   Your selection of VM plan sizes and SKUs directly affect the
 overall cost. Choose VMs based on workload characteristics. Is the workload CPU intensive
 or does it run interruptible processes? Each SKU has associated disk options that affect the
 overall cost.
 ＂
 Choose the right capabilities for dependent resources.   Save on backup storage costs for
 the vault-standard tier by using Azure Backup storage with reserved capacity. It offers a
 ＂
discount when you commit to a reservation for either one year or three years.
 The archive tier in Azure Storage is an offline tier that's optimized for storing blob data
 that's rarely accessed. The archive tier offers the lowest storage costs but higher data
 retrieval costs and latency compared to the hot and cool online tiers.
 Consider using   zone-to-zone disaster recovery   for VMs to recover from site failure while
 reducing the complexity of availability by using zone-redundant services. There can be
 cost benefits from reduced operational complexity.
 Choose the right billing model.   Evaluate whether commitment-based models for
 computing optimize costs based on the business requirements of workload. Consider
 these Azure options:
 Azure reservations : Prepay for predictable workloads to reduce costs compared to
 consumption-based pricing.
 Savings plan : If you commit to spend a fixed hourly amount on compute services for
 one or three years, then this plan can reduce costs.
 Azure Hybrid Benefit : Save when you migrate your on-premises VMs to Azure.
 ＂
）   Important
 Purchase reserved instances to reduce Azure costs for workloads that have stable
 usage. Manage usage to make sure that you're not paying for more resources than
 you're using. Keep reserved instances simple and keep management overhead low
 to reduce costs.
 Monitor usage.   Continuously monitor usage patterns and detect unused or underutilized
 VMs. For those instances, shut down VM instances when they're not in use. Monitoring is a
 key approach of Operational Excellence. For more information, see the recommendations
 in   Operational Excellence .
 ＂
 Look for ways to optimize.   Some strategies include choosing the most cost-effective
 approach between increasing resources in an existing system, or scaling up, and adding
 more instances of that system, or scaling out. You can offload demand by distributing it to
 other resources, or you can reduce demand by implementing priority queues, gateway
 offloading, buffering, and rate limiting. For more information, see the recommendations in
 Performance Efficiency .
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 (VMs, scale set)   Choose the right VM plan size
 and SKU.   Identify the best   VM sizes   for your
 workload.
 Use the VM selector to identify the best VM for
 your workload. See   Windows   and   Linux
 pricing.
 For workloads like highly parallel batch processing
 jobs that can tolerate some interruptions, consider
 using   Azure Spot Virtual Machines . Spot virtual
 machines are good for experimenting, developing,
 and testing large-scale solutions.
 SKUs are priced according to the capabilities that
 they offer. If you don't need advanced capabilities,
 don't overspend on SKUs.
 Spot virtual machines take advantage of the surplus
 capacity in Azure at a lower cost.
 (Scale set)   Mix regular VMs with spot virtual
 machines.
 Flexible orchestration lets you   distribute spot
 virtual machines   based on a specified percentage.
 Use   Spot Placement Score   to make data-driven
 decisions about choosing the best regions and VM
 sizes to maximize availability and reduce capacity-
 related failures.
 Reduce compute infrastructure costs by applying
 the deep discounts of spot virtual machines.
 Spot Placement Score assessment can help improve
 the overall success rate of deploying Spot VMs.
 (Scale set)   Reduce the number of VM instances
 when demand decreases.
 Set a scale-in policy   based on criteria.
 Scaling in resources when they're not in use
 reduces the number of VMs that run in the scale
 set, which saves costs.
 (VMs)   Stop VMs during off-hours.   You can use the
 Azure Automation Start/Stop   feature and
 configure it according to your business needs.
 The Start/Stop feature is a low-cost automation
 option that can significantly affect your idle
 instance costs.
 (VMs)   Free up CPU resources   by using   Azure
 Boost .
 Offloading back-end virtualization processes frees
 up CPU resources for the guest virtual machines.
 This optimization results in improved performance.
 Azure Boost is only available on specific VMs, so
 ensure that you also   choose VM sizes that have
 Azure Boost enabled .
 (VMs, scale set)   Take advantage of license
 mobility by using Azure Hybrid Benefit.   VMs have
 a licensing option that allows you to bring your
 own on-premises   Windows Server OS licenses   to
 Azure.
 Azure Hybrid Benefit also lets you bring certain
 Linux subscriptions to Azure.
 You can maximize your on-premises licenses while
 getting the benefits of the cloud.
Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Virtual Machines and
 scale sets.
 Operational Excellence
 Workload design checklist
 Monitor the VM instances.   Collect logs and metrics from VM instances to monitor
 resource usage and measure the health of the instances. Some common   metrics   include
 CPU usage, number of requests, and input/output (I/O) latency. Set up Azure Monitor
 alerts   to be notified about problems and to detect configuration changes in your
 environment.
 ＂
 Monitor the health of the VMs and their dependencies.
 Deploy monitoring components to collect logs and metrics that give a comprehensive
 view of your VMs, guest OS, and boot diagnostics data. Virtual Machine Scale Sets roll
 up telemetry, which allows you to view health metrics at an individual VM level or as an
 aggregate. Use Azure Monitor to view this data for each VM or aggregated across
 multiple VMs. For more information, see   Recommendations on monitoring agents .
 Take advantage of networking components that check the health status of VMs. For
 example, Azure Load Balancer pings VMs to detect unhealthy VMs and reroute traffic
 accordingly.
 Set up Azure Monitor alert rules. Determine important conditions in your monitoring
 data to identify and address problems before they affect the system.
 ＂
 Create a maintenance plan   that includes regular system patching as a part of routine
 operations. Include emergency processes that allow for immediate patch application. You
 can have custom processes to manage patching or partially delegate the task to Azure.
 Azure provides features for individual   VM maintenance . You can set up maintenance
 windows to minimize disruptions during updates. During platform updates, fault domain
 considerations are key for resilience. We recommend that you deploy at least two
 instances in a zone. Two VMs per zone guarantees a minimum of one VM in each zone
 ＂
Recommendation   Benefit
 (Scale set)   Virtual Machine Scale Sets in
 Flexible orchestration mode   can help simplify
 the deployment and management of your
 workload. For example, you can easily manage
 self-healing by using automatic repairs.
 Flexible orchestration can manage VM instances at
 scale. Handing individual VMs adds operational
 overhead.
 For example, when you delete VM instances, you have
 the option to delete or retain VM associated disks and
 NICs. VM instances can be spread across multiple fault
 domains so that update operations don't disrupt
 service.
 because only one fault domain in a zone is updated at a time. So, for three zones,
 provision at least six instances.
 Automate processes for bootstrapping, running scripts, and configuring VMs.   You can
 automate processes by using extensions or custom scripts. We recommend the following
 options:
 The   Key Vault VM extension   automatically refreshes certificates that are stored in a key
 vault.
 The   Azure Custom Script Extension   for Windows and Linux downloads and runs scripts
 on Virtual Machines. Use this extension for post-deployment configuration, software
 installation, or any other configuration or management task.
 Use cloud-init to set up the startup environment for Linux-based VMs.
 ＂
 Have processes for installing automatic updates.   Consider using   Automatic VM guest
 patching   for a timely rollout of critical patches and security patches. Use   Azure Update
 Manager   to manage OS updates for your Windows and Linux VMs in Azure.
 ＂
 Build a test environment   that closely matches your production environment to test
 updates and changes before you deploy them to production. Have processes in place to
 test the security updates, performance baselines, and reliability faults. Take advantage of
 Azure Chaos Studio fault libraries to inject and simulate error conditions. For more
 information, see   Azure Chaos Studio fault and action library .
 ＂
 Manage your quota.   Plan what level of quota your workload requires and review that level
 regularly as the workload evolves. If you need to increase or decrease your quota,   request
 those changes early .
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 You can use all of the standard VM APIs when
 managing Flexible orchestration instances. Both Linux
 and Windows VMs can reside in the same flexible scale
 set, simplifying the management of heterogeneous
 workloads.
 (Scale set) Attaching or detaching a single
 instance VM to or from   Virtual Machine Scale
 Sets in   Flexible orchestration mode   gives you
 the flexibility to respond to operational needs
 without redeploying infrastructure.
 Attaching VMs enables you to bring existing VMs under
 the management of a VMSS Flex, allowing centralized
 control over updates, scaling, and monitoring.
 Detaching VMs from VMSS Flex lets you isolate a VM
 for troubleshooting or special configuration without
 disrupting the rest of the scale set.
 (Scale set)   Keep your VMs up to date   by
 setting an   upgrade policy . We recommend
 rolling upgrades. However, if you need
 granular control, choose to upgrade manually.
 For Flexible orchestration, you can use   Azure
 Update Manager .
 Security is the primary reason for upgrades. Security
 assurances for the instances shouldn't decay over time.
 Rolling upgrades are done in batches. This approach
 ensures that all instances aren't down at the same time.
 (VMs, scale set) Automatically deploy VM
 applications from the   Azure Compute Gallery
 by defining the applications in the   profile .
 The VMs in the scale set are created and the specified
 apps are preinstalled, which makes management easier.
 Install prebuilt software components as
 extensions   as part of bootstrapping.
 Azure supports many extensions that can be
 used to configure, monitor, secure, and
 provide utility applications for your VMs.
 Enable automatic upgrades   on extensions.
 Extensions can help simplify the software installation at
 scale without you having to manually install, configure,
 or upgrade it on each VM.
 (VMs, scale set)   Monitor and measure the
 health   of the VM instances.
 Deploy the   Monitor agent   extension to your
 VMs to collect monitoring data from the guest
 OS with OS-specific   data collection rules .
 Enable   VM insights   to monitor health and
 performance and to view trends from the
 collected data.
 Use   boot diagnostics   to get information as
 Monitoring data is at the core of incident resolution. A
 comprehensive monitoring stack provides information
 about how the VMs are performing and their health. By
 continuously monitoring the instances, you can be
 ready for or prevent failures like performance overload
 and reliability problems.
Recommendation   Benefit
 VMs boot. Boot diagnostics also diagnose
 boot failures.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for Virtual Machines and scale
 sets.
 Performance Efficiency
 Workload design checklist
 Define performance targets.   Identify VM metrics to track and measure against
 performance indicators as response time, CPU utilization, and memory utilization, as well
 as workload metrics such as transactions per second, concurrent users, and availability and
 health.
 ＂
 Factor in the performance profile of VMs, scale sets, and disk configuration in your
 capacity planning.   Each SKU has a different profile of memory and CPU and behaves
 differently depending on the type of workload. Conduct pilots and proofs of concept to
 understand performance behavior under the specific workload.
 ＂
 VM performance tuning.   Take advantage of performance optimization and enhancing
 features as required by the workload. For example, use locally attached Non-Volatile
 Memory Express (NVMe) for high performance use cases and accelerated networking, and
 use Premium SSD v2 for better performance and scalability.
 ＂
 Take the dependent services into account.   Workload dependencies, like caching, network
 traffic, and content delivery networks, that interact with the VMs can affect performance.
 Also, consider geographical distribution, like zones and regions, which can add latency.
 ＂
 Collect performance data.   Follow the   Operational Excellence best practices   for monitoring
 and deploy the appropriate extensions to view metrics that track against performance
 indicators.
 ＂
Recommendation   Benefit
 (VMs, scale set)   Choose SKUs for VMs   that
 align with your capacity planning.
 Have a good understanding of your
 workload requirements, including the
 number of cores, memory, storage, and
 network bandwidth so that you can filter
 out unsuitable SKUs.
 Rightsizing your VMs is a fundamental decision that
 significantly affects the performance of your workload.
 Without the right number of appropriately sized VMs, you
 might experience performance problems having VMs that
 are regularly at peak capacity or accrue unnecessary costs
 by having unused capacity deployed.
 (VMs, scale set) Deploy latency-sensitive
 workload VMs in   proximity placement
 groups .
 Proximity placement groups reduce the physical distance
 between Azure compute resources, which can improve
 performance and reduce network latency between stand-
 alone VMs, VMs in multiple availability sets, or VMs in
 multiple scale sets.
 (VMs) Consider enabling   accelerated
 networking .
 It enables single root I/O virtualization (SR-IOV) to a VM,
 which greatly improves its networking performance.
 (VMs, scale set)   Set autoscale rules   to
 increase or decrease the number of VM
 instances in your scale set based on
 demand.
 If your application demand increases, the load on the VM
 instances in your scale set increases. Autoscale rules ensure
 that you have enough resources to meet the demand.
 Azure provides an extensive set of built-in policies related to Virtual Machines and its
 dependencies. Some of the preceding recommendations can be audited through Azure Policy.
 For example, you can check whether:
 Encryption is enabled at the host level.   Ensure that encryption is enabled at the host
 level to provide extra security for your VM data.
 Anti-malware extensions are deployed.   Verify that anti-malware extensions are deployed
 on VMs that run Windows Server and set for automatic updates to ensure ongoing
 protection.
 Proximity placement groups.   Use   proximity placement groups   in workloads where low
 latency is required to ensure that VMs are physically located close to each other.
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Azure policies
Automatic OS image patching is enabled.   Check that automatic OS image patching is
 enabled on scale sets to ensure that your VMs stay updated with security patches.
 Only approved VM extensions are installed.   Verify that only approved extensions are
 installed on your VMs. This approach helps minimize the risk of security vulnerabilities.
 Monitor and dependency agents are enabled.   Ensure that the Monitor agent and
 dependency agents are enabled on all new VMs to facilitate monitoring and dependency
 management.
 Only allowed VM SKUs are deployed.   Confirm that only approved VM SKUs are
 deployed. This policy ensures adherence to your cost constraints and resource
 requirements.
 Private endpoints are used for disk access.   Ensure that private endpoints are used to
 securely access disk resources. This approach helps prevent exposure to public networks.
 Vulnerability detection is enabled.   Enable vulnerability detection for your VMs. For
 Windows machines, configure rules such as daily scans with Microsoft Defender Antivirus
 to detect potential threats.
 For comprehensive governance, review the   Azure Policy built-in definitions for Virtual Machines
 and other policies that might affect the security of the compute layer.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Foundational architecture that demonstrates the key recommendations:   Virtual Machines
 baseline architecture .
 Consider the following articles as resources that demonstrate the recommendations
 highlighted in this article.
 Use the following reference architectures as examples of how you can apply this article's
 guidance to a workload:
 Azure Advisor recommendations
 Example architecture
 Related content
Single VM architectures:   Linux VM   and   Windows VM
 Foundational architecture that focuses on infrastructure recommendations:   Virtual
 Machines baseline architecture
 Build implementation expertise by using the following product documentation:
 Virtual Machines
 Virtual Machine Scale Sets
 Last updated on   11/21/2025

---
## 🔗 Related Context Links

* **Pillars**: [Reliability](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/reliability.md) | [Security](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/security.md) | [Performance Efficiency](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/performance_efficiency.md)
* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
