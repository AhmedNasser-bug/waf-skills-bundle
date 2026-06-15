---
title: "Architecture best practices for Azure"
date: "09/13/2025"
source_range: "L36608-L40127"
---

# Architecture best practices for Azure

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L36608-L40127)

Architecture best practices for Azure
 Load Balancer
 Article   •   02/04/2025
 The load balancing process distributes network traffic to a group of two or more back-
 end servers. Azure Load Balancer is an Azure-native service that does Layer-4 load
 balancing for User Datagram Protocol (UDP) and Transmission Control Protocol (TCP).
 Load Balancer helps provide low latency and high availability for regional and global
 deployments.
 This article assumes that as an architect, you've reviewed the   load-balancing options   in
 Azure and chose Load Balancer for your workload. The guidance in this article provides
 architectural recommendations that are mapped to the principles of the   Well-
 Architected Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resources:
 Load Balancer
 This guidance focuses the Standard Load Balancer SKU. Basic Load Balancer and
 Gateway Load Balancer SKUs are out of scope for this article.
 ）   Important
 How to use this guide
 Each section has a   design checklist   that presents architectural areas of concern
 along with design strategies localized to the technology scope.
 Also included are recommendations for the technology capabilities that can help
 materialize those strategies. The recommendations don't represent an exhaustive
 list of all configurations that are available for Load Balancer and its dependencies.
 Instead, they list the key recommendations mapped to the design perspectives. Use
 the recommendations to build your proof-of-concept or to optimize your existing
 environments.
 Foundational architecture that demonstrates the key recommendations:
 Azure Virtual Machines baseline architecture .
The purpose of the Reliability pillar is to provide continued functionality by   building
 enough resilience and the ability to recover fast from failures .
 Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine
 its relevance to your business requirements while keeping in mind the tiers and features
 of virtual machines (VMs). Extend the strategy to include more approaches as needed.
 
 > [!NOTE]
 For HTTP applications, consider Azure Application Gateway or Azure Front Door
 instead of Load Balancer. These alternatives manage load balancing and also
 provide features like Web Application Firewall (WAF) and Transport Layer Security
 (TLS) termination.
 For more information, see:
 Well-Architected Framework perspective on Azure Front Door
 Well-Architected Framework perspective on Azure Application Gateway
 Reliability
 Design checklist
 Understand the impact of Microsoft-backed guarantees.   In addition to other
 components in your architecture, factor service-level agreements (SLA) into the
 reliability target of your workload. Keep in mind the following important points:
 If the load-balanced endpoint can't connect to all healthy back-end servers for
 an entire minute, that minute is considered unavailable. However, if at least one
 ＂
request succeeds within the same minute, even if others fail, that minute isn't
 considered downtime.
 Downtime doesn't include minutes caused by Source Network Address
 Translation (SNAT) port exhaustion. Ensure that you configure your workload to
 handle the expected number of connections and open ports accordingly.
 Support zone redundancy in your workload architecture.   We recommend the
 Standard Load Balancer SKU. It has reliability features, such as availability zone
 support, traffic distribution across multiple regions, and the ability to handle more
 instances in the back-end pool. These feature help withstand failures at zonal,
 regional, and individual VM instance levels. Be aware of limitations, such as the
 maximum back-end pool size.
 ＂
> [!NOTE]
 In Load Balancer, you manage the number of load-balanced VMs but not the
 number of Load Balancer instances. You can configure a Load Balancer
 instance to be zone redundant, or pin it to a zone if the workload needs to
 collocate VMs in a single zone. The front-end IP address's zonal or multizone
 configuration dictates the load-balancing redundancy.
 Support regional redundancy in your workload architecture.   You can configure
 Load Balancer to be a global load balancer. In this setup, Load Balancer has a static
 anycast public IP address that broadcasts to multiple regions. When clients request
 this IP address, their requests go to the closest server instance. Load Balancer
 connects to regional load balancers to distribute traffic efficiently.
 ＂
 Evaluate changes in your networking stack to support reliable scaling.   Consider
 scaling out the back-end pool by using autoscale rules. Be aware of potential SNAT
 port exhaustion for outbound traffic. To address this problem, use Azure NAT
 Gateway for easier configuration, but understand that it lacks availability zone
 redundancy. Alternatively, use Load Balancer for added zone redundancy. For more
 information, see   Outbound connections .
 ＂
 Mitigate potential failures.   Do failure mode analysis and identify mitigations. The
 following table shows types of failures and how to mitigate them.
 ＂
 ﾉ   Expand table
Recommendation   Benefit
 Select the Standard Load Balancer SKU.
 For more information, see   SKU comparison .
 This SKU supports reliability features, such
 as availability zones and multiregion load
 balancing.
 Configure   rules   to map the front-end IP address to
 the back-end servers' IP addresses to enable load
 balancing.
 The back-end address pool should have at least two
 back-end endpoints to load balance for redundancy.
 Rules are the core of the load balancing
 algorithm. Without this configuration, the
 distribution modes are disabled.
 Configure   health probes .
 - Set the probing interval and threshold values.
 Consider the tradeoff between how fast you can
 detect failures and the number of requests to the
 Only healthy back-end pool instances
 receive new connections. This
 configuration helps maintain high
 availability and reliability because it
 Failure   Mitigation
 Traffic is routed to unhealthy application
 instances.
 Monitor workload instance health.
 Implement HTTP health probes that include
 checks for workload dependencies.
 Traffic is routed to a region that has an
 outage.
 Deploy extra instances in another region.
 Add a global load balancer to redirect traffic
 to the new region.
 The workload's user base was expanded to
 support users in a new region, and they have
 high latency. The application now
 experiences a high number of timeouts and
 failures.
 Deploy extra instances in a new region, and
 add them in the service configuration. As a
 global load balancer, Azure Load Balancer
 routes traffic closer to the users.
 Route traffic to healthy instances.   You can use HTTP or TCP for health probes. To
 provide richer status responses, consider creating an HTTP endpoint for health
 checks, even for non-HTTP apps. This approach is especially useful for checking
 dependencies and databases. Without HTTP probes, the load balancer relies on TCP
 connections, which might not accurately reflect VM health.
 You can configure the health probe on Load Balancer. For more information, see
 Design guidance on health probes .
 ＂
 Recommendations
 ﾉ   Expand table
Recommendation   Benefit
 endpoint.
 - Evaluate whether you want to send traffic to the
 instances when all instances have an unhealthy
 status. You might use this configuration to
 implement a graceful degradation experience. For
 more information, see   AllProbedUp .
 routes traffic away from unhealthy
 instances.
 Configure private and public IP addresses to be   zone
 redundant . The IP address determines the zone
 redundancy of Load Balancer.
 Zone redundancy helps the workload
 withstand zonal failures. When one zone
 fails, services can fail over to one of the
 remaining zones.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those
 goals by applying approaches to the technical design of Load Balancer.
 Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to
 include more approaches as needed.
 Security
 Design checklist
 Review security baselines.   To enhance the security posture of your application
 that's load balanced by Azure Load Balancer, review the   security baseline for Load
 Balancer .
 ＂
 Protect the back-end servers.   Deploy resources in a virtual network that doesn't
 have direct internet exposure. Front the virtual network with a load balancer. Ideally,
 the load balancer should have firewall capabilities. For HTTP applications, consider
 Application Gateway or Azure Front Door. For non-HTTP applications, consider
 Load Balancer with a private IP address (internal load balancer), and route traffic
 through Azure Firewall for added security. For more information, see   Internal load
 balancer .
 You can also use Load Balancer as a reverse proxy. In that case, the load balancer
 has a public IP address with SNAT, which exposes resources while masking their IP
 addresses.
 ＂
Recommendation   Benefit
 Configure the front-end IP
 address   to a private IP address
 in a virtual network.
 This approach helps ensure that the front-end IP address and
 virtual network remain isolated from direct internet exposure.
 The internal load balancer can't accept incoming traffic from
 the internet, which reduces potential attack vectors.
 > [!NOTE]
 To filter traffic to back-end servers, use network security groups (NSGs) on the
 subnets that contain the front end and back end. Don't apply NSGs directly to
 the Load Balancer service. When NSGs enforce rules, they consider the source
 ports, destination ports, and address ranges of the originating and destination
 computers, not the load balancer.
 Design for private connectivity.   Load Balancer works with Azure Private Link. If you
 spread application resources across virtual networks, you can connect resources in
 different virtual networks. Use virtual network peering or place Private Link in front
 of the internal load balancer. The Private Link option provides more secure access
 without needing a public IP address. It also restricts access from nonpeered
 networks.
 You can authorize private links via   role-based access control   to restrict access to
 only the identities that need it.
 ＂
 Protect your application from threats at the network edge.   For designs that use
 Load Balancer as the point of entry, implement traffic inspection at the endpoint
 level. This design doesn't have built-in security features like a WAF, so you must add
 extra measures to help secure HTTP applications. For more information, see   Public
 load balancer . Also ensure that you protect the load balancer endpoints from
 distributed denial-of-service (DDoS) attacks.
 ＂
 Encrypt network traffic.   Load Balancer works at Layer 4 and fully supports load
 balancing TCP and UDP traffic. Load Balancer doesn't support Secure Sockets Layer
 (SSL) and TLS termination. For HTTPS load balancing at the application layer, use
 Application Gateway.
 ＂
 Recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Protect the public load balancer
 with Azure DDoS Protection.
 A DDoS Protection plan provides advanced protection,
 including detection capabilities that monitor the endpoint for
 threats and signs of abuse.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in
 critical areas, and optimizing in others   to meet the organization's budget while
 meeting business requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for
 achieving those goals and making tradeoffs as necessary in the technical design related
 to Load Balancer and its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Cost Optimization
 Design checklist
 Factor load balancing expenses into your cost model.   Consider primary factors,
 such as the amount of data that Load Balancer processes and the number of
 inbound and outbound load balancing rules. For a precise cost estimation, use
 traffic logs to gauge your inbound and outbound traffic needs.
 ＂
 Set controls on spending.   Log and analyze Load Balancer costs. To manage costs
 effectively, use   Microsoft Cost Management   to   create budgets   and configure alerts.
 Costs can accumulate based on the amount of logged data and the storage
 duration, which affects bandwidth and storage expenses.
 ＂
 Remove unused resources.   Identify and remove unused load balancer instances.
 Analyze logs to evaluate usage. Delete load balancer instances that aren't
 associated with back-end VMs. Examine traffic logs to find underused resources.
 ＂
 Optimize flow costs.   Use efficient protocols and data compression to reduce the
 load on the traffic flow and minimize costs.
 To optimize costs, you can reduce the number of rules. Instead of having rules that
 use individual IP addresses and ports for each endpoint, define a rule for a range of
 ports in the front end that connects to a back-end pool.
 ＂
Recommendation   Benefit
 Use the   Azure pricing calculator   to estimate
 costs.
 You can convert anticipated traffic usage
 into cost estimates, which makes it easier to
 plan and budget.
 Evaluate the number of rules and reduce them, if
 possible.
 Evaluate whether you can use one rule to
 summarize a range of ports instead of defining
 several rules for individual IP addresses.
 For example, you can use   inbound NAT rules   to
 map IP addresses and ports to a back-end pool
 rather than to individual VMs.
 Consolidated rules optimize costs and
 simplify operations.
 When you scale up or down, you can add or
 remove IP addresses from the back-end
 pool without changing any rules.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for
 achieving those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational
 Excellence   for defining processes for observability, testing, and deployment related to
 Load Balancer.
 Implement optimization in the back-end flows. For example, multiple database
 queries that a load balancer intercepts can increase costs per query. To prevent this
 extra cost, consider implementing a stored procedure to consolidate the sequence
 of queries.
 Evaluate the cost of operations.   Consider resource expenses and operational costs,
 like maintenance, scaling, and compliance. Load balancer rules can significantly
 affect costs. Reduce the number of rules to optimize financial and management
 costs.
 ＂
 Recommendations
 ﾉ   Expand table
 Operational Excellence
 Design checklist
Recommendation   Benefit
 Use   multidimensional metrics .
 To minimize excessive alerts, set the aggregation type
 to   Average   , and use a five-minute data window that
 has a 95% threshold. For more information, see
 Configure alerts for multidimensional metrics . Review
 the examples for inbound and outbound availability.
 Comprehensive real-time insights and
 alert configuration provide enhanced
 detection of problems and enable
 prompt responses.
 Capture resource logs. Load Balancer entries depend
 on the   health event schema .
 Logs provide detailed records of events
 so that you can quickly identify and
 resolve problems.
 Use the built-in   Azure Monitor Insights dashboard for
 Load Balancer .
 Visualization facilitates well-informed
 design choices and helps you quickly
 identify, diagnose, and fix problems.
 During maintenance operations, set the   Admin state
 to   Down   to take a back-end instance out of rotation
 without disrupting existing connections. This
 configuration helps ensure that no new connections
 are forwarded to the back-end instance, while existing
 connections are gracefully terminated.
 This   Admin state   configuration helps
 reduce overhead and complexity when
 you take a VM out of the load balancing
 rotation for regular maintenance or
 patching.
 As an alternative option to take a back-
 end instance out of rotation, you can
 apply NSGs to block traffic from the
 Load Balancer health probe or the
 Use infrastructure as code.   Deploy and configure Load Balancer along with other
 networking components, like virtual networks, network peerings, private endpoints,
 and NSGs. Familiarize yourself with the   Microsoft.Network loadBalancers resource
 type .
 ＂
 Use layered deployment for hub-and-spoke architectures.   Deploy the hub first
 because it changes less frequently than the workload that's deployed in the spoke
 network. Deploy the load balancer with the workload. If you reuse a single load
 balancer across multiple workloads, consider placing it in the hub.
 ＂
 Implement a comprehensive networking monitoring system.   Impelement
 diagnostic capabilities, like multidimensional metrics for real-time insights and
 alerts, resource logs based on the health event schema, and the Azure Monitor
 Insights dashboard for comprehensive load balancer monitoring.
 ＂
 Recommendations
 ﾉ   Expand table
Recommendation   Benefit
 client's IP addresses and ports. This
 option increases complexity.
 Performance Efficiency is about   maintaining user experience even when there's an
 increase in load   by managing capacity. The strategy includes scaling resources,
 identifying and optimizing potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for
 achieving those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance
 Efficiency   for defining a baseline that's based on key performance indicators for Load
 Balancer.
 Performance Efficiency
 Design checklist
 Determine the network performance targets.   The load balancer has no limit on the
 traffic that it can support. But when you define performance targets and plan for
 capacity, you should test network performance.
 Use stress testing to understand the workload's bandwidth requirements. Include
 the load balancer in those tests. If a single virtual machine scale set with multiple
 VMs isn't sufficient, you might add another scale set by using the same load
 balancer. If the VMs don't receive requests quickly enough, you might need to
 adjust the networking components, such as adding more load balancers. But
 instead of changing the load balancer, consider making design changes and
 optimizing your workload to handle the load better.
 ＂
 Understand the limits when you design your scaling strategy.   To meet
 performance requirements and scale your workload, add or remove VMs from the
 back-end pool. A single back-end pool in Standard Load Balancer can handle up to
 5,000 VMs.
 Load Balancer doesn't apply throughput limits. But throughput limits for VMs and
 virtual networks still apply. For more information, see   VM network bandwidth .
 ＂
 Serve requests quickly.   Standard Load Balancer has a tier that routes traffic to
 back-end endpoints based on their geographic proximity to the user.
 ＂
Recommendation   Benefit
 Select the   global tier in Standard Load
 Balancer   if you have global users.
 This tier's geo-proximity distribution mode serves
 user requests from endpoints in the nearest region,
 which improves performance.
 Evaluate whether you should enable
 session persistence   when you want
 requests from the same user to direct to
 the same back-end server.
 From a reliability perspective, we don't
 recommend this approach. If you use this
 option, the application should gracefully
 recover without disrupting user sessions.
 There's also a load balancing tradeoff
 because it restricts the flexibility of
 distributing traffic across multiple back
 ends evenly.
 Session persistence can optimize performance and
 maintain continuity for user sessions, especially
 when applications rely on maintaining state
 information locally. But there are tradeoffs.
 During scale-out, send a   probe-down
 signal   until the application is fully initialized
 and ready to handle requests.
 During scale-in, send a probe-down signal
 for new connections on the endpoint that's
 Health probes can help optimize scaling operations.
 They help ensure that during scale-out, the
 application can handle the incoming load. Before a
 scale-in operation, they allow for a smooth
 reduction in instances without disrupting ongoing
 operations.
 Load Balancer also supports load distribution based on session persistence. When
 you enable this feature, requests from the same client are consistently directed to
 the same back-end server that handled their previous sessions.
 Collect data to analyze performance.   Load Balancer   multidimensional metrics   can
 analyze the service's performance. Configure alerts to detect performance changes.
 Use tools like the   Azure Monitor Insights dashboard   to visualize the status of Load
 Balancer. Ensure that the resource health feature monitors the health status, and
 stay informed about performance problems and outages.
 ＂
 Optimize network traffic.   Don't process the same data multiple times in separate
 steps. Instead, perform all necessary calculations in a batch, and then persist the
 data. This approach reduces latency and minimizes network traffic, which improves
 overall performance.
 ＂
 Recommendations
 ﾉ   Expand table
Feedback
 Was this page helpful?
 Recommendation   Benefit
 being scaled back. Pending requests on
 existing connections continue to be
 processed.
 Azure provides an extensive set of built-in policies related to Load Balancer and its
 dependencies. Some of the preceding recommendations can be audited through Azure
 Policy. For example, you can check whether:
 Load balancers, excluding Basic SKU load balancers, have resiliency features
 enabled for public IP addresses in their front end.
 Resource logs are enabled to track activities and events that occur on your
 resources and provide visibility and insights into changes.
 For comprehensive governance, review the   Azure Policy built-in definitions for Load
 Balancer   and other policies that might impact the security of traffic distribution.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments. Advisor recommendations are aligned with Well-
 Architected Framework pillars.
 For more information, see the recommendations in   Azure Advisor .
 Virtual Machines baseline architecture
 Load Balancer documentation
 Azure policies
 Azure Advisor recommendations
 Related resources
    Yes      No
Architecture best practices for Azure Local
 07/18/2025
 Azure Local extends Azure to customer-owned infrastructure using Azure Arc, enabling modern
 and traditional applications to run consistently across distributed or edge locations. The
 solution provides a unified management experience using Azure and supports a wide range of
 validated hardware from trusted Microsoft partners. You can use Azure Local and Azure Arc
 capabilities to keep business systems and application data on-premises to address data
 sovereignty, regulation and compliance, and latency requirements.
 This article assumes you have an understanding of hybrid systems and have working
 knowledge of Azure Local. The guidance in this article provides architectural recommendations
 that are mapped to the principles of the   Azure Well-Architected Framework pillars .
 This review focuses on the interrelated decisions for the following Azure resources:
 Azure Local ( platform ), 2311 and later
 Azure Local VMs ( workload )
 This guidance doesn't focus on specific resource types that you can deploy on Azure Local,
 such as   Azure Local VMs ,   Azure Kubernetes Service (AKS) , and   Azure Virtual Desktop . When
 you deploy these resource types on Azure Local, refer to the respective workload guidance to
 design solutions that meet your business requirements.
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 Technology scope
 > [!NOTE]
 This article covers the preceding scope and provides checklists and recommendations that
 are organized by   platform architecture   and   workload architecture . Platform concerns are
 the responsibility of the platform administrators. Workload concerns are the responsibility
 of the workload operator and application developers. These roles and responsibilities are
 distinct, but depending on your organization structure they could be owned by one team,
 or separate teams and individuals. Keep that distinction in mind when you apply the
 guidance.
 Reliability
The   Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 In hybrid cloud deployments, the goal is to reduce the effects of one component failure. Use
 these design checklists and configuration suggestions to lessen the impact of a component
 failure for workloads that you deploy on Azure Local.
 It's important to distinguish between   platform reliability   and   workload reliability . Workload
 reliability has a dependency on the platform. Application owners or developers must design
 applications that can deliver the defined reliability targets.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the performance of Azure
 Local. Extend the strategy to include more approaches as needed.
 Workload design checklist
 (Azure Local platform architecture and workload architecture)   Define workload reliability
 targets .
 Set your   service-level objectives (SLOs) so that you can evaluate availability targets .
 Calculate SLOs as a percentage, such as 99.9%, 99.95%, or 99.995%, that reflects
 workload uptime. Keep in mind that this calculation isn't based only on the platform
 metrics that the Azure Local instance or workload emits. To get a comprehensive target
 measurement, factor in nuanced factors that are quantified, such as expected downtime
 during releases, routine operations, supportability, or other workload-specific or
 organizational-specific factors.
 Microsoft-provided service-level agreements (SLAs) often influence SLO calculations.
 But Microsoft doesn't provide an SLA for the uptime and connectivity of Azure Local
 instances or the deployed workload, because Microsoft doesn't control the customer
 datacenter reliability ( such as power and cooling ) or the people and processes that
 administer the platform.
 ＂
 (Azure Local platform architecture)   Consider how performance and operations affect
 reliability .
 Degraded performance of the instance   or its dependencies can make the Azure Local
 platform unavailable. For example:
 Without proper workload capacity planning, it's challenging to   rightsize Azure Local
 instances   in the design phase, which is a requirement so that the workload can meet the
 desired reliability targets. Use the   Azure Local sizer tool   during instance design.
 ＂
Consider the " N+1 minimum requirement for number of machines " if you require highly
 available VMs. For business-critical or mission-critical workloads, consider using a " N+2
 number of machines " for the instance size if resiliency is paramount.
 The reliability of the platform depends on how well the critical platform dependencies,
 such as physical disk types, perform.   You must choose the right disk types for your
 requirements . For workloads that need low-latency and high-throughput storage, we
 recommend an all-flash ( NVMe/SSD only ) storage configuration. For general purpose
 compute, a hybrid storage ( NVMe or SSDs for cache and HDDs for capacity )
 configuration might provide more storage space. But the tradeoff is that spinning disks
 have significantly lower performance if your workload exceeds the   cache working set ,
 and HDDs have a much lower   mean time between failure   value compared to
 NVMe/SSDs. For more information, review the   physical disk drives section   of the Azure
 Local baseline reference architecture.
 Performance Efficiency   describes these examples in more detail.
 Improper Azure Local operations   can affect patching and upgrades, testing, and
 consistency of deployments. Here are some examples:
 If the Azure Local platform doesn't   evolve with the latest hardware original equipment
 manufacturer (OEM) firmware, drivers, and innovations , the platform might not take
 advantage of the latest resiliency features. Apply hardware OEM driver and firmware
 updates regularly. For more information, see   Solution Builder Extension updates for
 Azure Local   or speak to your hardware OEM partner for how to obtain firmware and
 driver updates.
 You must test the target environment for connectivity, hardware, and identity and
 access management before your deployment. Otherwise, you might deploy the Azure
 Local solution to an unstable environment, which can create reliability problems. You
 can use the   environmental checker tool in standalone mode   to detect problems, even
 before the instance hardware is available.
 For operational guidance, see   Operational Excellence .
 (Azure Local platform architecture)   Provide fault tolerance to the instance and its
 infrastructure dependencies .
 Storage design choices . For most deployments, the default option to " automatically
 create workload and infrastructure volumes " is sufficient. If you select the   advanced
 option: "create required infrastructure volumes only" , configure the appropriate   volume
 fault tolerance within Storage Spaces Direct   based on your workload requirements.
 These decisions influence the performance, capacity, and resiliency capabilities of the
 volumes. For example, a three-way mirror increases reliability and performance for
 ＂
instances with three or more machines. For more information, see   Fault tolerance for
 storage efficiency   and   Create Storage Spaces Direct virtual disks and volumes .
 Network architecture . Use a   validated network topology   to deploy Azure Local. Multi-
 machine instances,   with four or more physical machines , require the " storage switched "
 design. Instances with two or three machines can optionally use the " storage switchless "
 design. Regardless of the instance size, we recommend that you use dual top of rack
 (ToR) switches for the management and compute intents ( north and south uplinks ) to
 provide increased fault tolerance. The dual ToR topology also provides resiliency during
 switch servicing ( firmware update ) operations. For more information, see   Validated
 network topologies .
 (Workload architecture)   Build redundancy to provide resiliency .
 Consider a workload that you deploy on a single Azure Local instance as a   locally
 redundant deployment . The instance provides high availability at the platform level, but
 you must remember that you deploy the instance " in a single rack ". Therefore, for
 business-critical or mission-critical use cases, we recommend that you deploy multiple
 instances of a workload or service across two or more separate Azure Local instances,
 ideally in separate physical locations.
 Use industry-standard high-availability patterns for workloads, for example a design
 that provides active/passive synchronous or asynchronous data replication   ( such as SQL
 Server Always On ) . Another example is an external network load balancing ( NLB )
 technology that can route user requests across the multiple workload instances that run
 on Azure Local instances that you deploy in separate physical locations. Consider using
 a partner external NLB device. Or evaluate the   load balancing options   that support
 traffic routing for hybrid and on-premises services, such as an Azure Application
 Gateway instance that uses Azure ExpressRoute or a VPN tunnel to connect to an on-
 premises service.
 For more information, see   Deploy workloads instances across multiple Azure Local
 instances .
 ＂
 (Workload architecture)   Plan and test recoverability   based on your workload recovery
 point objective (RPO) and recovery time objective (RTO) targets.
 Have   a well-documented disaster recovery plan . Test the recovery steps regularly to ensure
 that your business continuity plans and processes are valid. Determine whether Azure Site
 Recovery is a viable choice for protecting VMs that run on Azure Local. For more
 information, see   Protect VM workloads with Azure Site Recovery on Azure Local (preview) .
 ＂
 (Workload architecture)   Configure and regularly test workload backup and restore
 procedures .
 ＂
Recommendation   Benefit
 For business or mission-critical scenarios,
 implement multi-region workload
 architectures, to allow maintenance windows
 when applying updates to reduce risk.
 For business or mission-critical scenarios ( with very strict
 / low SLO targets ) consider implementing maintenance
 windows when applying updates. For example, perform
 a failover of business critical workloads between active /
 passive Azure Local instances, as part of your disaster
 recovery and business continuity (BC/DR) capability.
 Using a workload failover approach reduces operational
 risks when applying updates to Azure Local, given the
 resiliency of any failover cluster is temporarily reduced
 when physical nodes are drained and restarted ( one by
 one ) during servicing operations.
 Reserve the equivalent of   one capacity disk
 worth of space per machine   within the
 Storage Spaces Direct storage pool.
 If you choose to create workload volumes after you
 deploy an Azure Local instance ( Advanced option:
 "create required infrastructure volumes only" ), we
 recommend that you   leave 5% to 10% of the total pool
 capacity unallocated in the storage pool . This reserved
 and unused, or free, capacity enables Storage Spaces
 Direct to repair "in-place" when a physical disk fails,
 which improves data resiliency and performance if a
 physical disk failure occurs.
 Ensure that all physical machines have network
 access to the list of   required outbound HTTPS
 endpoints   for Azure Local and Azure Arc.
 To reliably manage, monitor, and operate Azure Local
 instances or workload resources, the required outbound
 network endpoints must have access, either directly or
 through a proxy server. A temporary interruption
 doesn't affect the running status of the workload but
 might affect manageability.
 If you opt to create workload volumes ( virtual
 disks ) manually, use the most appropriate
 For Azure Local instances with three or more machines,
 consider using a three-way mirror to provide the
 Business requirements for   data recovery and retention   drive the strategy for workload
 backups. A comprehensive strategy includes considerations for   workload operating system
 (OS) and application persistent data , with the ability to restore individual ( point-in-time )
 file-level and folder-level data. Configure the backup retention policies based on your data
 recovery and compliance requirements, which determine the number and age of available
 data recovery points. Explore Azure Backup as an option to enable host-level or VM guest-
 level backups for Azure Local. Review data protection solutions from Backup independent
 software vendor partners where relevant. For more information, see   Azure Backup
 guidance and best practices   and   Azure Backup for Azure Local .
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 resiliency type   to maximize workload
 resiliency and performance. For any user
 volumes that you create manually after you
 deploy the instance,   create a storage path for
 the volumes in Azure . The volume can store
 workload VM configuration files, VM virtual
 hard disks (VHDs), and VM images via the
 storage path.
 highest resiliency and performance capabilities. We
 recommend that you use mirrored volumes for
 business-critical or mission-critical workloads.
 Consider implementing   workload anti-affinity
 rules   to ensure that the VMs that host multiple
 instances of the same service run on separate
 physical hosts. This concept is similar to
 " availability sets " in Azure.
 Make all components redundant. For business-critical or
 mission-critical workloads, use multiple Azure Local VMs
 or Kubernetes replica sets or pods to deploy multiple
 instances of your applications or services. This approach
 increases resiliency if an unplanned outage of a single
 physical machine occurs.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals
 by applying approaches to the technical design of Azure Local.
 Azure Local is a secure-by-default product that has more than 300 security settings enabled
 during the cloud deployment process. Default security settings provide a consistent security
 baseline to ensure that devices start in a known good state. And you can use   drift protection
 controls   to provide at-scale management.
 Default security features in Azure Local include hardened OS security settings, Application
 Control, volume encryption via BitLocker, secret rotation, local built-in user accounts, and
 Microsoft Defender for Cloud. For more information, see   Review security features .
 Start your design strategy based on the   design review checklist for Security . Identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Security
 Workload design checklist
 (Azure Local platform architecture)   Review the security baselines .   Azure Local and security
 standards   provide baseline guidance to strengthen the security posture of the platform
 and hosted workloads. If your workload needs to comply with specific regulatory
 ＂
compliance regulations, factor in the regulatory security standards, such as Payment Card
 Industry Data Security Standards and Federal Information Processing Standard 140.
 Azure Local platform-provided default settings   enable security features, including identity
 controls, network filtering, and encryption. These settings form a good security baseline
 for a newly provisioned Azure Local instance. You can customize each setting based on
 your organizational security requirements.
 Make sure that you   detect and protect against undesired security configuration drift .
 (Azure Local platform architecture)   Detect, prevent, and respond to threats . Continuously
 monitor the Azure Local environment and protect against existing and evolving threats.
 We recommend that you enable Defender for Cloud on Azure Local. Enable the basic
 Defender for Cloud plan ( free tier ) by using Defender Cloud Security Posture Management
 to monitor and identify steps that you can take to secure your Azure Local platform, along
 with other Azure and Azure Arc resources.
 To benefit from the enhanced security features, including security alerts for individual
 servers and Azure Local VMs, enable Microsoft Defender for Servers on your Azure Local
 instance machines and Azure Local VMs.
 Use   Defender for Cloud   to measure the security posture of Azure Local machines and
 workloads. Defender for Cloud provides a single pane of glass experience to help
 manage security compliance.
 Use   Defender for Servers   to monitor the hosted VMs for threats and misconfigurations.
 You can also enable endpoint detection and response capabilities on Azure Local
 machines.
 Consider aggregating security and threat intelligence data from all sources into a
 centralized security information and event management (SIEM) solution, such as
 Microsoft Sentinel .
 ＂
 (Azure Local platform architecture and workload architecture)   Create segmentation to
 contain the blast radius . There are several strategies to attain segmentation.
 Identity . Keep roles and responsibilities for the platform and workload separate. Allow
 only authorized identities to carry out the specific operations that align with their
 designated roles. Azure Local platform administrators use both Azure and local domain
 credentials to do platform duties. Workload operators and application developers
 manage workload security. To simplify delegating permissions, use   Azure Local built-in
 role-based access control (RBAC)   roles, such as 'Azure Local Administrator' for platform
 administrators and 'Azure Local VM Contributor' or 'Azure Local VM Reader' for
 ＂
workload operators. For more information about specific built-in role   actions , see   Azure
 RBAC documentation for hybrid and multicloud roles .
 Network . Isolate networks if needed. For example, you can provision multiple logical
 networks that use separate virtual local area networks (vLANs) and network address
 ranges. When you use this approach, ensure that the management network can reach
 each logical network and vLAN so that Azure Local machines can communicate with the
 vLAN networks through the ToR switches or gateways. This configuration is required for
 availability management of the workload, such as allowing infrastructure management
 agents to communicate with the workload guest OS.
 Review   Recommendations for building a segmentation strategy   for additional
 information.
 (Azure Local platform architecture and workload architecture)   Use a trusted identity
 provider to control access . We recommend Microsoft Entra ID for all authentication and
 authorization purposes. You can join a workload to an on-premises Windows Server Active
 Directory domain if required. Take advantage of features that support strong passwords,
 multifactor authentication, RBAC, and controls for the management of secrets.
 ＂
 (Azure Local platform architecture and workload architecture)   Isolate, filter, and block
 network traffic.   You might have a workload use case that requires virtual networks,
 microsegmentation via network security groups, network quality of service policies, or
 virtual appliance chaining so that you can bring in partner appliances for filtering. If you
 have such a workload, see   software-defined network considerations for network reference
 patterns   for a list of the supported features and capabilities that   Network Controller
 provides.
 ＂
 (Workload architecture)   Encrypt data to protect against tampering . Encrypt data in
 transit, data at rest, and data in use.
 Data-at-rest encryption is enabled on data volumes that you create during deployment.
 These data volumes include both infrastructure volumes and workload volumes. For
 more information, see   Manage BitLocker encryption .
 Use   trusted launch for Azure Local VMs   to improve security of Gen 2 VMs by using OS
 features of modern operating systems, such as Secure Boot, which can use a virtual
 Trusted Platform Module.
 ＂
 Operationalize secret management . Based on your organizational requirements, change
 the credentials that are associated with the deployment user identity for Azure Local. For
 more information, see   Manage secrets rotation .
 ＂
Recommendation   Benefit
 Use the   security baseline and drift controls   settings
 to apply and maintain security settings on instance
 machines.
 These configurations help to protect against
 unwanted changes and drift because they
 automatically refresh security settings every 90
 minutes to enforce the intended security posture
 of Azure Local.
 Use   Application Control   in Azure Local.   Application Control reduces the attack surface of
 Azure Local. Use the Azure portal or PowerShell to
 view policy settings and control policy modes.
 Application Control policies help to control which
 drivers and apps are allowed to run on your
 system.
 Enable volume encryption via BitLocker   for data
 encryption-at-rest protection.
 BitLocker protects OS and data volumes by
 encrypting the instance shared volumes that are
 created on the Azure Local. BitLocker uses XTS-
 AES 256-bit encryption. We recommended that
 you keep the volume encryption default setting
 enabled during Azure Local cloud deployment for
 all data volumes.
 Export   BitLocker recovery keys   to store them in a
 secure location that's external from the Azure Local
 instance.
 You might need BitLocker keys during specific
 troubleshooting or recovery actions. We
 recommend that you export, save, and back up
 encrypt keys for OS and data volumes from each
 (Azure Local platform architecture)   Enforce security controls . Use Azure Policy to audit
 and enforce built-in policies, such as " Application control policies should be consistently
 enforced " or " Encrypted volumes should be implemented ". You can use these Azure policies
 to audit security settings and assess the compliance status of Azure Local. For examples of
 the available policies, see   Azure policies .
 ＂
 (Workload architecture)   Improve workload security posture with built-in policies . To
 assess Azure Local VMs that run on Azure Local, you can apply built-in policies via the
 security benchmark, Azure Update Manager, or the Azure Policy guest configuration
 extension. You can use various policies to check the following conditions:
 Log Analytics agent installation
 Out-of-date system updates that need to be up to date with the latest security patches
 Vulnerability assessment and potential mitigations
 Use of secure communication protocols
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Azure Local instance via the 'Get-
 AsRecoveryKeyInfo' PowerShell cmdlet. Save the
 keys in a secure external location, such as Azure
 Key Vault.
 Use a security information and event management
 (SIEM) solution to increase security monitoring and
 alerting capabilities. To do so, you can   onboard
 Azure Arc-enabled servers (Azure Local platform
 machines) to Microsoft Sentinel . Alternatively, if you
 use a different SIEM solution, configure   syslog
 forwarding of security events   to the chosen
 solution.
 Forward security event data by using Microsoft
 Sentinel or syslog forwarding to provide alerting
 and reporting capabilities through integration
 with a customer-managed SIEM solution.
 Use   Server Message Block (SMB) signing   to
 enhance data-in-transit protection, which is enabled
 in the "default security settings."
 Server Message Block (SMB) signing allows you to
 digitally sign SMB traffic between an Azure Local
 platform and systems external to the platform
 (north or south). Configure signing for external
 SMB traffic between the Azure Local platform and
 other systems to help prevent relay attacks.
 Use the   Server Message Block (SMB) encryption
 setting to enhance data-in-transit protection, which
 is enabled in the "default security settings."
 The Server Message Block (SMB) encryption for
 in-instance traffic setting controls the encryption
 of traffic between physical machines in the Azure
 Local instance (east or west) on your storage
 network.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Azure Local
 and its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Cost Optimization
 Workload design checklist
Azure Local incurs costs for hardware, software licensing, workloads, guest VMs (Windows
 Server or Linux) licensing, and other integrated cloud services, such as Azure Monitor and
 Defender for Cloud.
 (Azure Local platform architecture and workload architecture)   Estimate realistic costs as
 part of cost modeling . Use the   Azure pricing calculator   to select and configure services
 like Azure Local, Azure Arc, and AKS on Azure Local. Experiment with various
 configurations and payment options to model costs.
 ＂
 (Azure Local platform architecture and workload architecture)   Optimize the cost of Azure
 Local hardware . Choose a hardware OEM partner that aligns with your business and
 commercial requirements. To explore the certified list of validated machines, integrated
 systems, and premier solutions, see   Azure Local solutions catalog   . Communicate your
 workload characteristics, size, quantity, and performance with your hardware partner so
 that you can rightsize a cost-effective hardware solution for the Azure Local machine and
 instance size.
 ＂
 (Azure Local platform architecture)   Optimize your licensing costs . Azure Local software is
 licensed and billed on a " per physical CPU core " basis. Use existing on-premises core
 licenses with   Azure Hybrid Benefit   to reduce licensing costs for Azure Local workloads,
 such as Azure Local VMs that run Windows Server, SQL Server, or AKS and Azure Arc-
 enabled Azure SQL Managed Instance. For more information, see   Azure Hybrid Benefit
 cost calculator   .
 ＂
 (Azure Local platform architecture)   Save on environment costs . Evaluate whether the
 following options can help optimize your resource usage.
 Take advantage of discount programs that Microsoft offers . Consider using Azure
 Hybrid Benefit to reduce the cost to run Azure Local and Windows Server workloads.
 For more information, see   Azure Hybrid Benefit for Azure Local .
 Explore promotional offers . Take advantage of the Azure Local 60-day free trial after
 registration for initial proof of concepts or validations.
 ＂
 (Azure Local platform architecture)   Save on operational costs .
 Evaluate technology options for patching, updating, and other operations . Update
 Manager is free for Azure Local instances and Azure Local VMs, for more information,
 see   Update Manager FAQ   and   Update Manager pricing   .
 Evaluate costs related to observability . Set up alert rules and data collection rules
 (DCRs) to meet your monitoring and auditing needs. The amount of data that your
 workload ingests, processes, and retains directly influences costs. Optimize by using
 smart retention policies, limiting the number and frequency of alerts, and choosing the
 ＂
Recommendation   Benefit
 Use   Azure Hybrid Benefit for Azure Local   if
 you have Windows Server Datacenter licenses
 with Software Assurance.
 With Azure Hybrid Benefit for Azure Local, you can
 maximize the value of your on-premises licenses and
 modernize your existing infrastructure to Azure Local at
 no additional cost.
 Choose either the Windows Server subscription
 add-on or bring your own license to license
 and activate the Windows Server VMs and use
 them on Azure Local. For more information, see
 License Windows Server VMs on Azure Local .
 While you can use any existing Windows Server licenses
 and activation methods available, optionally, you can
 enable "Windows Server subscription add-on" available
 for Azure Local only to subscribe Windows Server guest
 licenses through Azure which is charged for the total
 number of physical cores in the Azure Local instance.
 Use the   Azure verification for VMs   benefit
 extended to Azure Local so that supported
 Azure-exclusive workloads can work outside of
 the cloud.
 This benefit is enabled by default on Azure Local 2311
 or later. Use this benefit so that the VMs can operate in
 other Azure environments and workloads can benefit
 from offers that are available only in Azure, such as
 Extended Security Updates enabled by Azure Arc.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Monitoring and diagnostics are crucial. You can use metrics to measure performance statistics
 and to troubleshoot and remediate problems quickly. For more information about how to
 troubleshoot problems, see   Operational Excellence design principles   and   Collect diagnostic
 logs for Azure Local .
 right storage tier for storing logs. For more information, see   Cost Optimization
 guidance for Log Analytics .
 (Workload architecture)   Evaluate density over isolation . Use AKS on Azure Local to
 improve density and simplify workload management so that you can enable containerized
 applications to scale across multiple datacenter or edge locations. Azure Kubernetes
 Service (AKS) on Azure Local is included as part of Azure Local pricing, for more
 information, see   AKS on Azure Local pricing   .
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Operational Excellence
Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Azure Local.
 Workload design checklist
 (Azure Local platform architecture)   Increase supportability of Azure Local . Observability is
 enabled by default at the time of deployment. These capabilities enhance the
 supportability of the platform. Telemetry and diagnostic information is shared securely
 from the platform by using the   AzureEdgeTelemetryAndDiagnostics   extension, which is
 installed on all Azure Local machines by default. For more information, see   Azure Local
 observability .
 ＂
 (Azure Local platform architecture)   Use Azure services to reduce operational complexity
 and increase management scale . Azure Local is integrated with Azure to enable services
 such as Update Manager for patching the platform and Azure Monitor for monitoring and
 alerting. You can use Azure Arc and Azure Policy to manage security configuration and
 compliance auditing. Implement Defender for Cloud to help manage cyber threats and
 vulnerability. Use Azure as the control plane for these operational processes and
 procedures to help reduce complexity, improve efficiencies of scale, and improve
 management consistency.
 ＂
 (Workload architecture)   Plan IP address network range requirements for workloads in
 advance . Azure Local provides a platform to deploy and manage virtualized or
 containerized workloads. Also consider the IP address requirements for logical networks
 that your workload uses. Review these resources:
 Azure Local ( platform ) network reference architecture and IP requirements
 Workloads deployed on Azure Local require   logical networks . For specific examples, see
 Network requirements for AKS clusters ,   Logical networks for Azure Local VMs , and
 Virtual Desktop with Azure Local .
 ＂
 (Workload configuration)   Enable monitoring and alerting for workloads that you deploy
 on Azure Local . You can use   Azure Monitor for virtual machines   , or   VM Insights for
 Azure Local VMs   , or use   Container Insights and managed Prometheus AKS clusters .
 Evaluate whether you should use a centralized Log Analytics workspace for your workload.
 For an example of a shared log sink ( data location ), see   Workload management and
 monitoring recommendations .
 ＂
 (Azure Local platform architecture)   Use proper validation techniques for a safe
 deployment . Use the   environmental checker tool in standalone mode   to assess the
 readiness of the target environment before you deploy an Azure Local solution. This tool
 ＂
Recommendation   Benefit
 Enable Monitor Insights on Azure Local
 instances   to enhance monitoring and
 alerting by using native Azure capabilities.
 Insights can monitor key Azure Local
 features by using the instance performance
 counters and event log channels that are
 collected by the data collection rule (DCR).
 For certain hardware infrastructure, such as
 Dell APEX, you can visualize hardware events
 in real time.
 For more information, see   Feature
 workbooks .
 Azure manages Insights, so it's always up to date, it's
 scalable across multiple instances, and it's highly
 customizable.
 Insights provides access to default workbooks with basic
 metrics, along with specialized workbooks that are
 created for monitoring key features of Azure Local. This
 feature provides near real-time monitoring. You can
 create graphs and customized visualization by using
 aggregation and the filter functionality. You can also
 configure custom alert rules.
 The cost of Insights is based on the quantity of data
 ingested and the data retention settings of the Log
 Analytics workspace. When you   enable Azure Local
 Insights , we   recommended   that you use the DCR created
 by the Insights creation experience. The prefix of the DCR
 name is   AzureStackHCI-   . It's configured to collect only the
 required data.
 Set up alerts , and configure the alert
 processing rules based on your
 organizational requirements. Get notified of
 changes in health, metrics, logs, or other
 types of observability data.
 -   Health alerts
 -   Log alerts
 -   Metric alerts
 Integrate Monitor alerts with Azure Local to get several
 key benefits at no extra cost. Get near real-time
 monitoring and customize alerts to notify the right team
 or admin for remediation.
 You can collect a comprehensive list of metrics for
 compute, storage, and network resources in Azure Local.
 Perform advanced logic operations on your log data and
 validates the proper configuration of required connectivity, hardware, Windows Server
 Active Directory, networks, and Azure Arc integration prerequisites.
 (Azure Local platform architecture)   Get current and stay current . Use the   Azure Local
 solution catalog   to stay current with the latest hardware OEM innovations for Azure
 Local instance deployments. Consider using premium solutions to benefit from extra
 integration, turn-key deployment capabilities, and a simplified update experience.
 Use Update Manager to update the platform and manage the OS, core agents, and
 services, including solution extensions. Stay current, and consider using the "Enable
 automatic upgrade" setting where possible for extensions.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 For more information, see   Recommended
 rules for metric alerts .
 evaluate metrics of your Azure Local instance at regular
 intervals.
 Use the update feature to integrate and
 manage various aspects of the Azure Local
 solution in one place. For more information,
 see   About updates in Azure Local .
 The update orchestrator is installed during the initial
 Azure Local instance deployment. This feature automates
 updates and management operations. To keep Azure
 Local in a supported state, make sure that you update
 your instances on a regular cadence to move to new
 baseline builds when they become available. This method
 provides new capabilities and improvements to the
 platform.
 For more information about   release trains , the cadence of
 updates, and the support window of each baseline build,
 see   Azure Local release information .
 To help with hands-on skilling, labs, training
 events, product demos, or proof-of-concept
 projects, consider using   Azure Arc
 Jumpstart   . Rapidly deploy Azure Local
 without the need for physical hardware by
 using a VM on Azure to deploy the solution.
 LocalBox   supports virtualized deployments of Azure
 Local to enable rapid testing and evaluation of the latest
 capabilities of Azure edge products, such as native Azure
 Arc and AKS integration in a self-contained sandbox.
 You can deploy this sandbox to an Azure subscription by
 using a VM that supports nested virtualization to emulate
 an Azure Local instance inside an Azure VM. Get Azure
 Local features like the new   cloud deployment feature   with
 minimal manual effort.
 For more information, see   Microsoft Tech Community
 blog   .
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key indicators for Azure Local.
 Performance Efficiency
 Workload design checklist
(Azure Local platform architecture)   Use the Azure Local-validated hardware   or integrated
 systems from OEM partner offerings. Consider using the premium solution builders in the
 Azure Local catalog   to optimize the performance of your Azure Local environment.
 ＂
 (Azure Local platform storage architecture) Choose the right   physical disk types for the
 Azure Local machines   based on your workload performance and capacity requirements.
 For high-performance workloads that require low latency and high-throughput storage,
 consider using an all-flash (NVMe/SSD only) storage configuration. For general purpose
 compute or large storage capacity requirements, consider using hybrid storage (SSD or
 NVMe for cache tier and HDDs for capacity tier), which might provide increased storage
 capacity.
 ＂
 (Azure Local platform architecture)   Use the   Azure Local sizer tool   during the instance
 design ( pre-deployment ) phase . Azure Local instances should be sized appropriately by
 using the workload capacity, performance, and resiliency requirements as inputs. The size
 determines the maximum number of physical machines that can be offline simultaneously
 ( cluster quorum ), such as any planned ( maintenance ) or unplanned ( power or hardware
 failure ) events. For more information, see   Cluster quorum overview .
 ＂
 (Azure Local platform architecture)   Use all-flash (NVMe or SSD) based solutions for
 workloads that have high-performance or low-latency requirements . These workloads
 include but are not limited to highly transactional database technologies, production AKS
 clusters, or any mission-critical or business-critical workloads with low-latency or high-
 throughput storage requirements. Use all-flash deployments to maximize storage
 performance. All-NVMe or all-SSD configurations ( especially at a very small scale ) improve
 storage efficiency and maximize performance because no drives are used as a cache tier.
 For more information, see   All-flash-based storage .
 ＂
 (Azure Local platform architecture)   Establish a performance baseline for Azure Local
 instance storage   before you deploy production workloads. Configure   Monitor Azure
 Local features with Insights   to monitor the performance of a single Azure Local instance
 or multiple instances simultaneously.
 ＂
 (Azure Local platform architecture)   Consider using the Monitor for Resilient File System
 (ReFS) deduplication and compression feature   after you enable Insights for the Azure
 Local instance. Determine whether you should use this feature based on your workload
 storage usage and capacity requirements. This feature provides monitoring for ReFS
 deduplication and compression savings, performance impact, and jobs. For more
 information, see   Monitor ReFS deduplication and compression .
 As a minimum requirement, plan to reserve   1 x physical machines (N+1)   worth of
 capacity across the instance to ensure that instance machines can be drained when they
 ＂
Recommendation   Benefit
 If you select the advanced option to " create
 infrastructure volumes only " during Azure
 Local instance deployment, we recommend
 that you   create the virtual disks by using
 mirroring   when you create workload
 volumes for performance-intensive
 workloads.
 This recommendation benefits workloads that have strict
 latency requirements or that need high throughput with a
 mix of random read and write input/output operations per
 second (IOPs), such as SQL Server databases, Kubernetes
 clusters, or other performance-sensitive VMs. Deploy the
 workload VHDs on volumes that use mirroring to maximize
 performance and resiliency. Mirroring is faster than any
 other resiliency type.
 Consider using   DiskSpd to test workload
 storage performance   capabilities of the
 Azure Local instance.
 You can also use VMFleet to generate load
 and measure the performance of a storage
 subsystem. Evaluate whether you should
 use   VMFleet for measuring storage
 subsystem performance   .
 Establish a baseline for Azure Local instance performance
 before you deploy production workloads. DiskSpd allows
 administrators to test the storage performance of the
 instance by using various command line parameters. The
 main function of DiskSpd is to issue read and write
 operations and output performance metrics, such as
 latency, throughput, and IOPs.
 There are design tradeoffs with the approaches described in the pillar checklists. Here are some
 examples of advantages and drawbacks.
 Building redundancy increases costs
 Understand your workload's requirements up front, such as the workload recovery time
 objective (RTO) and recovery point objective (RPO) targets and storage performance
 requirements (IOPs and throughput), when you design and procure the hardware for an
 Azure Local solution. To deploy highly available workloads, we recommend a minimum of
 a three-machine instance, which enables three-way mirroring for workload volumes and
 data. For the compute resources, ensure that you deploy a minimum of "N+1 number of
 physical machines", which   reserves the capacity of a "single machine worth of space" in the
 instance at all times . For business-critical or mission-critical workloads, consider reserving
 " N+2 machines worth of capacity " to provide increased resiliency. For example, if two
 perform updates via Update Management. Consider reserving   2 physical machines (N+2)
 machines work of capacity for business-critical or mission-critical use cases.
 Configuration recommendations
 ﾉ   Expand table
 Tradeoffs
machines in the instance are offline, the workload can remain online. This approach
 provides increased resiliency for a scenario such as, if a machine running workload goes
 offline during a planned update procedure ( resulting in two machines being offline
 simultaneously ).
 For business-critical or mission-critical workloads, we recommend that you deploy two or
 more separate Azure Local instances and deploy multiple instances of your workload
 services across the separate instances. Use a workload design pattern that takes
 advantage of data replication and application load balancing technologies. For example,
 SQL Server always-on availability groups   use synchronous or asynchronous database
 replication to achieve low RTO and RTO targets across separate instances in different
 datacenters.
 Consequently, an increase in workload resiliency and a decrease in RTO and RPO targets
 increases costs and requires well-architected applications and operational rigor.
 Providing scalability without effective workload planning increases costs
 Incorrect instance sizing can lead to insufficient capacity or reduced return on investment
 (ROI) if the hardware is overprovisioned. Both scenarios affect costs.
 Increased capacity equals higher costs . During the Azure Local instance design phase,
 adequate planning is required to   rightsize the capabilities and number of instance
 machines   based on workload capacity requirements. Therefore, you must understand the
 workload requirements ( vCPUs, memory, storage, and X number of VMs ) and allow for
 some extra   headroom   in addition to projected growth. You can perform an add-machine
 gesture when you use a " storage switched " design. But it can take a long time to get more
 hardware after your deployment. And an add-note gesture is more complex than sizing
 the instance hardware and number of machines ( maximum 16 machines ) appropriately
 during the initial deployment.
 There are disadvantages if you overprovision the machine hardware specification and
 select the incorrect number of machines ( size of the instance ). For example, if the
 workload requirements are much smaller than the instance's overall capacity and the
 hardware is underused throughout the hardware warranty period, the ROI value might
 decrease.
 Azure provides an extensive set of built-in policies related to Azure Local and its dependencies.
 Some of the preceding recommendations can be audited through Azure Policy. For example,
 you can check whether:
 Azure policies
Host and VM networking should be protected.
 Encrypted volumes should be implemented.
 Application control policies should be consistently enforced.
 Secured-core requirements should be met.
 Review the   Azure Local built-in policies . Defender for Cloud has   new recommendations   that
 show the compliance state for the built-in policies. For more information, see   Built-in policies
 for Azure Security Center .
 If your workload runs on Azure Local VMs that you deploy on Azure Local, consider built-in
 policies, such as denying the creation or modification of Extended Security Updates licenses.
 For more information, see   Built-in policy definitions for Azure Arc-enabled workloads .
 Consider creating custom policies to provide extra governance for both the Azure Local
 resources and Azure Local VMs that you deploy on an Azure Local instance. For example:
 Auditing Azure Local host registration with Azure
 Ensuring that hosts run the latest OS version
 Checking for required hardware components and network configurations
 Verifying the enablement of necessary Azure services and security settings
 Confirming the installation of required extensions
 Assessing the deployment of Kubernetes clusters and AKS integration
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments. Here are some recommendations that can help you improve
 the reliability, security, cost effectiveness, performance, and operational excellence of your
 VMs.
 Reliability
 Security
 Cost Optimization
 Performance
 Operational Excellence
 Foundational architecture that demonstrates the key recommendations:   Azure Local baseline
 reference architecture .
 Azure Advisor recommendations
 Example architecture
Consider the following articles in Azure Architecture Center as resources that
 demonstrate the recommendations highlighted in this article.
 Foundational architecture that demonstrates the key recommendations:   Azure Local
 baseline reference architecture .
 If your organization needs a hybrid approach, carefully select your design choices
 related to a hybrid network architecture. For more information, see   Hybrid architecture
 design .
 Build implementation expertise by using the following Azure Local product
 documentation:
 Azure Local overview
 Azure Local network deployment considerations
 About Azure Local deployment
 Review Cloud Adoption Framework guidance:
 The Cloud Adoption Framework   Ready methodology   guides customers when they
 prepare their environment for cloud adoption. The methodology includes technical
 accelerators like Azure landing zones, which are the building blocks of any Azure cloud
 adoption environment. Review the following articles for more details about how to
 prepare your environment for a hybrid cloud.
 Prepare your environment for hybrid and multicloud scenarios
 Introduction to Azure Arc landing zone accelerator for hybrid and multicloud
 Next steps
Architecture best practices for Log
 Analytics
 08/11/2025
 Log Analytics workspaces in Azure Monitor are centralized repositories for collecting, storing,
 and analyzing log and performance data from various sources across your Azure environment.
 These workspaces serve as the primary data sink for monitoring information and support
 advanced querying, visualization, and alerting capabilities to help you gain insights into your
 workload's health and performance.
 This article assumes that as an architect, you understand the importance of comprehensive
 monitoring and observability for your workload and have chosen Log Analytics workspaces as
 part of your monitoring strategy. The guidance in this article provides architectural
 recommendations that are mapped to the principles of the   Azure Well-Architected Framework
 pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resources:
 Log Analytics workspaces
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the nature of your application
 and the criticality of its components. Extend the strategy to include more approaches as
 needed.
 Reliability
 Workload design checklist
 Review   service limits for Log Analytics workspaces :   The service limits section explains
 restrictions on data collection, data retention, and other aspects of the service. These limits
 help you design an effective workload observability strategy. Make sure that you review
 ＂
Azure Monitor service limits   because many functions, such as queries, work in tandem with
 Log Analytics workspaces.
 Plan for workspace resilience and recovery:   Log Analytics workspaces are regional and
 don't have built-in support for cross-regional redundancy or replication. Availability zone
 redundancy options are limited. Because of these limitations, you should determine the
 reliability requirements of your workspaces and strategize to meet those targets.
 Your requirements might stipulate that your workspace must be resilient to datacenter
 failures or regional failures. Or they might stipulate that you must be able to recover your
 data to a new workspace in a failover region.
 Each of these scenarios require extra resources and processes to be successful, so carefully
 consider how to balance your reliability targets with cost and complexity.
 ＂
 Choose the right deployment regions to meet your reliability requirements:   Deploy your
 Log Analytics workspace and data collection endpoints (DCEs) co-located with the
 workload components that emit operational data. Where you   deploy your workload
 should inform your choice of the appropriate region in which to deploy your workspace
 and your DCEs.
 You might need to weigh the regional availability of specific Log Analytics functionality,
 such as dedicated clusters, against other factors that are more central to your workload's
 reliability, cost, and performance requirements.
 ＂
 Exclude workspaces from critical path dependencies:   Log Analytics workspaces serve as
 important components of your observability system, but you shouldn't include them in
 your   workload's critical path . These workspaces collect and store operational data that's
 essential for monitoring and troubleshooting. However, the core functionality of your
 workload must remain independent of workspace availability. This architectural separation
 ensures that observability system outages don't cascade into workload runtime failures.
 ＂
 Ensure that your observability systems are healthy:   Like any other component of your
 workload, ensure that your monitoring and logging systems are functioning properly. To
 achieve reliable observability, enable features that send health data signals to your
 operations teams. Set up health data signals specific to your Log Analytics workspaces and
 associated resources.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 To support high durability of workspace data, deploy Log
 Analytics workspaces into a   region   that supports data
 resilience.
 Data resilience spreads replicas of your log
 data across availability zones, which provide
 protection against datacenter outages.
 Consider linking the workspace to a   dedicated cluster   in
 the same region.
 Even if you don't collect enough data now to
 justify a dedicated cluster, this preemptive
 regional choice helps support future growth.
 Deploy your workspace in the same region as the
 instances of your workload. Use   DCEs   in the same region
 as the Log Analytics workspace.
 If your workload is deployed in an active-active design,
 consider using multiple workspaces and DCEs spread
 across the regions in which your workload is deployed.
 Having your workspace and DCEs in the same
 region as your workload mitigates the risk of
 impacts by outages in other regions.
 Deploying workspaces in multiple regions
 adds complexity to your environment but
 provides better availability for geographically
 distributed workloads.
 Configure log multicasting to   send critical data to
 multiple workspaces   across different regions when
 workspace availability during regional failures is
 required. Set up   data collection rules (DCRs)   and
 diagnostic settings   to duplicate critical log streams to
 backup workspaces.
 Store Azure Resource Manager templates (ARM
 templates) for alerting resources with alternate
 workspace configurations to enable rapid failover.
 Log multicasting ensures continuous access to
 critical operational data for troubleshooting
 and incident response during regional
 outages. This access maintains visibility into
 workload health when primary monitoring
 infrastructure is unavailable.
 Trade-off: This configuration results in
 duplicate ingestion and retention charges, so
 only use it for critical data.
 If you require data to be protected in a datacenter or
 region failure, configure   data export   from the workspace
 to save data in an alternate location. Use   Azure Storage
 redundancy options , including geo-redundant storage
 (GRS) and geo-zone-redundant storage (GZRS), to
 further replicate this data to other regions.
 Data export doesn't provide resiliency against incidents
 that affect the regional ingestion pipeline. If you require
 the export of   tables not supported by data export , you
 can use other methods of exporting data, including
 Azure Logic Apps, to protect your data.
 Historic operational log data might not be
 readily queryable in the exported state.
 However, it ensures that the data survives a
 prolonged regional outage and can be
 accessed and retained for an extended period.
 For mission-critical workloads, consider implementing a
 federated workspace model that uses multiple
 workspaces to provide high availability if there's a
 regional failure.
 To implement this approach, follow the guidance
 described in   Health modeling and observability of
 The design methodology includes a federated
 workspace model with multiple Log Analytics
 workspaces to deliver high availability if there
 are multiple failures, including the failure of
 an Azure region.
 This strategy eliminates egress costs across
Recommendation   Benefit
 mission-critical workloads on Azure   for how to design
 highly reliable applications on Azure.
 regions, and your workload remains
 operational during a region failure.
 Design DCRs with a single responsibility principle to
 keep DCR rules simple and minimize transformation in
 DCRs as described in   Best practices for data collection
 rule creation and management .
 Use composition of rule assignments to achieve the
 desired observability scope for the logical target.
 When you use narrowly focused DCRs, it
 minimizes the risk of a rule misconfiguration
 having a broader effect. It also limits the
 effect to only the scope for which the DCR
 was built.
 Transformation can be powerful and
 necessary in some scenarios, but it can be
 challenging to test and troubleshoot keyword
 query language (KQL) work.
 Configure   daily cap   settings to prevent runaway
 ingestion while ensuring that critical operational data
 collection continues. Set the cap above your typical daily
 ingestion volume and create alerts when approaching
 capacity to investigate before critical data collection
 stops.
 Establish   data retention policies   that align with your
 troubleshooting and incident response requirements.
 This approach retains critical log types for sufficient
 periods to support root cause analysis.
 Daily caps help ensure continuous availability
 of essential troubleshooting data during
 outages and incidents by preventing
 misconfiguration from disrupting critical log
 collection needed for rapid incident response.
 Proper retention policies maintain access to
 historical operational data required for
 effective root cause analysis, trend
 identification, and pattern recognition that
 support reliable workload operations and
 faster mean time to recovery.
 Use   Log Analytics Workspace Insights   to track ingestion
 volume, ingested data versus your data cap,
 unresponsive log sources, and failed queries, among
 other data.
 Create   health status alerts   to proactively notify you if a
 workspace becomes unavailable because of a datacenter
 or regional failure.
 Workspace insights help ensure that you can
 successfully monitor the health of your
 workspaces and proactively act if workload
 health is at risk of degradation.
 As with all other components of your
 workload, it's critical that you're aware of
 health metrics and can identify trends to
 improve your reliability over time.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving these goals by
 applying approaches to the technical design around your monitoring and logging solution.
 Security
Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture.
 Workload design checklist
 Review security best practices:   Review best practices for security in the   Azure Monitor
 security baseline   and   Manage access to Log Analytics workspaces   articles.
 ＂
 Deploy your workspaces with segmentation as a cornerstone principle:   Implement
 segmentation at the networking, data, and access levels. Segmentation helps ensure that
 your workspaces are isolated to the appropriate degree. It also helps protect your
 workspaces from unauthorized access to the highest degree possible, while still meeting
 your business requirements for reliability, cost optimization, operational excellence, and
 performance efficiency.
 ＂
 Ensure that you can audit workspace reads and writes activities and associated
 identities:   Attackers can benefit from viewing operational logs. A compromised identity
 can lead to log injection attacks. Enable auditing of operations that run from the Azure
 portal or through API interactions and the associated users.
 If you aren't set up to audit your workspace, you might put your organization at risk of
 breaching compliance requirements.
 ＂
 Implement robust network controls:   Help secure network access to your workspace and
 your logs through network isolation and firewall functions. Insufficiently configured
 network controls increase the risk of unauthorized or malicious access.
 ＂
 Determine what types of data need immutability or long-term retention:   Your log data
 should be treated with the same rigor as workload data inside production systems. Include
 log data in your data classification practices to ensure that you successfully store sensitive
 log data according to its compliance requirements.
 ＂
 Protect log data at rest through encryption:   Segmentation alone won't completely
 protect the confidentiality of your log data. If unauthorized raw access occurs, encrypting
 the log data at rest helps prevent bad actors from using that data outside of your
 workspace.
 ＂
 Protect sensitive log data through obfuscation:   Just like workload data that resides in
 production systems, you must take extra measures to ensure that confidentiality is
 retained for sensitive information that might be intentionally or unintentionally present in
 operational logs. When you use obfuscation methods, it helps you hide sensitive log data
 from unauthorized access.
 ＂
Recommendation   Benefit
 Use   customer-managed keys   to protect data and saved
 queries in your workspaces when you require control
 over encryption keys.
 Customer-managed keys require a   dedicated cluster
 that has sufficient data volume to be cost-effective.
 Store your encryption keys in   Azure Key Vault   and
 consider the specific   Microsoft Sentinel requirements   if
 you use that service.
 Customer-managed keys provide control over
 the key life cycle and ability to revoke access to
 your data when regulatory or organizational
 requirements mandate customer-controlled
 encryption.
 Configure   Log query auditing   to track which users are
 running queries. Use   Log Analytics Workspace Insights
 to periodically review this data.
 Consider creating log query alert rules to proactively
 notify you when unauthorized users attempt to run
 queries.
 Query auditing records the details for each
 query run in a workspace and bolsters your
 security posture by ensuring that unauthorized
 access is caught immediately if it occurs.
 Use   private link   functionality to limit communications
 between log sources and your workspaces to private
 networking.
 Private links provide network isolation and let
 you control which virtual networks can access a
 given workspace. This approach further
 enhances your security through segmentation.
 Use   Microsoft Entra ID   instead of   API keys   for
 workspace API access when available. Use sufficiently
 scoped Microsoft Entra ID-based access for
 programmatic access.
 Microsoft Entra ID authentication provides a
 per-client audit trail for programmatic access,
 unlike API key-based access to the query APIs.
 Set the   access control mode   for the workspace to   Use
 resource or workspace permissions . This access control
 lets resource owners use   resource-context   to access
 their data without being granted explicit access to the
 workspace.
 Use   table level role-based access control (RBAC)   for
 users who require access to a set of tables across
 multiple resources. Assign the appropriate   built-in role
 to grant workspace permissions to administrators at
 either the subscription, resource group, or workspace
 level according to scope of their responsibilities.
 See   Manage access to Log Analytics workspaces   for
 Proper access control mode configuration
 simplifies your workspace configuration and
 helps ensure that users can't access
 operational data that they shouldn't. Users that
 have table permissions can access all the data
 in the table regardless of their resource
 permissions.
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 more information about the various options for
 granting access to data in the workspace.
 Use   data export   to send data to an Azure Storage
 account with   immutability policies   to help protect
 against data tampering.
 Determine the specific data types that should be
 exported based on compliance, auditing, or security
 requirements, and   purge   data as required.
 Data export with immutability policies meets
 compliance requirements for long-term
 retention of audit data. Data in a Log Analytics
 workspace can't be altered, but it can be
 purged.
 Filter records that shouldn't be collected by using the
 configuration for the specific data source. Use a
 transformation   if only specific columns in the data
 should be removed or obfuscated.
 If you have standards that require the original data to
 be unmodified, you can use the   'h' literal   in KQL queries
 to obfuscate query results displayed in workbooks.
 Data filtering and transformation helps ensure
 that you maintain confidentiality on sensitive
 information and comply with requirements
 proactively.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those business goals. They also help you make trade-offs as necessary in the technical design
 related to your monitoring and logging solution.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload aligns with the budget that's allocated
 for the workload. Your design should use the right Azure capabilities, monitor investments, and
 find opportunities to optimize over time.
 Cost Optimization
 Workload design checklist
 Perform cost modeling exercises:   These exercises help you understand your current
 workspace costs and forecast your costs relative to workspace growth. Analyze your
 growth trends in your workload and ensure that you understand plans for workload
 expansion to properly forecast your future operational logging costs.
 ＂
Recommendation   Benefit
 Configure the pricing tier for the amount of data that
 each Log Analytics workspace typically collects. If you
 collect enough data, use a   commitment tier   to commit
 to a daily minimum of data collected in exchange for a
 lower rate.
 For more information about commitment tiers and
 guidance about how to determine your appropriate
 usage level, see   Azure Monitor Logs cost calculations
 and options .
 To view estimated costs for your usage at different
 pricing tiers, see   Usage and estimated costs .
 Commitment tiers significantly decrease your
 cost compared to pay-as-you-go pricing when
 you collect sufficient daily data volumes to
 meet the minimum commitment thresholds.
 If you collect enough data across workspaces in a single
 region, link them to a   dedicated cluster   and combine
 their collected volume by using   cluster pricing .
 Configure the cluster to aggregate ingestion volumes
 from multiple workspaces to achieve cost-effective
 pricing tiers.
 Dedicated clusters with cluster pricing provide
 substantial cost savings when you have
 multiple workspaces in the same region. This
 setup allows you to combine their data
 volumes to reach higher commitment tiers and
 reduce per-gigabyte ingestion costs.
 Choose the right billing model:   Use your cost model to determine the best   billing model
 for your scenario. How you currently use your workspaces and how you plan to use them
 as your workload evolves determines whether a pay-as-you-go or commitment tier model
 is best suited for your scenario.
 Remember that you can choose different billing models for each workspace. You can also
 combine workspace costs in specific cases, so you can be granular in your analysis and
 decision-making.
 ＂
 Collect just the right amount of log data:   Perform regularly scheduled analysis of your
 diagnostic settings on your resources, data collection rule configuration, and custom
 application code logging to ensure that you don't collect unnecessary log data.
 ＂
 Treat nonproduction environments differently than production environments:   Review
 your nonproduction environments to ensure that your diagnostic settings and retention
 policies are configured appropriately. These settings and policies can often be significantly
 less robust than in production, especially for dev/test or sandbox environments.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Configure   data retention and archiving . Consider your
 specific requirements for having data readily available
 for log queries.
 Configure   archived logs   to retain data for up to seven
 years and still access it occasionally through   search jobs
 or by   restoring a set of data   to the workspace.
 Data retention and archiving configuration
 significantly reduces your cost for long-term
 data retention beyond the default period while
 maintaining access to historical data when
 needed.
 Use Summary rules for high-volume data streams to
 optimize storage costs.
 Summary rules   let you summarize high-ingestion-rate
 streams across Analytics, Basic, or Auxiliary plans,
 providing robust analysis, dashboarding, and long-term
 reporting experiences on summarized data. Summary
 rules enable automated data summarization capabilities
 that significantly reduce storage costs for high-volume
 log data while maintaining analytical insights through
 aggregated datasets.
 Summary rules provide cost-effective long-
 term data retention by creating tiered data
 architectures where high-frequency raw data is
 summarized for storage optimization.
 Organizations can balance cost efficiency with
 analytical requirements by maintaining
 detailed insights through aggregated datasets
 while optimizing long-term data retention
 expenses.
 If you use Microsoft Sentinel to analyze security logs,
 consider employing a separate workspace to store
 those logs. Review   Microsoft Sentinel pricing   to
 understand cost implications.
 Separate workspaces help you control costs by
 separating security logs subject to Microsoft
 Sentinel pricing from operational logs charged
 at standard Log Analytics pricing.
 Configure tables used for debugging, troubleshooting,
 and auditing as   Basic logs .
 Basic logs configuration provides lower
 ingestion costs for infrequently queried tables,
 where query charges can be offset by reduced
 ingestion costs.
 Capture the right amount of data by configuring
 diagnostic settings   and   DCRs   to collect only essential
 operational data.
 Review each resource's data sources to ensure that you
 collect data that provides monitoring value while
 avoiding unnecessary data. See   Cost optimization in
 Azure Monitor   for configuration guidance.
 Capturing the right amount of data reduces
 costs by focusing on operationally valuable
 data while eliminating noise. This approach
 ensures that you capture essential metrics
 without paying for data that doesn't contribute
 to monitoring objectives.
 Regularly analyze workspace usage data to identify
 trends and anomalies. Use   Log Analytics Workspace
 Insights   to periodically review the amount of data
 collected in your workspace.
 Further analyze data collection by using methods in
 Analyze usage in Log Analytics workspace   to determine
 whether other configurations can further decrease your
 usage.
 Regular usage analysis helps you understand
 data collection across various sources, identify
 anomalies and upward trends that might lead
 to excess costs, and proactively manage
 expenses when you introduce new data
 sources.
Recommendation   Benefit
 Create an alert when data collection is high. Set up
 proactive notifications for excessive usage .
 High data collection alerts enable you to
 address potential anomalies before the end of
 your billing period, which helps avoid
 unexpected bills.
 Configure a   daily cap   to prevent runaway ingestion
 because of misconfiguration or abuse, as described in
 When to use a daily cap .
 Create alerts to notify you when   the cap is reached   and
 when a   percentage is reached , such as 90 percent
 capacity.
 Daily cap configuration provides protection
 against unexpected budget overruns while
 giving you opportunity to investigate and
 address the cause of increased data before
 critical data collection is shut off.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals towards the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Log Analytics
 workspaces.
 Operational Excellence
 Workload design checklist
 Use infrastructure as code (IaC) for all functions related to your workload's Log Analytics
 workspaces:   Minimize the risk of human error that can occur from manually administering
 and operating your log collection, ingestion, storage, and querying functions, including
 saved queries and query packs, by automating as many of those functions as possible
 through code.
 Also, include alerts that report health status changes and the configuration of diagnostic
 settings for resources that send logs to your workspaces in your IaC code. Include the
 code with your other workload-related code to ensure that your safe deployment practices
 are maintained for the management of your workspaces.
 ＂
 Ensure that your workspaces are healthy and that you're notified when problems occur:
 Like any other component of your workload, your workspaces can encounter problems.
 These problems can consume valuable time and resources to diagnose and fix, and they
 might leave your team unaware of the production workload's status. Proactive monitoring
 ＂
Recommendation   Benefit
 Design the   Log Analytics workspace architecture   to
 meet your business requirements, including the
 number of workspaces to create and where to place
 them.
 If your workload uses a centralized platform team
 offering, ensure that you set all necessary
 operational access.
 A well-designed workspace strategy maximizes
 your workload's operational efficiency by limiting
 the distribution of your operational and security
 data, increasing visibility into potential problems,
 making patterns easier to identify, and minimizing
 your maintenance requirements.
 of workspaces and early problem mitigation enable operations teams to reduce time spent
 on troubleshooting and repairs.
 Separate your production from nonproduction workloads:   Avoid unnecessary complexity
 that can cause extra work for an operations team by using different workspaces for your
 production environment than those used by nonproduction environments. Comingled
 data can also lead to confusion because testing activities might appear to be events in
 production.
 ＂
 Prefer built-in tools and functions over non-Microsoft solutions:   Use built-in tools to
 extend the functionality of your monitoring and logging systems. You might need to put
 extra configurations in place to support requirements like recoverability or data
 sovereignty that aren't available out-of-the-box with Log Analytics workspaces. In these
 cases, when practical, use native Azure or Microsoft tools to minimize the number of tools
 that your organization must support.
 ＂
 Treat your workspaces as static rather than ephemeral components:   Like other types of
 data stores, workspaces shouldn't be considered among the ephemeral components of
 your workload. The Well-Architected Framework generally favors immutable infrastructure
 and the ability to quickly and easily replace resources within your workload as part of your
 deployments. But the loss of workspace data can be catastrophic and irreversible.
 For this reason, leave workspaces out of deployment packages that replace infrastructure
 during updates, and only perform in-place upgrades on the workspaces.
 ＂
 Ensure that the operations staff is trained on Kusto Query Language:   Train staff to create
 or modify queries when needed. If operators are unable to write or modify queries, it can
 slow critical troubleshooting or other functions because operators must rely on other
 teams to do that work for them.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Deploy Log Analytics workspaces by using IaC
 templates such as   ARM templates ,   Bicep , or
 Terraform   . Define workspace configurations and
 saved queries in version-controlled templates.
 Parameterize templates for environment-specific
 settings while maintaining standardized baseline
 configurations.
 IaC templates eliminate configuration drift
 between environments and reduce deployment
 errors through consistent, repeatable processes.
 Version control enables change tracking and
 facilitates audit trails for compliance
 requirements.
 Implement continuous integration and continuous
 delivery (CI/CD) pipelines that automate Log
 Analytics workspace deployments through   Azure
 Pipelines   or   GitHub Actions . Integrate automated
 testing to validate workspace configurations before
 production deployment.
 Colocate workspace infrastructure code with
 application code repositories to apply consistent
 safe deployment practices .
 Automated CI/CD pipelines reduce deployment
 time while maintaining consistent quality through
 validation.
 Safe deployment practices minimize risk of human
 error and provide rollback capabilities when
 problems occur during updates.
 Enforce workspace configuration standards by using
 Azure Policy   with built-in policies for Log Analytics
 workspaces. Create custom policies for organization-
 specific requirements such as mandatory diagnostic
 settings and naming conventions.
 Implement policy assignments at appropriate scopes
 to automatically apply governance rules to new
 workspaces and detect configuration drift.
 Policy enforcement ensures consistent
 governance across all workspaces without manual
 oversight, which reduces operational overhead.
 Automated compliance checking prevents security
 and operational problems by detecting
 configuration drift.
 Standardized configurations through policies
 support scalable workspace management and
 enable consistent audit posture.
 Use   Log Analytics Workspace Insights   to track the
 health and performance of your Log Analytics
 workspaces. Review the information that Log
 Analytics Workspace Insights provides regularly to
 track the health and operation of each of your
 workspaces.
 Create alert rules based on the   operation table   to be
 proactively notified when an operational problem
 occurs. Use   recommended alerts for the workspace
 to simplify how you create the most critical alert
 rules.
 Log Analytics Workspace Insights provides a
 unified view of the usage, performance, health,
 agents, queries, and change log for all your
 workspaces.
 Log Analytics Workspace Insights enables the
 creation of easily understood visualizations like
 dashboards or reports that operations teams and
 stakeholders can use to track workspace health.
 Practice continuous improvement by frequently
 revisiting Azure   diagnostic settings   on your
 resources,   DCRs , and application log verbosity.
 Ensure that you optimize your log collection strategy
 Continuous improvement practices help operators
 investigate and troubleshoot problems and
 handle routine, improvised, or emergency tasks as
 they occur. These practices also reduce log
Recommendation   Benefit
 through frequent reviews of your resource settings.
 From an operational standpoint, look to reduce the
 noise in your logs by focusing on those logs that
 provide useful information about a resource's health
 status.
 volume by focusing on activities that are most
 important for your operations team to track.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. This strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for Log Analytics workspaces.
 Performance Efficiency
 Workload design checklist
 Familiarize yourself with the fundamentals of   log data ingestion latency in Azure
 Monitor :   There are several factors that contribute to latency when ingesting logs into your
 workspaces. Many of these factors are inherent to the Azure Monitor platform.
 Understanding the factors and the normal latency behavior can help you set appropriate
 expectations within your workload operations teams.
 ＂
 Separate your nonproduction and production workloads:   Production-specific workspaces
 mitigate any overhead that nonproduction systems might introduce. Separation reduces
 the overall footprint of your workspaces by requiring fewer resources to handle log data
 processing.
 ＂
 Choose the right deployment regions to meet your performance requirements:   Deploy
 your Log Analytics workspace and DCEs close to your workload. Where you deploy your
 workload should inform your choice of the appropriate region in which to deploy your
 workspace and your DCEs.
 You might need to weigh the performance benefits of deploying your workspaces and
 DCEs in the same region as your workload against your reliability requirements if you have
 already deployed your workload into a region that can't support those requirements for
 your log data.
 ＂
Recommendation   Benefit
 Configure   log query auditing   and use   Log Analytics
 Workspace Insights   to identify slow and inefficient
 queries.
 Refer to   Optimize log queries in Azure Monitor   for
 guidance about how to improve performance of your
 slow log queries.
 Optimized queries return results faster and
 use fewer resources on the back end, which
 also makes the processes that rely on those
 queries more efficient.
 Use Search Jobs for complex analytical queries on large
 datasets and long-term retention data.
 Search Jobs   are asynchronous queries that run on any
 data in your Log Analytics workspace, including data from
 the long-term retention period. Search Jobs create new
 Analytics tables within your workspace that make results
 available for further queries. This capability enables
 separation of analytical workloads from operational
 monitoring, improving system performance while
 maintaining comprehensive data access.
 Search Jobs support complex historical data
 analysis without impacting real-time
 monitoring performance. They enable
 dedicated analytical processing with minimal
 resource conflicts, allowing security teams
 and analysts to run intensive queries on
 archived data while preserving operational
 monitoring responsiveness.
 Review   Azure Monitor service limits   and   Log Analytics
 workspaces   limits to understand restrictions that might
 affect your performance and workspace design.
 Design appropriately to mitigate service limits, which
 might require you to use multiple workspaces to avoid
 hitting limits associated with a single workspace.
 Understanding the limits that might affect
 the performance of your workspace helps
 you design appropriately to mitigate them
 and balance design decisions against
 requirements and targets for other pillars.
 Create   DCRs   specific to data source types inside one or
 more defined observability scopes.
 Create separate DCRs for performance and events to
 optimize the back-end processing compute usage.
 Separate DCRs for performance and events
 help mitigate back-end resource exhaustion
 and prevent excessive compute resource
 consumption that might cause the Azure
 Monitor agent to become unresponsive.
 Azure provides an extensive set of built-in policies related to Log Analytics and its
 dependencies. Some of the preceding recommendations can be audited through Azure Policy.
 For example, you can check whether the following controls are in place:
 Log Analytics clusters are encrypted with customer-managed keys.
 Configuration recommendations
 ﾉ   Expand table
 Azure policies
Saved queries are stored in customer storage accounts for encryption.
 Log Analytics workspaces block non-Microsoft Entra ID-based ingestion.
 Log Analytics workspaces block log ingestion and querying from public networks.
 Private link configurations are properly implemented for secure access.
 For comprehensive governance, review the   Azure Policy built-in definitions for Log Analytics
 and other policies that might affect the security of the monitoring and logging infrastructure.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Advisor .
 Azure Advisor recommendations
 Next step
 Best practices for a complete deployment of Azure Monitor
Architecture best practices for Azure
 Machine Learning
 09/30/2025
 Azure Machine Learning is a managed cloud service that you can use to train, deploy, and
 manage machine learning models. There are a wide range of choices and configurations for
 both training and deploying models, including compute SKUs and configurations. You can
 deploy Machine learning models to Machine Learning compute or to other Azure services such
 as Azure Kubernetes Service (AKS).
 This article provides architectural recommendations for making informed decisions when you
 use Machine Learning to train, deploy, and manage machine learning models. The guidance is
 based on the   Azure Well-Architected Framework pillars .
 This review focuses on the interrelated decisions for these Azure resources:
 Machine Learning
 Machine Learning compute clusters
 Machine Learning compute instances
 The review doesn't address connected resources such as data stores or Azure Key Vault.
 Technology scope
 > [!NOTE]
 For generative AI applications and AI agents, consider   Azure AI Foundry   as the preferred
 development platform. Azure AI Foundry is specifically designed for building, testing, and
 deploying generative AI solutions, including RAG (Retrieval Augmented Generation)
 applications and multi-modal AI experiences.
 Azure Machine Learning remains the comprehensive platform for traditional machine
 learning workloads, end-to-end MLOps pipelines, custom model training, and scenarios
 requiring advanced data preparation and feature engineering. If you're currently using
 Azure Machine Learning, continue to use it for your existing workloads and traditional ML
 scenarios.
 Reliability
The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 The   Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability   and determine its
 relevance to your business requirements. Extend the strategy to include more approaches as
 needed.
 Workload design checklist
 Resiliency : Deploy models to environments that support availability zones, such as AKS. By
 ensuring deployments are distributed across availability zones, you're ensuring a
 deployment is available even in the event of a datacenter failure. For enhanced reliability
 and availability, consider a multi-region deployment topology.
 ＂
 Resiliency : Ensure you have sufficient compute for both training and inferencing. Through
 resource planning, make sure your compute SKU and scale settings meet the requirements
 of your workload.
 ＂
 Resiliency : Segregate Machine Learning workspaces used for exploratory work from those
 used for production.
 ＂
 Resiliency : When using managed online endpoints for inferencing, use a release strategy
 such as blue-green deployments to minimize downtime and reduce the risk associated
 with deploying new versions.
 ＂
 Business requirements : Select your use of compute clusters, compute instances, and
 externalized inference hosts based on reliability needs, considering service-level
 agreements (SLAs) as a factor.
 ＂
 Recovery : Ensure you have self-healing capabilities, such as checkpointing features
 supported by Machine Learning, when training large models.
 ＂
 Recovery : Ensure you have a recovery strategy defined. Machine Learning doesn't have
 automatic failover. Therefore, you must design a strategy that encompasses the workspace
 and all its dependencies, such as Key Vault, Azure Storage, and Azure Container Registry.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Multi-region model deployment : For
 enhanced reliability and availability, consider
 a multi-region deployment environment
 when possible.
 A multi-region deployment ensures that your Machine
 Learning workloads continue to run even if one region
 experiences an outage. Multi-region deployment
 improves load distribution across regions, potentially
 enhancing performance for users located in different
 geographical areas. For more information, see   Failover for
 business continuity and disaster recovery .
 Model training resiliency : Use checkpointing
 features supported by Machine Learning
 including Azure Container for PyTorch, the
 TensorFlow Estimator class, or the Run object
 and the FileDataset class that support model
 checkpointing.
 Model checkpointing periodically saves the state of your
 machine learning model during training, so that it can be
 restored in case of interruption, failure, or termination.
 For more information, see   Boost checkpoint speed and
 reduce cost with Nebula .
 Use the Dedicated virtual machine tier for
 compute clusters : Use the Dedicated virtual
 machine tier for compute clusters for batch
 inferencing to ensure your batch job isn't
 preempted.
 Low-priority virtual machines come at a reduced price but
 are preemptible. Clusters that use the Dedicated virtual
 machine tier aren't preempted.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design around Machine Learning.
 Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Security
 Workload design checklist
 Availability : Reduce the attack surface of the Machine Learning workspace by restricting
 access to the workspace to resources within the virtual network.
 ＂
 Confidentiality : Guard against data exfiltration from the Machine Learning workspace by
 implementing network isolation. Ensure access to all external resources is explicitly
 approved and access to all other external resources isn't permitted.
 ＂
Recommendation   Benefit
 Security baseline : To enhance the security and compliance of your
 Machine Learning Service, apply the   Azure security baseline for
 Machine Learning .
 The security baseline provides
 tailored guidance on crucial security
 aspects such as network security,
 identity management, data
 protection, and privileged access.
 For optimal security, use Microsoft
 Defender for Cloud to monitor these
 aspects.
 Managed virtual network isolation : Configure   managed virtual
 network isolation   for Machine Learning. When you enable
 Managed virtual network isolation
 enhances security by isolating your
 Integrity : Implement access controls that authenticate and authorize the Machine Learning
 workspace for external resources based on the least privilege principle.
 ＂
 Integrity : Implement use case segregation for Machine Learning workspaces by setting up
 workspaces based on specific use cases or projects. This approach adheres to the principle
 of least privilege by ensuring that workspaces are only accessible to individuals that
 require access to data and experimentation assets for the use case or project.
 ＂
 Integrity : Regulate access to foundational models. Ensure only approved registries have
 access to models in the model registry.
 ＂
 Integrity : Regulate access to approved container registries. Ensure Machine Learning
 compute can only access approved registries.
 ＂
 Integrity : Regulate the Python packages that can be run on Machine Learning compute.
 Regulating the Python packages ensures only trusted packages are run.
 ＂
 Integrity : Require code used for training in Machine Learning compute environments to
 be signed. Requiring code signing ensures that the code running is from a trusted source
 and hasn't been tampered with.
 ＂
 Confidentiality : Adhere to the principle of least privilege for role-based access control
 (RBAC) to the Machine Learning workspace and related resources, such as the workspace
 storage account, to ensure individuals have only the necessary permissions for their role,
 thereby minimizing potential security risks.
 ＂
 Integrity : Establish trust and verified access by implementing encryption for data at rest
 and data in transit.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 managed virtual network isolation, a managed virtual network is
 created for the workspace. Managed compute resources you
 create for the workspace automatically use this managed virtual
 network. If you can't implement managed virtual network
 isolation, then you must follow the   network topology
 recommendations   to separate compute into a dedicated subnet
 away from the rest of the resources in the solution, including the
 private endpoints for workspace resources.
 workspace from other networks,
 reducing the risk of unauthorized
 access. In a scenario in which a
 breach occurs in another network
 within your organization, the
 isolated network of your Machine
 Learning workspace remains
 unaffected, protecting your machine
 learning workloads.
 Machine Learning network isolation :   Configure a private
 endpoint   for your Machine Learning workspace and connect to
 the workspace over that private endpoint.
 Machine Learning network isolation
 enhances security by ensuring that
 access to your workspace is secure
 and controlled. With a private
 endpoint configured for your
 workspace, you can then limit access
 to your workspace to only occur
 over the private IP addresses.
 Allow only approved outbound access :   Configure the outbound
 mode   on the Machine Learning workspace managed outbound
 access to   Allow only approved outbound   to minimize the risk of
 data exfiltration. Configure private endpoints, service tags, or fully
 qualified domain names (FQDNs) for resources that you need to
 access.
 This configuration minimizes the risk
 of data exfiltration, improving data
 security. With this configuration
 enabled, a malicious actor who
 gains access to your system can’t
 send your data to an unapproved
 external destination.
 Virtual network isolation for dependent services : Configure
 dependent services, such as Storage, Key Vault, and Container
 Registry with private endpoints and disable public access.
 Network isolation bolsters security
 by restricting access to Azure
 platform as a service (PaaS)
 solutions to private IP addresses
 only.
 Managed identity :   Use managed identities for authentication
 between Machine Learning and other services.
 Managed identities improve security
 by eliminating the need to store
 credentials and manually manage
 and rotate service principals.
 Disable local authentication :   Disable local authentication   for
 Machine Learning compute clusters and instances.
 Disabling local authentication
 increases the security of your
 Machine Learning compute and
 provides centralized control and
 management of identities and
 resource credentials.
Recommendation   Benefit
 Disable the public SSH port : Ensure the public Secure Shell (SSH)
 port is closed on the Machine Learning compute cluster by setting
 remoteLoginPortPublicAccess   to   Disabled   . Apply a similar
 configuration if you use a different compute.
 Disabling SSH access helps prevent
 unauthorized individuals from
 gaining access and potentially
 causing harm to your system and
 protects you against brute force
 attacks.
 Don't provision public IP addresses for Machine Learning
 compute : Set   enableNodePublicIp   to   false   when provisioning
 Machine Learning compute clusters or compute instances. Apply a
 similar configuration if you use a different compute.
 Refrain from provisioning public IP
 addresses to enhance security by
 limiting the potential for
 unauthorized access to your
 compute instance or clusters.
 Get the latest operating system image :   Recreate compute
 instances to get the latest operating system image .
 Using the latest images ensures
 you're maintaining a consistent,
 stable, and secure environment,
 including ensuring you have the
 latest security patches.
 Strict Machine Learning workspace access controls : Use
 Microsoft Entra ID groups to manage workspace access   and
 adhere to the principle of least privilege for RBAC.
 Strict workspace access controls
 enhance security by ensuring that
 individuals have only the necessary
 permissions for their role. A data
 scientist, for instance, might have
 access to run experiments but not
 to modify security settings,
 minimizing potential security risks.
 Restrict model catalog deployments :   Restrict model deployments
 to specific registries .
 Restricting the deployments from
 the model catalog to specific
 registries ensures you only deploy
 models to approved registries. This
 approach helps regulate access to
 the open-source foundational
 models.
 Encrypt data at rest : Consider using   customer-managed keys with
 Machine Learning .
 Encrypting data at rest enhances
 data security by ensuring that
 sensitive data is encrypted by using
 keys directly managed by you. If you
 have a regulatory requirement to
 manage your own encryption keys,
 use this feature to comply with that
 requirement.
 Minimize the risk of data exfiltration :   Implement data exfiltration
 prevention . For example, create a service endpoint policy to filter
 Minimize the risk of data exfiltration
 by limiting inbound and outbound
 requirements.
Recommendation   Benefit
 egress virtual network traffic and permit data exfiltration only to
 specific Azure Storage accounts.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 Read the   Cost Optimization design principles   to understand the approaches to achieve those
 goals and the necessary tradeoffs in technical design choices related to training and deploying
 models in their environments.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments and fine tune the design so that the workload is aligned with the budget allocated
 for the workload. Your design should use the right Azure capabilities, monitor investments, and
 find opportunities to optimize over time.
 Cost Optimization
 Workload design checklist
 Usage optimization : Choose the appropriate resources to ensure that they align with your
 workload requirements. For example, choose between CPUs or GPUs, various SKUs, or low
 versus regular-priority VMs.
 ＂
 Usage optimization : Ensure compute resources that aren't being used are scaled down or
 shut down when idle to reduce waste.
 ＂
 Usage optimization : Apply policies and configure quotas to comply with the design's
 upper and lower limits.
 ＂
 Usage optimization : Test parallelizing training workloads to determine if training
 requirements can be met on lower cost SKUs.
 ＂
 Rate optimization : Purchase Azure Reserved Virtual Machine Instances if you have a good
 estimate of usage over the next one to three years.
 ＂
 Monitor and optimize : Monitor your resource usage such as CPU and GPU usage when
 training models. If the resources aren't being fully used, modify your code to better use
 resources or scale down to smaller or cheaper VM sizes.
 ＂
 Configuration recommendations
Recommendation   Benefit
 Optimize compute resources : Optimize your compute
 resources based on the requirements of your workload.
 Choose the SKU that best suits your workload:
 General Purpose – Balanced CPU to memory ratio, good
 for all purposes.
 Compute Optimized – High CPU to memory ratio, good
 for math-heavy computations.
 Memory Optimized – High memory to CPU, good for in-
 memory computations or database applications.
 M Series – Very large machines that have huge amounts
 of memory and CPU.
 GPU – Better for models with a high number of variables
 that can benefit from higher parallelism and specialized
 core instructions. Typical applications are deep learning,
 image or video processing, scientific simulations, data
 mining, and taking advantage of GPU development
 frameworks. Test with multiple families and document
 the results as your baseline. As your model and data
 evolve, the most adequate compute resource might
 change. Monitor execution times and reevaluate as
 needed.
 Selecting the right compute is critical as
 it directly impacts the cost of running
 your workload. Choosing a GPU or a
 high-performance SKU without proper
 usage can lead to wasteful spending,
 while choosing undersized compute can
 lead to prohibitively long training times
 and performance problems.
 Optimize compute scaling :   Configure your compute clusters
 for autoscaling   to ensure you only use what you need.
 For training clusters, set the minimum number of nodes to 0
 and configure the amount of time the node is idle to an
 appropriate time. For less iterative experimentation, reduce the
 time to save costs. For more iterative experimentation, use a
 higher time to prevent paying for scaling up or down after
 each change.
 Configure autoscaling for compute
 clusters to scale down when their usage
 is low.
 Set the minimum number of nodes to 0
 for training clusters to scale down to 0
 when not in use.
 Set training termination policies :   Set early termination
 policies   to limit the duration of training runs or terminate them
 early.
 Setting termination policies can help
 you save costs by stopping
 nonperforming runs early.
 Use low-priority virtual machines for batch workloads :
 Consider using   low-priority virtual machines for batch
 workloads   that aren't time-sensitive and in which interruptions
 are recoverable.
 Low-priority virtual machines enable a
 large amount of compute power to be
 used for a low cost. They take
 advantage of surplus capacity in Azure.
 Enable idle shutdown for compute instances : Enable   idle
 shutdown for compute instances   or   schedule a start and stop
 time   if usage time is known.
 By default, compute instances are
 available to you, accruing cost.
 Configuring compute instances to shut
 down when idle or configuring a
 ﾉ   Expand table
Recommendation   Benefit
 schedule for them saves cost when they
 aren't in use.
 Parallelize training workloads : Consider   parallelizing training
 workloads . Test running them with the help of the parallel
 components in Machine Learning.
 Parallel workloads can be run on
 multiple smaller instances, potentially
 yielding cost savings.
 Azure Reserved VM Instances : Purchase Azure Reserved VM
 Instances if you have a good estimate of usage over the next
 one to three years. Take advantage of reserved capacity
 options for services when you have good estimates of usage.
 Purchase Azure Reserved VM Instances
 to prepay for virtual machine usage and
 provide discounts with pay-as-you-go
 pricing. The discount is automatically
 applied for virtual machine usage that
 matches the reservation.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals towards the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Machine Learning.
 Operational Excellence
 Workload design checklist
 Development standards : Take advantage of Machine Learning model catalogs and
 registries to store, version, and share machine learning assets.
 ＂
 Automate for efficiency : Follow good   machine learning operations (MLOps)   practices.
 When possible, build end-to-end automated pipelines for data preparation, training, and
 scoring processes. In development, use scripts instead of notebooks for training models,
 as scripts are easier to integrate into automated pipelines.
 ＂
 Deploy with confidence : Implement infrastructure as code (IaC) for Machine Learning
 workspaces, compute clusters, compute instances, and other deployment environments.
 ＂
 Observability : Monitor the performance of your deployed models including data drift. ＂
 Observability : If your models are deployed to online endpoints,   enable Application
 Insights   to   monitor online endpoints and deployments . Monitor training infrastructure to
 ensure you're meeting your baseline requirements.
 ＂
Recommendation   Benefit
 Minimize Machine Learning workspace
 instances : Minimize the number of
 workspaces, when possible, to reduce
 maintenance.
 Limiting the number of workspaces reduces the maintenance
 effort and cost of operation. For requirements, such as
 security, you might need multiple separate workspaces.
 Minimize the number of workspaces when possible.
 Take advantage of model catalogs and
 registries : Take advantage of Machine
 Learning model catalogs and registries
 to store, version, and share machine
 learning assets.
 Use Machine Learning model catalogs
 to help you implement A/B testing and
 deployment of models.
 Use Machine Learning model registries to store and version
 your machine learning models to track changes and maintain
 lineage with the job and datasets used for training.
 With Machine Learning model catalogs, your data science
 teams can discover, evaluate, and fine tune pretrained
 foundational machine learning models.
 Storing versioned models in Machine Learning model
 registries supports deployment strategies such as A/B releases,
 canary releases, and rollbacks.
 Monitor model performance :   Monitor
 the performance of your deployed
 models , and   detect data drift on
 datasets .
 Monitoring deployed models ensures your models meet the
 performance requirements.
 Monitoring data drift helps you detect changes in the input
 data that can lead to a decline in your model’s performance.
 Managing data drift helps you ensure that your model
 provides accurate results over time.
 Monitor infrastructure : If your models
 are deployed to online endpoints,
 enable Application Insights   to   monitor
 online endpoints and deployments .
 Monitor training infrastructure to ensure
 you're meeting your baseline
 requirements.
 Ensure you're   collecting resource logs
 for Machine Learning.
 Monitoring endpoints gives you visibility into metrics such as
 request latency and requests per minute. You can compare
 your performance versus your baseline and use this
 information to make changes to compute resources
 accordingly. Monitoring metrics such as network bytes can
 alert you if you're approaching quota limits and prevent
 throttling.
 Likewise, monitoring your training environment provides you
 with the information to make changes to your training
 environment. Use that information to decide to scale in or out,
 scale up or down with different performant SKUs, or choose
 between CPUs or GPUs.
 Curate model training environments :
 Use curated environments optimized for
 Curated environments   are pre-created environments provided
 by Machine Learning that speed up deployment time and
 Simplicity : Use curated environments optimized for Machine Learning, when available. ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Machine Learning, when available.   reduce deployment and training latency. Using curated
 environments improves training and deployment success rates
 and avoids unnecessary image builds.
 Curated environments, such as   Azure Container for PyTorch ,
 can also be optimized for training large models on Machine
 Learning.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency   for
 defining a baseline based on key performance indicators for Machine Learning workloads.
 Performance Efficiency
 Workload design checklist
 Performance targets : Determine the acceptable training time and retrain frequency for
 your model. Setting a clear target for training time, along with testing, helps you
 determine the compute resources, CPU versus GPU, and CPU SKUs required to meet the
 training time goal.
 ＂
 Performance targets : Define the acceptable performance targets for your deployed
 models including response time, requests per second, error rate, and uptime. Performance
 targets act as a benchmark for your deployed model's efficiency. Targets can help you
 make CPU versus GPU determinations, CPU SKU choices, and scaling requirements.
 ＂
 Meet capacity requirements : Choose the right compute resources for model training. ＂
 Meet capacity requirements : Choose the right compute resources for model deployments. ＂
 Meet capacity requirements : Choose deployment environments with autoscaling
 capabilities to add and remove capacity as demand fluctuates.
 ＂
 Achieve and sustain performance : Continuously   monitor the performance of your
 deployed models , review results, and take appropriate actions.
 ＂
Recommendation   Benefit
 Select appropriate compute services for model
 training : Consider Machine Learning compute
 clusters over compute instances for model training
 if you require autoscaling.
 Optimize your compute resources based on the
 training requirements. First choose between CPUs
 and GPUs. Default to CPUs, but consider GPUs for
 workloads such as deep learning, image or video
 processing, or large amounts of data. Next, choose
 the image SKU that best suits your workload.
 Use testing to choose the compute option that
 optimizes cost against training time when
 determining your baseline.
 Selecting the right compute is critical as it directly
 impacts the training time. Choosing the right SKU
 and CPU versus GPU ensures your model training
 can meet your requirements and performance
 targets. Choosing a low-performance SKU that's
 overused can lead to prohibitively long training
 times and performance problems.
 Compute clusters provide the ability to improve
 performance by scaling out workloads that support
 horizontal scaling. This method provides flexibility
 for handling workloads with different demands and
 lets you add or remove machines as needed.
 Model deployment environment scaling : Use the
 deployment environment’s autoscale capabilities.
 For AKS deployment environments, use the cluster
 autoscaler to scale to meet demand. For online
 endpoints,   automatically scale via integration with
 the Azure Monitor autoscale feature .
 Autoscaling adjusts the number of instances of the
 deployed model to match demand.
 Monitor model performance :   Monitor the
 performance of your deployed models.
 Tracking the performance of models in production
 alerts you to potential problems such as data drift,
 prediction drift, data quality, and feature attribution
 drift.
 Monitoring data drift helps you detect changes in
 the input data that can lead to a decline in your
 model’s performance. Managing data drift helps
 you ensure that your model provides accurate
 results over time.
 Monitor infrastructure :   Monitor online endpoints
 and integrate with Monitor to track and monitor
 the appropriate metrics and logs. Enable
 Application Insights   when creating online
 Monitoring endpoints gives you visibility into
 metrics such as request latency and requests per
 minute. You can compare your performance versus
 your baseline and use this information to make
 Achieve and sustain performance : Continuously monitor the performance of your
 infrastructure of deployed models, review results, and take appropriate actions. Monitor
 training infrastructure to ensure you're meeting your requirements for training time.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 deployments.
 Monitor training infrastructure and review
 resource usage such as memory and CPU or GPU
 usage when training models to ensure you're
 meeting your baseline requirements.
 changes to compute resources accordingly.
 Monitoring metrics such as network bytes can alert
 you if you're approaching quota limits and prevent
 throttling.
 Likewise, monitoring your training environment
 provides you with the information to make changes
 to your training environment. Use that information
 to decide to scale in or out, scale up or down with
 different performant SKUs, or choose between CPUs
 or GPUs.
 Azure provides an extensive set of built-in policies related to Azure Machine Learning and its
 dependencies. Some of the preceding recommendations can be audited through Azure Policy.
 For example, you can check whether:
 Machine Learning workspaces disable public network access
 Machine Learning computes are deployed in virtual networks
 Machine Learning computes have local authentication methods disabled
 Machine Learning workspaces use private link connections
 Machine Learning workspaces are encrypted with customer-managed keys
 Machine Learning workspaces use user-assigned managed identities
 Machine Learning compute instances have idle shutdown configured
 Allowed registries are configured for specified Machine Learning computes
 Model deployments are restricted to specific registries
 Resource logs in Machine Learning workspaces are enabled
 For comprehensive governance, review the   Azure Policy built-in definitions for Azure Machine
 Learning   and other policies that might affect the security of the machine learning
 infrastructure.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Azure policies
 Azure Advisor recommendations
Use   Machine Learning   product documentation to build implementation expertise.
 Next steps
Architecture best practices for Azure
 NetApp Files
 Azure NetApp Files is an Azure-native, enterprise-class service that you can use to run file
 workloads in the cloud and store files. Use this fully managed, cloud-based service to:
 Choose service and performance levels.
 Manage data protection.
 Create Azure NetApp Files accounts.
 Create capacity pools.
 Create volumes.
 Create and manage file shares that have high performance, low latency, high availability,
 and scalability.
 Use the familiar protocols and tools that you use for on-premises enterprise applications. Azure
 NetApp Files supports Server Message Block (SMB), Network File System (NFS), and dual-
 protocol volumes. You can use Azure NetApp Files for file sharing, high-performance
 computing, home directories, and databases.
 This article assumes that as an architect, you reviewed the   file storage options   and chose Azure
 NetApp Files as the service for your workloads. The guidance in this article provides
 architectural recommendations that are mapped to the principles of the   Well-Architected
 Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resource:
 Azure NetApp Files
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the scalability and performance
 Reliability
 Workload design checklist
of your workloads. Extend the strategy to include more approaches as needed.
 Recommendation   Benefit
 Use   future-proof sizing   to appropriately determine your
 delegated subnet size.
 Appropriately size your subnet to ensure the
 long-term resiliency of your design and the
 scalability of your applications and workloads.
 Design your workload to align with business objectives and avoid unnecessary
 complexity or overhead.   Use a practiced and balanced approach to make decisions that
 reflect the needs of your workload. Your Azure NetApp Files deployment choices can affect
 other components. For example, the subnet size for your Azure NetApp Files deployment
 determines the number of available IP addresses. And your network features setting
 determines the available networks and features.
 ＂
 Identify user flows and system flows.   Understand customer needs and business
 requirements so that you can effectively plan for reliability and optimize security. To limit
 access to and from necessary networks, use the principle of least privilege when you
 assign permissions. To authorize access to Azure NetApp Files data, use features or
 services such as network security groups (NSGs), Microsoft Entra ID hybrid identities,
 Microsoft Entra Domain Services, Active Directory Domain Services (AD DS), and
 Lightweight Directory Access Protocol (LDAP). To restrict default access to Azure NetApp
 Files volumes, use features such as file locking.
 ＂
 Define reliability targets and recovery targets.   Visualize recovery targets and drive actions
 to achieve reliability goals and recoverability goals for your workload. To improve reliability
 and recovery, define these targets and develop an understanding of Azure NetApp Files
 solutions. Targets help optimize snapshots, high availability between availability zones,
 cross-zone and cross-region replication, and SMB continuous availability for supported
 applications.
 ＂
 Build redundancy.   Deploy your workload across availability zones and regions to build
 redundancy in the workload and supporting infrastructure. This approach ensures that you
 can quickly recover from failures. Active-passive deployments can handle production loads
 only in the primary region, but the deployment fails over to the secondary passive region
 when necessary.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Enable standard networking features   on your delegated
 subnet for enhanced resiliency and extra connectivity
 patterns.
 Select standard network features so you can
 have high IP limits and standard virtual
 network features, including extra connectivity
 patterns and NSGs and user-defined routes on
 delegated subnets.
 Use built-in Azure NetApp Files features to build
 redundancy and ensure the reliability of recovery
 targets.
 Use space-efficient   snapshots   for primary data
 protection of business-critical data and enhance
 recoverability with short recovery time objective (RTO)
 and recovery point objective (RPO).
 Add long term retention with   Azure NetApp Files
 backup .
 Use the   Azure NetApp Files availability zone volume
 placement feature   to deploy volumes in a specific
 availability zone so that they align with Azure compute
 and other services in the same zone.
 Use   cross-zone or cross-region replication   to design for
 local or remote disaster recovery. To protect your data
 from zonal or regional failures, use snapshot technology
 so you can replicate your Azure NetApp Files instances
 across specific Azure availability zones or regions.
 Snapshots add stability, scalability, and fast
 recoverability without affecting performance.
 They provide the foundation for other
 redundancy solutions, including backup, cross-
 region replication, and cross-zone replication.
 Azure availability zones are highly available,
 fault tolerant, and more scalable than
 traditional single or multiple datacenter
 infrastructures. To design resilient solutions,
 use Azure services that support availability
 zones.
 Cross-zone and cross-region replication
 minimizes data transfer, which reduces cost,
 and replicates only changed blocks across
 regions, which creates a low restore point
 objective.
 Ensure application resilience during service
 maintenance events, for example platform, service, or
 software upgrades. For more information, see   Address
 application disruptions .
 Some applications might require tuning to
 handle input/output pauses for up to 30-45
 seconds. To maintain application performance
 and continuity, familiarize yourself with the
 application's resiliency settings so you can
 handle storage service maintenance events.
 For SMB or dual-protocol workloads, enable   continuous
 availability for SMB   to ensure availability during
 maintenance events.
 If you create an SMB volume, continuous
 availability allows for SMB transparent failover
 for maintenance without interrupting the
 server applications storing their data on the
 volume. This feature is only available for
 certain workloads.
 Use the right performance tier, volume sizes, and
 quality of service (QoS) settings to ensure proper
 performance.
 For volumes that have automatic QoS settings, the
 Choose the correct performance tier to avoid
 unnecessary complexity and overhead and to
 help manage the total cost of ownership (TCO).
Recommendation   Benefit
 quota that's assigned to the volume and the selected
 service level determine the throughput limit. For
 volumes that have manual QoS settings, you can define
 the throughput limit individually. Understand how your
 workload's needs compare to Azure NetApp Files
 offerings. For more information, see   Performance
 considerations .
 Configure application filtering properly for your
 firewalls. To ensure that you use the correct
 configuration, see the following resources:
 -   Understand network-attached storage (NAS) protocols
 -   Guidelines for network planning
 -   Understand guidelines for AD DS site design and
 planning
 Configure application filtering correctly to
 prevent problems such as dropped
 connections when you attempt to search
 directories or create items. Windows Server
 Active Directory, LDAP, and SMB filtering
 commonly have these problems. Use
 application filtering to ensure seamless
 connectivity and efficient network operations.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design of your file storage configuration.
 Start your design strategy based on the   design review checklist for Security . Identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Security
 Workload design checklist
 Isolate, filter, and control network traffic across both ingress and egress flows.   Control
 network traffic to mitigate potential security events. You can filter traffic between Azure
 resources with an NSG. Or use user-defined routes on the Azure NetApp Files delegated
 subnet to limit traffic.
 ＂
 Implement strict, conditional, and auditable identity and access management.   Strict
 access to resources provides a frontline of defense. To protect your data resources, use
 custom role-based access control (RBAC) roles, protocol-based locking tools, and built-in
 storage policies.
 ＂
 Establish a security baseline   that aligns with compliance requirements, industry standards,
 and platform recommendations. Storage policies and key management can help you
 ＂
Recommendation   Benefit
 Implement access management. Use a custom
 RBAC role for Azure NetApp Files to limit access
 for operations. For more information, see   Azure
 custom roles .
 Review the list of   Azure NetApp Files resource
 provider operations .
 Restrict default access   to Azure NetApp Files
 volumes.
 Lock Azure subscriptions, resource groups, and
 Lock resources so that users don't accidentally create
 or delete new volumes. You can also prevent users
 from creating snapshots or backups.
 establish a baseline of security with industry-standard tools. Azure NetApp Files also
 supports many of the built-in security recommendations for NFS, SMB, and dual-protocol
 volumes.
 Use modern, industry-standard methods to encrypt data.   Ensure that your data remains
 secure. Azure NetApp Files provides solutions and features to ensure data security,
 including double encryption at rest. For Windows Server Active Directory users, Azure
 NetApp Files supports Advanced Encryption Standard (AES) encryption.
 ＂
 Develop a security strategy.   Azure NetApp Files supports NFS, SMB, and dual-protocol
 volumes. If you use dual-protocol volumes, understand the security needs of those
 volumes and determine which security style suits your workload's needs. If you need a
 Windows Server Active Directory connection for SMB, NFSv4.1 Kerberos, or LDAP lookups,
 you should align that security baseline to compliance requirements, industry standards,
 and platform recommendations. Azure NetApp Files uses standard CryptoMod to generate
 AES-256 encryption keys, which you can apply to your SMB server. To develop an
 appropriate security strategy, enable LDAP over TLS, encrypt SMB connections to the
 domain controller, assign administrator privileged users for SMB volumes, and ensure that
 you have a backup policy and security protocols.
 ＂
 Set appropriate access and ownership configurations.   Set user privileges and restricted
 roles to help mitigate mistakes and improper actions. To maintain security, set appropriate
 share-access permissions, ownership roles, and the ownership mode for shares, files, and
 folders. To achieve optimal security and mitigate mistakes, identify and understand the
 various access management solutions for NFS, SMB, and dual-protocol shares.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 resources   to protect them from accidental user
 deletions and modifications.
 Set appropriate protocol-specific access controls.
 Enable   access control lists (ACLs)   on NFSv4.1
 volumes if you create an NFSv4.1 or dual-protocol
 volume.
 Restrict mount path change permissions. For
 more information, see   Configure Unix permissions
 and change the ownership mode for NFS and
 dual-protocol volumes .
 For SMB or dual-protocol volumes, use ACLs and
 SMB to control mounting and access via SMB to
 the shares. For more information, see   Modify
 share-level ACLs with Microsoft Management
 Console   and   Manage SMB share ACLs .
 Use the New Technology File System (NTFS)
 security style with   SMB shares . For more
 information, see   Access control overview .
 ACLs provide granular file security in NFSv4.1 and
 SMB. With NTFS, you can use NTFS ACLs. Use ACLs
 to limit access to necessary users.
 Set appropriate share-access permissions,
 ownership, and the ownership mode for NFS
 shares. NFS uses an export policy to control
 volume access permissions via IP addresses. For
 more information, see the following resources:
 -   Understand NAS share permissions
 -   Configure an export policy for NFS or dual-
 protocol volumes
 -   Configure Unix permissions and change the
 ownership mode
 The owner and ownership mode dictates who
 owns and who can change the ownership of the
 volume.
 Set appropriate file access permissions for files
 and folders within NFS shares. For more
 information, see   Understand NAS file permissions
 and   Understand mode bits .
 Share-access permissions limit who can mount an
 NFS volume, the volume permissions, and who can
 change the volume owner. The file permissions
 control access to specific files and folders in a file
 system and are more granular than share
 permissions.
 Use a built-in or custom storage policy to restrict
 insecure volumes or snapshots. For more
 information, see   Azure Policy definitions .
 Restrict insecure volumes and use a policy to create
 snapshots to maintain the reliability and integrity of
 your applications.
Recommendation   Benefit
 Configure standard network features and an   NSG
 on the Azure NetApp Files delegated subnet to
 filter network traffic to or from the Azure NetApp
 Files endpoint.
 Consider limiting the routes and deploying user-
 defined routes on the Azure NetApp Files
 delegated subnet or network to allow only
 necessary traffic.
 An NSG and user-defined routes prevent unwanted
 or potentially malicious traffic from accessing Azure
 NetApp Files. User-defined routes help direct traffic
 only where you need it and to drop unnecessary
 traffic.
 Adopt an effective strategy for your account keys.
 To mitigate risk,   rotate the account keys
 periodically . To manage your own keys for
 volumes, use   customer-managed keys .
 For existing volumes with platform-managed keys,
 you could transition to customer-managed key by
 using built-in capabilities that do this migration
 with minimal operational disruption. For more
 information, see   Transition an Azure NetApp Files
 volume to customer-managed keys .
 Rotate account keys to help deter access from
 malicious actors. Use customer-managed keys if you
 have a security requirement or regulation for self-
 managed keys.
 Reduce the visibility of resources.
 If you configure a snapshot policy or take
 snapshots,   hide the snapshot path for NFSv3 and
 SMB volumes . By default, the snapshot directory
 path is hidden from NFSv4.1 clients.
 For NFSv4.1 and dual-protocol volumes,   disable
 the showmount functionality .
 For SMB, enable   access-based enumeration   and
 nonbrowsable SMB shares .
 Limit the visibility of resources to limit access. When
 you hide the snapshot path, you hide the directory
 path from NFSv3 and SMB clients, which adds an
 extra layer of protection. The directory remains
 accessible.
 The showmount functionality on NFS clients enables
 users to see exported file systems on an NFS server,
 but this feature can flag security probes as a
 vulnerability. You must enable the showmount
 functionality on some applications.
 In SMB deployments, access-based enumeration
 creates a perimeter on your data, which prevents
 unnecessary access to the share. Nonbrowsable SMB
 shares prevent the Windows client from browsing
 the SMB share. The share doesn't show up in the
 Windows file browser or in the list of shares when
 you run the   net view \\server /all   command.
 Enable file access logs for Azure NetApp Files
 volumes (SMB, NFSv4.1, dual-protocol) and export
 them to centralized monitoring. Scope to
 business-critical volumes and apply retention and
 filtering policies.
 File-level telemetry (user, operation, path,
 timestamp) provides auditable evidence for
 compliance, detects anomalous activity (sudden
 enumeration, mass reads/deletes, privilege misuse),
 and validates least-privilege configurations.
 Centralizing logs accelerates incident investigation
Recommendation   Benefit
 and threat detection. Scoping collection and setting
 explicit retention avoids unnecessary storage cost.
 Decide which   security style   to implement if you
 have dual-protocol volumes. SMB and NFS use
 different permission models for user access and
 group access. With dual-protocol volumes,
 configure Azure NetApp Files to use either the
 UNIX or the NTFS security style. Only one security
 style can be active.
 Understand the needs of your dual-protocol
 workloads to help optimize security.
 Use double encryption for sensitive data at rest.
 By default, Azure NetApp Files encrypts data at
 rest. To configure   double encryption , set the
 encryption type to   double   when you create a
 capacity pool.
 Double encryption encrypts data at the hardware
 level (encrypted SSD drives) and at the software
 layer that's on the volume level.
 Enable AES encryption if you establish a
 connection to a Windows Server Active Directory
 server. This option enables AES encryption
 authentication support for the admin account of
 the Windows Server Active Directory connection.
 For more information, see   Create and manage
 Windows Server Active Directory connections .
 AES encryption is a native and industry-standard
 platform encryption method that helps protect your
 data.
 Enable LDAP over TLS if you establish a
 connection to a Windows Server Active Directory
 server and you use LDAP. For more information,
 including restrictions about when you can use
 LDAP, see the following resources:
 -   LDAP encryption
 -   Create and manage Windows Server Active
 Directory connections
 -   Configure AD DS LDAP over TLS
 LDAP over TLS secures communication between an
 Azure NetApp Files volume and the Windows Server
 Active Directory LDAP server.
 Encrypt SMB connections to the domain
 controller. For more information, see   Create and
 manage Windows Server Active Directory
 connections .
 Encrypted domain controller connections only use
 the SMB3 protocol.
 Determine and configure backup policy users,
 security privilege users, and administrators. If you
 establish a connection to a Windows Server Active
 Directory server, add the backup policy users,
 security privilege users, and administrators. For
 more information, see   Create and manage
 Windows Server Active Directory connections .
 This option grants extra security privileges to AD DS
 domain users or groups.
Recommendation   Benefit
 Enable NFSv4.1 Kerberos   for NFSv4.1 and dual-
 protocol volumes.
 Depending on your encryption level, Kerberos offers
 initial authentication, integrity checking, and privacy
 via a Kerberos ticket exchange. For more
 information, see   Understand data-in-transit
 encryption .
 Enable SMB3 protocol encryption for in-flight
 SMB3 data. For more information, see the
 following resources:
 -   SMB shares
 -   Understand data-in-transit encryption
 -   SMB encryption
 SMB clients that don't use SMB3 encryption can't
 access a volume that has this setting enabled. Data
 at rest is encrypted regardless of this setting.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Azure NetApp
 Files and its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Cost optimization
 Workload design checklist
 Optimize component costs.   Determine the specifics of your storage account and design
 your Azure NetApp Files capacity pools accordingly to optimize costs and lower your TCO.
 To improve performance and prevent unnecessary costs, appropriately size your capacity
 pools to your needs and consolidate volumes that are in larger capacity pools with the
 appropriate QoS settings and performance tier. Use the Azure NetApp Files cool access
 feature to tier infrequently accessed data to lower-cost Azure storage.
 ＂
 Optimize data costs.   Use the Azure NetApp Files cool access feature to tier infrequently
 accessed data to lower-cost Azure storage. Azure NetApp Files offers a   storage with cool
 access cost savings estimator   to help estimate potential cost savings.
 ＂
Consider the following recommendations to optimize cost when you configure your Azure
 NetApp Files account.
 Recommendation   Benefit
 Use the right performance tier, volume sizes, and   QoS
 settings   to improve performance and prevent unnecessary
 costs. For volumes that have manual QoS settings, you can
 define the throughput limit individually. To plan for
 performance in Azure NetApp Files, understand
 performance tiers and QoS settings.
 The quota that's assigned to the volume
 and the selected service level determine the
 throughput limit for a volume that has
 automatic QoS settings. Ensure that you use
 the appropriate performance tier and QoS
 settings to help maintain performance.
 Use   Azure NetApp Files storage with cool access   to
 transparently tier infrequently accessed data to lower-cost
 Cool storage uses a lower-cost storage tier,
 which reduces the cost of storage. The
 Align usage to billing increments.   Use Azure NetApp Files   reservations   to significantly
 reduce your capacity costs for storing data in your Azure NetApp Files volumes. Azure
 NetApp Files reservations offer a discount on capacity for storage costs when you commit
 to a reservation for one or three years.
 ＂
 Optimize environment costs.   Production workloads require proper data protection and
 disaster recovery. Azure NetApp Files offers several built-in options, including snapshots
 that provide space-optimized restore points, backups that efficiently protect data on
 lower-cost Azure storage tiers, and cross-region and cross-zone replication. To help
 optimize the cost of your deployment and ensure disaster preparedness, understand how
 each option suits your workload.
 ＂
 Understand and calculate pricing.   Understand your business needs so that you
 understand pricing. Azure NetApp Files offers several tools, including the   Azure NetApp
 Files performance calculator   , to help you accurately estimate pricing.
 ＂
 Optimize scalability costs.   Use Azure NetApp Files to meet your shifting business needs
 and respond to changes in workloads. For example, you might move volumes to improve
 performance and lower costs. You can use dynamic volume sizing to efficiently scale your
 Azure NetApp Files volumes to meet performance and capacity requirements on demand.
 ＂
 Use partner solutions to optimize costs.   Azure NetApp Files integrates with products like
 Azure VMware Solution and Microsoft SQL Server and is optimized for Oracle and SAP
 workloads. Understand Azure NetApp Files features and benefits to optimize your
 deployments and reduce the TCO. For example, you can use Azure NetApp Files data
 stores to increase storage capacity in Azure VMware Solution without using extra Azure
 VMware Solution nodes. You can also use the   TCO estimator   to calculate estimated costs
 for Azure VMware Solution and Azure NetApp Files.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Azure storage. Configure a coolness period to have
 infrequently accessed data blocks be transparently moved
 from Azure NetApp Files to an Azure storage account and
 recalled upon access.
 transition to the cool tier is seamless for
 users and applications.
 Use Azure NetApp Files   reservations   to save money on the
 storage cost for Azure NetApp Files with reservations.
 Azure reservations can significantly reduce
 your capacity costs for storing data in your
 Azure NetApp Files volumes. How much
 you save depends on the total capacity you
 choose to reserve and your chosen   service
 level .
 Leverage the compounding benefits of Azure NetApp Files
 storage with cool access, space-efficient snapshots, and
 reserved capacity to reduce the effective price of Azure
 NetApp Files.
 These three features can work together or
 independently to significantly reduce the
 effective price of Azure NetApp Files.
 Effective pricing reflects the actual cost you
 pay for storage after applying built-in
 efficiencies and discounts. These savings
 directly reduce the cost per GiB per month,
 enabling you to manage your storage
 expenses more effectively.
 Size capacity pools   appropriately without introducing
 unnecessary overhead or free space. You don't need to
 maintain free space in a capacity pool. Only increase
 capacity pool sizes when you need to increase a volume's
 size or create a new volume. Reduce capacity pool sizes
 when you delete volumes or reduce a volume size.
 Appropriately size capacity pools to ensure
 that you only pay for the storage that you
 need.
 Consolidate as many volumes as possible within a few
 large capacity pools to share resources. Take advantage of
 manual QoS to rightsize performance and capacity. Use
 Azure NetApp Files to share a single capacity pool between
 multiple volumes from disparate workloads. Set capacity
 pools to manual QoS so that you can configure each
 volume with a custom size and throughput. For more
 information, see   Throughput limit examples of volumes in
 a manual QoS capacity pool .
 Combine as many volumes as possible
 within the same capacity pool to optimize
 resources and costs.
 Use   native snapshots   to create space-optimized restore
 points.
 Use Azure NetApp Files snapshots to create
 space-efficient and cost-efficient restore
 points.
 Use Azure NetApp Files backup to efficiently protect data
 on low-cost Azure storage. Azure NetApp Files supports a
 fully managed backup solution   for long-term recovery,
 archives, and compliance.
 Backups are incremental and fully managed
 to reduce the TCO.
Recommendation   Benefit
 Take advantage of   cross-region   or   cross-zone   replication
 as a cost-optimized disaster recovery solution.
 Azure NetApp Files provides a fully
 managed and cost-optimized disaster
 recovery solution that has efficient
 replication technology. You can replicate
 data between zones or regions, without
 needing to stand up infrastructure.
 Implement dynamic volume shaping to provide on-
 demand performance and capacity only when needed. For
 a comparison of static volume shaping and dynamic
 volume shaping cost models, see   Cost models . To
 determine whether Azure NetApp Files data stores can
 reduce your TCO when you use them with Azure VMware
 Solution, use the   Azure NetApp Files for Azure VMware
 Solution TCO estimator   .
 Dynamic volume shaping provides
 nondisruptive volume resizing and service-
 level changes to meet changing
 performance requirements in real time.
 Ensure that you only pay for performance
 and capacity when you need it.
 Use Azure NetApp Files data stores   when you deploy
 Azure VMware Solution.
 Use Azure VMware Solution so that you can
 add Azure NetApp Files volumes to the
 data store capacity, which expands the
 capacity beyond what the virtual storage
 area network (vSAN) provides. You can
 increase storage capacity without extra
 Azure VMware Solution nodes.
 Use Azure NetApp Files to deploy small virtual machines
 (VMs) and take advantage of high network throughput
 limits when you deploy SQL Server. You can use Azure
 NetApp Files volumes as an SMB share to host SQL Server
 databases. For more information, see   Benefits of using
 Azure NetApp Files for SQL Server deployments .
 Azure VMs typically have a higher network
 throughput versus disk throughput. With
 Azure NetApp Files, you can use small
 Azure VM sizes, which reduce the TCO.
 Use Azure NetApp Files to deploy small VMs and take
 advantage of high network throughput limits when you
 deploy SAP workloads. This approach reduces the TCO. For
 more information, see   SAP on Azure NetApp Files sizing
 best practices   .
 Use Azure NetApp Files volumes with
 various SAP workloads. Azure VMs typically
 have a higher network throughput versus
 disk throughput. With Azure NetApp Files,
 you can use small Azure VM sizes, which
 reduce the TCO.
 Use Azure NetApp Files to deploy small VMs and take
 advantage of higher network throughput limits when you
 deploy Oracle database workloads. This approach reduces
 the TCO. For more information, see   Run demanding Oracle
 workloads in Azure   .
 Use Azure NetApp Files volumes with
 various Oracle database workloads. Azure
 VMs typically have a higher network
 throughput versus disk throughput. With
 Azure NetApp Files, you can use small
 Azure VM sizes, which reduce the TCO.
 Use Azure NetApp Files when you   deploy Siemens
 Teamcenter product lifecycle management (PLM) software .
 This approach reduces the TCO.
 Deploy Azure NetApp Files as a storage
 solution for Siemens Teamcenter PLM. You
Recommendation   Benefit
 can use several cost optimization features
 to lower the TCO.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to your file storage
 configuration.
 Operational excellence
 Workload design checklist
 Develop the proper architecture and design for your workloads   to optimize performance
 and security. Understand LDAP, application filtering, and the Windows Server Active
 Directory connector to successfully deploy Azure NetApp Files. To ensure that you protect
 your data, understand other features such as snapshots.
 ＂
 Deploy with confidence.   Understand and manage limits to help optimize your
 architecture for Azure NetApp Files. Solutions such as Azure Resource Manager templates
 (ARM templates) can help you automate your deployment. And you can use test
 environments that you clone from existing workloads to do dry runs that use real data and
 scenarios. Use Azure NetApp Files built-in tools to increase your confidence in your
 deployment.
 ＂
 Monitor your routine operations   to help optimize performance and better understand
 various workloads. Azure NetApp Files provides performance and capacity management
 tools, Azure-native monitoring features, and tools to manage your regional quotas and
 resource limits. Regularly test your production environment to adjust performance targets
 and optimize performance. Use snapshot-based cloning and other features in Azure
 NetApp Files to simulate your production workloads and environments and optimize your
 performance.
 ＂
 Configuration recommendations
Consider the following recommendations to optimize operational excellence when you
 configure your Azure NetApp Files account.
 Recommendation   Benefit
 Understand the   Windows Server Active
 Directory connector, its options, and
 what the options do . Solution
 architectures that use Azure NetApp Files
 volumes require proper AD DS design
 and planning.
 Azure NetApp Files features such as SMB volumes, dual-
 protocol volumes, and NFSv4.1 Kerberos volumes integrate
 with AD DS. Understand AD DS deployment to help optimize
 your Azure NetApp Files experience.
 Understand   LDAP . LDAP provides a
 general-purpose, network-based
 directory service that you can use across
 diverse platforms to locate network
 objects.
 LDAP is robust, scalable, and secure. You can use LDAP to
 contain millions of user objects and group objects. With
 Windows Server Active Directory, you can use multiple servers
 to replicate across multiple sites to improve performance and
 resiliency. The only LDAP server that Azure NetApp Files
 supports is Windows Server Active Directory. It supports both
 AD DS and Microsoft Entra Domain Services.
 Use   native monitoring features   to
 monitor the performance and health of
 application volumes, file shares, and
 databases.
 Use monitoring features to set up alerts and notifications for
 critical events such as file system capacity and performance
 problems. Use alerts to take corrective actions proactively.
 Manage performance . Azure NetApp
 Files offers nondisruptive on-
 demand   capacity scaling   and   service-level
 changes .
 Use these features to scale up or scale down quickly when
 applications, file shares, and databases require adjustments.
 To help manage the performance and availability of your
 application, combine these capabilities with volume resizing
 or manual QoS settings.
 Use Azure NetApp Files   storage with cool
 access   to transparently tier infrequently
 accessed data blocks to lower-cost Azure
 storage.
 By configuring cool access and moving inactive data from
 Azure NetApp Files storage to an Azure storage account, you
 can optimize costs while maintaining accessibility and
 performance for active data. Azure NetApp Files storage with
 cool access offers significant benefits by seamlessly tiering
 infrequently accessed data blocks to lower-cost Azure
 storage. This feature is particularly advantageous for
 managing cold data, which is often unstructured and can
 account for over 60% of total storage capacity in many
 environments. By integrating cool access directly within the
 service, it eliminates the need for additional tools, making it
 easier to optimize costs. This approach is ideal for inactive
 data, large volumes of unstructured data, snapshot data,
 sequential read operations, and metadata-intensive
 workloads like chip design, version control systems, and
 home directories.
 ﾉ   Expand table
Recommendation   Benefit
 Use advanced   snapshot   data-protection
 and data-management capabilities.
 These features provide the foundation
 for data-protection solutions, including
 single-file restores, volume restores,
 clones, cross-region replication, and
 long-term retention.
 Azure NetApp Files snapshot technology provides stability,
 scalability, and fast recoverability without affecting
 performance.
 Automate infrastructure deployments.
 Use   ARM templates   to define and deploy
 the resources that support your
 application, such as file shares, storage
 accounts, VMs, and databases. Also
 consider using infrastructure as code via
 Terraform   to configure and deploy cloud
 infrastructure. For more information, see
 Deploy Azure NetApp Files by using
 Terraform   and   Terraform Azure
 Resource Manager and Azure NetApp
 Files account integration   .
 Use Azure NetApp Files to automate the deployment of your
 application infrastructure, file shares, and databases, which
 improves the deployment's efficiency and supports a lift-and-
 shift approach.
 Test deployments. Use   cloning via
 snapshot restore   to quickly create a new
 volume for testing.
 Azure NetApp Files provides a reliable and scalable platform
 to deploy your application code, files, and databases. Use
 cloning to ensure that your application remains up to date
 and stable and to test new releases or upgrades easily.
 Test environments. You can use Azure
 NetApp Files to create and manage test
 environments quickly. Use snapshot
 restore to   clone your production data to
 a new volume .
 Test activities remain separate from production environments.
 Do testing to add guardrails. For example, you can ensure the
 effectiveness of a disaster recovery solution. Use test
 environments to test new releases or upgrades in a
 nondisruptive manner. Combine test environments with
 cross-zone or cross-region replication for further
 optimization. You can repurpose data that you typically
 replicate for disaster recovery only.
 Use   short-term clones   for rapid, space-
 efficient testing and development
 workflows. Short-term clones provide
 temporary volume copies with automatic
 cleanup capabilities, reducing storage
 costs and administrative overhead for
 temporary data copies.
 Short-term clones enable better development and testing
 workflows by providing production-like data without
 requiring significant storage resources. Automatic lifecycle
 management reduces administrative overhead while ensuring
 teams have access to fresh data for testing scenarios without
 impacting production systems.
 Manage your regional quotas and
 resource limits . Review those levels
 regularly as your workload evolves. To
 increase your regional quota,   request a
 regional capacity quota increase . To
 Quotas affect cost and performance. Plan the amount of
 resources that your workload requires. Review that level
 regularly as the workload evolve. Understand these
 requirements to maintain performance and capacity as needs
 change.
Recommendation   Benefit
 increase resource limits,   request a limit
 increase .
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for Azure NetApp Files.
 Performance efficiency
 Workload design checklist
 Define performance targets.   Understand the demands of your workload and assign
 numerical values to your performance targets. Azure NetApp Files offers tools and
 resources to quantify these demands, including calculators and formulas to convert
 throughput to input/output operations per second (IOPS). You should also understand
 how Azure NetApp Files service levels and performance tiers affect your deployment and
 meet the needs of your workload.
 ＂
 Conduct capacity planning.   Understand the capacity requirements of your datasets so
 that you can plan for and optimize performance. Before you deploy your application,
 understand the nature of your workload and understand the   resource limits of Azure
 NetApp Files . Ensure that Azure NetApp Files capabilities can handle your specific needs to
 effectively plan for your performance requirements. Make configuration choices that meet
 your performance and capacity needs.
 ＂
 Select the right service.   When you define the needs of your Azure NetApp Files
 deployment, understand the different performance, capacity, data protection, and disaster
 recovery requirements. Based on your requirements, calibrate Azure NetApp Files to meet
 your specific throughput and general performance needs. In some cases, you can reduce
 storage costs.
 ＂
 Continually optimize performance.   Monitor your volume performance to understand the
 shifting demands of your production workloads. Use these monitoring insights to optimize
 and tune your performance.
 ＂
Recommendation   Benefit
 Review and understand the Azure
 NetApp Files   service levels , which
 provide performance ceilings for Azure
 NetApp Files volumes.
 When performance needs for a workload change, you can
 dynamically and seamlessly change the service levels of the
 volume to reduce cost.
 Understand   resource limits   of Azure
 NetApp Files.
 Understand the resource limits of Azure NetApp Files to reduce
 the risk of overprovisioning or overtaxing your volume.
 Understand the   nature of your
 workload . Convert throughput to IOPS
 so that you can get insights into
 performance. For more information,
 see   Performance benchmark test
 recommendations .
 Use the   Azure NetApp Files
 performance calculator   to
 understand how your needs match
 with Azure NetApp Files.
 Understand the IOPS, throughput, and latency requirements of
 your workload to determine what service level and volume
 capacity you require.
 Use the Azure NetApp Files performance calculator to choose
 the correct capacity and service level so that you can size your
 volume to maximize your performance and cost efficiency.
 Understand the   capacity requirements
 of the dataset, and determine the
 appropriate   QoS type .
 Volume quotas and QoS settings affect performance and
 volume capacity. If you have a small dataset but high
 performance requirements, you can use manual QoS to
 overprovision the volume's performance.
 Understand the difference between
 regular volumes   and   large volumes   and
 the difference between   regular volume
 performance   and   large volume
 performance .
 Large volumes can provide more capacity and performance but
 come with minimum requirements that might not fit your
 workload. In the right context, large volumes can streamline
 your operation.
 Configure your capacity pool   for your
 workload's capacity, throughput, and
 QoS policy.
 Azure NetApp Files volumes use automatic QoS policies by
 default and are tied to the volume capacity. You can use
 manual QoS to configure the capacity pool and provide high
 performance for volumes. Manual QoS uses the capacity pool
 size for its performance levels. Understand how capacity pools
 work so that you can tune Azure NetApp Files to deliver the
 optimal performance for your business needs.
 Optimize and tune Azure NetApp Files
 performance . Review the   performance
 FAQ for Azure NetApp Files .
 Optimize performance through network and VM configurations.
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Consider   data protection and disaster
 recovery options .
 Data protection and disaster recovery can promote consistent
 performance because they provide a secondary site that can
 properly accommodate your workload's performance needs if
 outages occur.
 Monitor your   Azure NetApp Files
 volume performance .
 Monitor the performance of your Azure NetApp Files volumes
 to get insights into your workload's performance. Determine
 whether you need to adjust service levels or QoS policies for
 greater or lower performance.
 Azure provides an extensive set of built-in policies related to Azure NetApp Files. Some of the
 preceding recommendations can be audited through Azure policies. Consider the following
 policies that are related to security:
 Azure NetApp Files SMB volumes should use SMB3 encryption
 Azure NetApp Files NFSv4.1 volumes should use Kerberos data encryption
 Azure NetApp Files NFSv4.1 volumes should use Kerberos data integrity or data privacy
 Azure NetApp Files volumes shouldn't use the NFSv3 protocol type
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Foundational architecture that demonstrates the key recommendations:   Moodle deployment
 with Azure NetApp Files .
 Azure NetApp Files documentation
 Storage hierarchy of Azure NetApp Files
 Solution architectures that use Azure NetApp Files
 Azure policies
 Azure Advisor recommendations
 Example architecture
 Next steps
Last updated on   09/13/2025

---
## 🔗 Related Context Links

* **Pillars**: [Reliability](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/reliability.md) | [Security](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/security.md) | [Performance Efficiency](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/performance_efficiency.md)
* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
