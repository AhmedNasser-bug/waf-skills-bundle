---
title: "Architecture best practices for Azure"
date: "02/02/2026"
source_range: "L44003-L45608"
---

# Architecture best practices for Azure

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L44003-L45608)

Architecture best practices for Azure
 Virtual Network
 08/17/2025
 Azure Virtual Network is a fundamental building block for establishing a private network on
 Azure. You can use it to enable communication between Azure resources and provide internet
 connectivity. Virtual Network also integrates with on-premises systems. It includes built-in
 filtering capabilities to ensure that only expected, allowed, and safe traffic reaches the
 components within the network boundaries.
 This article assumes that as an architect, you'are familiar with the networking constructs on
 Azure. The guidance is focused on architectural recommendations that are mapped to the
 principles of the   Well-Architected Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resources:
 Virtual Network and its subnets
 Network interface cards (NICs)
 Private endpoints
 Network security groups (NSGs)
 IP addresses and IP address allocations
 Route tables
 Network managers
There are other services associated with Virtual Network, such as load balancers. Those services
 are covered in their respective guides.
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
 Set your reliability targets . Virtual Network and most of its subservices don't have
 Microsoft-backed service-level agreement (SLA) guarantees. However, specific services like
 load balancers, NICs, and public IP addresses do have SLAs. You should have a good
 understanding of the coverage provided around the published percentile by Azure. Keep
 in mind that your central IT services organization typically owns the virtual network and
 central services. Make sure that your objective calculations include this dependency.
 ＂
 Mitigate points of failure . Do failure mode analysis and identify single points of failure in
 network connections.
 The following examples show single points of failure in network connections:
 Failure   Mitigation
 Public IP address failure in a single
 availability zone.
 Deploy IP address resources across zones or use a
 secondary IP address with a load balancer.
 Network virtual appliance (NVA) failure
 in a single zone.
 Deploy a secondary NVA in another zone and use a load
 balancer to direct traffic to the NVA.
 Latency in workloads that are spread
 across regions or zones, which lowers
 throughput and causes time-outs.
 Co-locate resources in one region or zone. Redesign the
 architecture to use reliability patterns, such as deployment
 stamps with load balancers, so that each stamp can
 handle the load and work together with nearby resources.
 ＂
 ﾉ   Expand table
Failure   Mitigation
 Single-region workload failure with a
 cold failover site.
 Pre-configure network settings in the failover region. This
 approach ensures that no IP addresses overlap.
 Single-region application failure in a
 virtual network that communicates with
 a database via Azure Private Link by
 using a cold failover site.
 Replicate connections in the secondary region and peer
 virtual networks for communication.
 Overprovision IP address spaces . To help ensure reliable scaling, a common strategy is to
 overprovision capacity to prevent IP-address exhaustion. However, this approach has a
 trade-off between reliability and operational efficiency. Subnets should only use a portion
 of the virtual network's address space. The goal should be to have only enough extra
 address space in your virtual network and subnets to balance reliability with operational
 efficiency.
 ＂
 Be aware of the networking limits . Azure imposes limits on the number of resources that
 you can deploy. While most Azure networking limits are set to their maximum values, you
 can increase some limits. For more information, see   Azure Resource Manager networking
 limits .
 ＂
 Create network diagrams that focus on user flows . These diagrams can help you visualize
 network segmentation, identify potential points of failure, and pinpoint key transitions like
 internet ingress and egress points. They're also important tools for audits and incident
 response.
 Highlight high-priority traffic flows between the user and workload resources. For
 example, if you prioritize Azure ExpressRoute for enterprise network flows or secure user
 requests in a perimeter network design, you can gain insights into capacity planning for
 firewalls and other services.
 ＂
 Add redundancy . Consider deploying NAT gateways and virtual networks across multiple
 regions if needed. Ensure that public IP addresses and other availability zone-aware
 services have zone redundancy enabled, and make shared resources like firewalls region
 redundant.
 For more information, see   Virtual Network business continuity .
 ＂
 Avoid complexity . Pay close attention to virtual networks, subnets, IP addresses, routes,
 application security groups (ASGs), and tags. Simple configurations decrease the likelihood
 of misconfigurations and error. Misconfigurations and errors contribute to reliability
 problems and add to operational and maintenance costs. Some examples of simplification
 include:
 ＂
Recommendation   Benefit
 Size virtual networks and subnets according to your scaling
 strategy. Choose fewer, larger virtual networks to
 accommodate redundancy as a mitigation strategy for
 failures.
 Ensure that there isn't overlapping address space with
 other virtual networks that you need to communicate with,
 and plan the address space in advance.
 For more information, see   Create, change, or delete a
 virtual network .
 By overprovisioning, you can ensure that
 the network scales efficiently without
 experiencing address-space limitations.
 Plan the address space in advance to help
 prevent conflicts and ensure a smooth,
 scalable network architecture.
 Use the   Standard IP SKU   for better reliability support
 through availability zones. By default, public IP addresses
 are deployed across multiple zones unless restricted to one
 zone.
 This SKU helps ensure that communication
 within a public IP address remains
 operational during zonal failures.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design of virtual network.
 Use private DNS when possible and minimize the number of DNS zones.
 Simplify routing configurations. Consider routing all traffic through the firewall, if it's
 used in the architecture.
 Test the resiliency of the network . Use Azure Chaos Studio to simulate network
 connectivity disruptions. This approach ensures that your workloads remain redundant and
 helps you assesses the effect of potential failures.
 ＂
 Monitor network traffic for reliability effects . Traffic flow monitoring is a crucial operation
 for reliability. For example, you want to identify high-volume communicators in your
 network to determine whether they can cause disruptions. Azure provides flow logging
 capabilities. For more information, see   Operational Excellence .
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Security
Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture.
 Recommendation   Benefit
 Use Virtual Network encryption .   By enforcing encrypted traffic, you can
 protect data in transit between Azure Virtual
 Machines and Azure Virtual Machine Scale
 Sets within the same virtual network. It also
 encrypts traffic between regionally and
 globally peered virtual networks.
 Enable Virtual Network Verifier   in Azure Virtual Network
 Manager.
 Make sure that the Azure resources within
 the network are reachable and not blocked
 Workload design checklist
 Establish a security baseline . Review the   security baseline for Virtual Network   and
 incorporate applicable measures in your baseline.
 ＂
 Keep your network perimeter up to date . Security settings, such as NSGs, ASGs, and IP
 address ranges must be updated regularly. Outdated rules might not align with current
 network architecture or traffic patterns. This security gap can leave your network exposed
 to potential attacks by lowering restrictions on ingress and egress traffic.
 ＂
 Use segmentation to enhance security . Use NSGs as L4 firewalls at the subnet level. Route
 all external traffic through an network virtual appliance, such as a firewall, by using user-
 defined routes for monitoring and management. Use fully qualified domain names (FQDN)
 to filter internet access.
 Secure platform as a service connectivity with private endpoints while blocking outbound
 connections.
 ＂
 Apply the principle of least privilege . Configure role-based access control (RBAC) with a
 no-access mindset for network-related roles. Make sure that users are only able to modify
 settings as required by their job function.
 ＂
 Limit public IP addresses . Use shared public IP addresses from services like Azure Front
 Door for better security and initial request checks. Managing a dedicated public IP address
 requires you to oversee its security, including port management and request validation.
 When possible, use private connectivity.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Use this feature in your preproduction environment to test
 connectivity between resources. This feature isn't
 recommended in production.
 by policies.
 Enable   Azure DDoS Protection   for the virtual network.
 Alternatively, you can protect individual public IP
 addresses through   Azure DDoS IP Protection .
 Review the security features   provided in DDoS IP
 Protection and DDoS Network Protection and choose one
 that fits your requirements. For example, the DDoS
 Network Protection tier provides support from the Rapid
 Response Team when attacks occur. The DDoS IP
 Protection tier doesn't provide this support.
 You're able to safeguard against distributed
 denial-of-service attacks.
 Safeguard segments within a virtual network by using
 NSGs .
 When possible, use ASGs to define the rules.
 Traffic that enters and leaves the network
 can be filtered based on IP address and port
 ranges.
 ASGs simplify management by abstracting
 the underlying IP address ranges.
 Use   private endpoints   to access Azure services over a
 private IP address within the virtual network.
 Another way to implement private networking is through
 service endpoints . These endpoints route traffic to a
 service over the Azure network backbone. If available for
 the service, choose private endpoints over service
 endpoints.
 Private endpoints remove the need for
 public IP addresses, which reduces the
 attack surface.
 Consider the use of   Network Security Perimeter   for logical
 isolation of PaaS services that exist outside virtual network
 boundaries.
 Group related PaaS services under unified access policies
 without requiring individual private endpoints for each
 service.
 Provides simplified management for
 complex multi-service scenarios while
 maintaining security. Enables hybrid
 connectivity and consistent access policies
 across related PaaS services.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 Cost Optimization
The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to your
 networking environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Workload design checklist
 Optimize high-volume data transfers between endpoints . Use virtual network peering to
 efficiently move data between virtual networks. Even though peering has inbound and
 outbound costs, this approach can be cost-effective because it reduces bandwidth
 consumption and network performance problems. Avoid routing through a hub to
 minimize inefficiencies and costs.
 To optimize data transfer between regions, it's important to consider both the frequency
 and the method of transfer. For example, when you deal with backups, the location where
 you save your backups can significantly affect costs. Storing backup data in a different
 region incurs bandwidth. To mitigate these costs, ensure that data is compressed before
 you transfer it across regions. You can further optimize costs and efficiency by adjusting
 the frequency of data transfers.
 ＂
 Include networking components in your cost model . Account for hidden costs when you
 create or adjust your budget. For example, in multiregion architectures, it costs extra to
 transfer data between regions.
 Azure cost reports might not include the expenses that are associated with non-Microsoft
 NVAs, which have separate licensing costs. They might also have different billing models
 for fixed-price and consumption-based options. Make sure to include these factors in your
 budget considerations.
 Some networking resources can be expensive, like Azure Firewall and ExpressRoute. You
 can provision these resources in centralized hub models, and allocate charges to teams for
 the incurred cost. Include that charge in your cost model.
 ＂
 Don't pay for unused capabilities . Review component costs regularly and remove legacy
 features or default configurations. Limit the number of public IP addresses to save costs.
 This approach also enhances security by reducing the attack surface.
 ＂
 Optimize private endpoints . Determine whether you can reuse a private link to a resource
 from other virtual networks. When you use a private endpoint across a regional virtual
 ＂
Recommendation   Benefit
 Use virtual network peering   to make
 network flow more efficient by
 bypassing controls.
 Avoid excessive peering.
 Transfers data directly between peered virtual networks to
 bypass the firewall, which reduces bandwidth consumption and
 network performance problems.
 Avoid putting all your resources in a single virtual network. You
 might incur peering cost, but it's not practical to put all
 resources in a single virtual network only to save costs. It can
 hinder growth. The virtual network can eventually reach a point
 where new resources don't fit anymore.
 network peering, you're not charged peering fees for traffic to and from the private
 endpoint. You only pay for the private link access itself, not for the traffic between virtual
 networks. For more information, see   Private Link in a hub-and-spoke network .
 Align the network traffic inspection functions with the priority and security
 requirements of the flow . For large bandwidth requirements, consider routing traffic to
 lower-cost paths. ExpressRoute is suitable for large traffic, but it can be expensive.
 Consider alternatives like public endpoints for cost savings. However, there's a trade-off on
 security. Use network peering for network-to-network traffic, to bypass the firewall, and to
 avoid unnecessary inspections.
 Only allow necessary traffic between components and block unexpected traffic. If traffic is
 expected and the flow is aligned with your security requirements, you can omit those
 checkpoints. For example, evaluate whether you need to route traffic through a firewall if
 the remote resource is within the trust boundary.
 Evaluate the number of subnets and their associated NSGs, even within a virtual network.
 The more NSGs you have, the higher the operational costs for managing the rule sets.
 When possible, use ASGs to streamline management and reduce costs.
 ＂
 Optimize code costs . When you develop your application, choose more efficient protocols
 and apply data compression to optimize performance. For example, you can enhance
 efficiency in a web app by configuring components to compress data. These optimizations
 also affect performance.
 ＂
 Take advantage of resources in the centralized virtual network . Use centralized resources
 to reduce duplication and overhead. Also, offloading responsibilities to existing teams can
 further help optimize costs and allow for delegation of expertise for specific functions.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Minimize public IP address resources   if
 you don't need them.
 Before deletion, make sure that IP
 address isn't linked with any IP
 address configuration or virtual
 machine network interface.
 Unnecessary public IPs can increase costs because of resource
 charges and operational overhead.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals towards the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Virtual Network.
 Operational Excellence
 Workload design checklist
 Learn new Azure networking constructs . When you onboard to Azure, networking teams
 often assume that their existing knowledge is enough. However, Azure has many different
 aspects. Make sure that the team understands the fundamental Azure networking
 concepts, DNS complexities, routing, and security capabilities. Build a taxonomy of
 networking services so that the team can share knowledge and have a common
 understanding.
 ＂
 Formalize your network design and strive for simplicity . Document the design and any
 changes, including configuration details like route tables, NSGs, and firewall rules. Include
 the governance policies that are in place, such as blocking ports. Clear documentation
 makes collaboration with other teams and stakeholders effective.
 Simplified networks are easier to monitor, troubleshoot, and maintain. For example, if you
 have a hub-and-spoke topology, minimize direct peerings between spokes to reduce
 operational burden and strengthen security. Always document the design, and provide
 justifications for each design decision.
 Reduce complexity by using aliases instead of direct IP address ranges. This method lowers
 operational burden.
 ＂
Use design patterns that optimize network traffic . To optimize network use and
 configuration, implement known design patterns that minimize or optimize network traffic.
 Validate the network configuration during builds by using security scanners to ensure that
 everything is set up correctly.
 ＂
 Do consistent network deployments . Use infrastructure as code (IaC) for all components,
 including network peerings and private endpoints. Understand that core networking
 components are likely to change less frequently than other components. Implement a
 layered deployment approach for your stack so that you can deploy each layer
 independently. Avoid combining IaC with scripting to prevent complexity.
 ＂
 Monitor the networking stack . Monitor the traffic patterns continuously to identify
 anomalies and problems, such as connection drops, before they cause cascading failures.
 When possible, set alerts to get notified about these disruptions.
 Similar to other components in this architecture, capture all relevant metrics and logs from
 various networking components, such as the virtual network, subnets, NSGs, firewalls, and
 load balancers. Aggregate, visualize, and analyze them in your dashboards. Create alerts
 for important events.
 ＂
 Include networking in your failure mitigation strategy . Virtual networks and subnets are
 deployed initially and typically remain unchanged, which makes rollbacks difficult.
 However, you can optimize your recovery by following a few strategies:
 ＂
 Duplicate networking infrastructure in advance, especially for hybrid setups . Ensure that
 separate routes in different regions are ready to communicate with each other
 beforehand. Replicate and maintain consistent NSGs and Azure Firewall rules across both
 primary and disaster recovery (DR) sites. This process can be time consuming and requires
 approval, but doing it in advance helps prevent problems and failures. Make sure that you
 test the networking stack in the DR site.
 ＂
 Avoid overlapping IP address ranges between your production and DR networks . By
 maintaining distinct IP address ranges, you can simplify network management and
 expedite the transition during a failover event.
 Consider the trade-offs between cost and reliability. For more information, see   Trade-offs .
 ＂
 Offload network operations to central teams . Centralize management and governance of
 networking infrastructure, when possible. For example, in a hub-spoke topology, services
 like Azure Firewall and ExpressRoute, DNS that are intended for shared use are placed in
 the hub network. That networking stack should be centrally managed, which takes the
 burden off the workload team.
 ＂
Recommendation   Benefit
 Deploy   Virtual Network Manager .   Instead of configuring each virtual network individually,
 Virtual Network Manager centrally manages connectivity
 based on rules. This approach streamlines networking
 operations.
 Use networking monitoring tools.
 Regularly use   virtual network flow logs   and
 traffic analytics   to identify changes in
 demand and patterns.
 Use the   connection monitor feature   to
 analyze and identify problems like
 connection drops before they affect
 applications.
 You're able to understand how data flows through your
 network, identify bottlenecks, and identify unusual or
 unauthorized access attempts.
 When you define routes, use   service tags
 instead of specific IP addresses.
 Similarly, use ASGs when you define traffic
 rules for NSGs.
 This approach ensures reliability because IP addresses can
 change but the configuration doesn't need to. Also, it
 helps overcome limits on the number of routes or rules
 that you can set by using more generic names.
 Use   Azure Virtual Network Manager IP
 address management   for centralized IP
 planning across complex virtual network
 environments.
 Implement centralized visibility and control
 over IP allocation to prevent conflicts and
 simplify network planning across multiple
 subscriptions.
 Prevents IP address conflicts in large enterprise
 environments with hundreds of virtual networks. Reduces
 operational overhead through centralized IP management
 and conflict detection.
 Offload the administration of the virtual network to the central team, even in the spoke
 network. Minimize network operations to what is pertinent to the workload, such as the
 management of NSGs.
 Keep the central teams informed of any necessary changes in the workload that might
 affect the configuration of shared resources. Aliases abstract the underlying IP addresses,
 which simplifies operations.
 Rightsize your virtual network and subnets . Choose fewer, larger virtual networks to
 reduce management overhead and avoid making subnets excessively large. The
 management of subnets and their NSGs can add to operational burden. For environments
 that have limited private IP addresses (RFC 1918) availability, consider using IPv6.
 ＂
 ﾉ   Expand table
Recommendation   Benefit
 Leverage   Network Watcher VM Network
 Troubleshooter   for integrated network
 diagnostics in Azure portal.
 Use built-in troubleshooting tools to quickly
 identify connectivity issues and blocked
 ports without requiring external diagnostic
 tools.
 Enhances operational efficiency through immediate
 network diagnostics. Reduces time to resolution for VM
 connectivity issues and simplifies troubleshooting
 workflows.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for Virtual Network.
 Performance Efficiency
 Workload design checklist
 Define performance targets . To define performance targets, rely on monitoring metrics,
 specifically for latency and bandwidth. Use connection monitor data, such as latency and
 the number of hops, to set targets and thresholds for acceptable performance. Application
 Insights provides a detailed view of the time that workload requests spend in the network,
 which helps to refine these targets.
 ＂
 Rightsize your subnets . When you allocate subnets, it's important to balance size and
 scalability. You want subnets to be large enough to accommodate projected growth
 without operational burden.
 To manage capacity effectively, a common strategy is to overprovision capacity because of
 uncertainty, but the goal should be to optimize over time. Continuously analyze data so
 that your network can handle the load but you don't pay extra for unused resources.
 ＂
 Conduct performance testing . Use a combination of synthetic and production data to test
 latency and bandwidth. This approach helps assess how these factors might affect
 workload performance. For example, it can detect resources that cause noisy neighbor
 ＂
Recommendation   Benefit
 Enable the Azure Network Watcher
 connection monitor .
 Use the connection monitor during
 testing, which can generate synthetic
 traffic.
 You're able to collect metrics that indicate loss and latency
 across networks. Also, you can trace the entire traffic path, which
 is important for detecting network bottlenecks.
 Keep the virtual network address
 space large enough to support
 scaling.
 You’re able to accommodate projected growth without
 operational burden.
 You might have to make design trade-offs if you use the approaches in the pillar checklists. The
 following examples highlight the advantages and drawbacks.
 Redundant networking stack
 When you choose to implement a redundant networking stack, including its NSGs, routes, and
 other configurations, there's added cost of the infrastructure and thorough testing.
 This upfront investment enhances reliability. You can be sure that everything works as expected
 and speed up recovery during disruptions.
 Virtual network peering
 problems and consume more bandwidth than expected. Also, it identifies traffic that
 makes multiple hops and causes high latency.
 We recommend that you test in production or capture and replay production data as test
 data. This approach ensures that tests reflect actual usage, which helps you set realistic
 performance targets.
 Monitor traffic across regions . It's important to consider that workload resources might
 be located in different regions. Communication across regions can add significant latency.
 Traffic across availability zones in the same region has low latency, but it might not be fast
 enough for some specialized workloads.
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Trade-offs
Direct virtual network peering enhances performance by reducing latency because it avoids the
 need to route traffic through a hub where a firewall decrypts, inspects, and re-encrypts the
 payload.
 That performance gain comes at the cost of decreased security. Without the firewall
 inspections that hub routing provides, the workload is more vulnerable to potential threats.
 Large subnets
 Large subnets provide ample address space, which allows workloads to scale out seamlessly. A
 large address space can safeguard against unexpected spikes in demand. However, it might
 lead to inefficient use of IP addresses. Over time, this inefficiency can potentially cause IP
 address exhaustion as the workload evolves. Also, this strategy comes with higher operational
 costs. From an Operational Excellence perspective, it's ideal to keep your subnets as small as
 possible.
 Azure provides an extensive set of built-in policies related to Virtual Network and its
 dependencies. Define and assign policies to help ensure that resources comply with
 organizational standards. Create an   Azure Policy Compliance Dashboard   to identify
 noncompliant resources and take corrective actions.
 A set of Azure policies can audit some of the preceding recommendations. For example, you
 can set policies that automatically:
 Protect the virtual network against volumetric and protocol attacks.
 Deny the creation of network interfaces that have public IP addresses.
 Deploy Network Watcher for virtual networks.
 Enable traffic analytics and flow logs to monitor traffic patterns.
 For comprehensive governance, review the   Azure Policy built-in definitions   and other policies
 that might affect the security of the network layer.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Azure policies
 Azure Advisor recommendations
Foundational architecture that demonstrates the key recommendations:   Hub-spoke network
 topology in Azure .
 The following articles demonstrate the recommendations that are discussed in this article.
 For a hub-spoke topology, use the   hub-spoke network topology reference architecture   to
 set up your initial stamp.
 Use the following product documentation to enhance your implementation expertise:
 Virtual Network
 Virtual Network IP Services documentation
 Example architecture
 Next steps
Architecture best practices for Azure
 Virtual WAN
 Azure Virtual WAN is a networking service that provides unified connectivity, security, and
 routing. It connects branches and users globally through virtual private network (VPN)
 connections and Azure ExpressRoute connections, supports encrypted private links, and
 integrates with Azure Firewall for centralized protection. Virtual WAN uses a hub-and-spoke
 architecture built for scale and performance in global transit networks.
 The guidance in this article provides architectural recommendations that are mapped to the
 principles of the   Well-Architected Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resources:
 Azure Virtual WAN
 Azure VPN Gateway
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 The   Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the nature of your application
 and the criticality of its components. Extend the strategy to include more approaches as
 needed.
 Reliability
 Workload design checklist
 Review service limits and known problems:   Review   Virtual WAN limits   and   known
 problems   before you plan your architecture. Virtual WAN enforces limits on connected
 resources per hub and per subscription. Known problems include available workarounds.
 Choose the Virtual WAN   Standard SKU   for production deployments to get zone
 redundancy and advanced routing capabilities.
 ＂
Anticipate potential failures through failure mode analysis (FMA):   FMA helps you
 anticipate failure scenarios and develop mitigation strategies.
 Failure   Mitigation
 Regional outage that affects a
 single-region Virtual WAN hub
 Deploy multiple hubs across regions to maintain connectivity
 when one region becomes unavailable.
 ExpressRoute connection failure   Deploy redundant circuits or backup VPN connections to
 maintain hybrid connectivity during outages.
 Branch site VPN connection
 failure
 Provision site-to-site VPN with redundant internet service
 provider (ISP) links to protect against provider-level connectivity
 problems.
 ＂
 ﾉ   Expand table
 Understand service-level agreement (SLA) and composite reliability targets:   Virtual WAN
 hub routing infrastructure has a 99.95% SLA. During downtime, you can't establish or
 maintain connections. See SLA terms for service credits.
 End-to-end connectivity requires a composite SLA calculation. Hubs, gateways, and
 firewalls each have independent SLAs. Calculate the combined SLA for critical connectivity
 paths.
 The SLA excludes customer responsibilities, like on-premises equipment failures, internet
 connectivity problems outside Azure control, and configuration errors.
 ＂
 Plan multiregion redundancy for hub deployment:   Distribute virtual hubs across multiple
 Azure regions to achieve region-level redundancy.
 When you select regions, prioritize the following factors:
 Proximity to users and workloads
 Paired regions for disaster recovery
 Cross-region connectivity requirements
 Regulatory and data residency constraints
 Establish routing to support automatic or manual region failover. Plan for asymmetric
 routing patterns during failures and document expected outage behavior. Regulatory and
 data residency requirements might constrain multiregion deployment strategies.
 ＂
 Plan for layered redundancy:   Virtual WAN supports three redundancy layers. Each layer
 addresses distinct failure scenarios.
 ＂
 ﾉ   Expand table
Layer   Protects against
 Zone-level   Datacenter failures within a region
 Connection-level   Single-path failures
 Route-level   Preferred path failures through traffic engineering and failover control
 Balance redundancy decisions against availability needs, implementation complexity, and
 cost. Evaluate each failure domain's effect on workload operations. Choose symmetric or
 asymmetric routing patterns that match operational capabilities.
 Plan for reliable hub and gateway scaling:   Size infrastructure for expected growth rather
 than current traffic. Hub routers automatically scale but require up to 25 minutes.
 Gateways require manual sizing and scheduled maintenance for changes. Overprovision
 capacity to maintain reliability during demand spikes.
 ＂
 Design resilience for point-to-site VPN:   Use the global VPN profile for automatic hub
 selection and failover. Size point-to-site address pools to handle at least double the
 expected concurrent users to prevent exhaustion during gateway redistribution.
 ＂
 Set up VPN backup for failover:   Deploy a VPN gateway alongside an ExpressRoute
 gateway. Set the Border Gateway Protocol (BGP) preference to favor ExpressRoute over
 VPN for automatic failover.
 ＂
 Validate failover behavior:   Test routing and network virtual appliance (NVA) behavior
 during failover scenarios. Document expected traffic flows and client impact for each
 failover pattern.
 ＂
 Incorporate business continuity testing:   Test your failover configuration to avoid surprises
 during actual outages.
 Simulate the following scenarios during testing:
 Region failures to verify multiregion failover behavior
 ExpressRoute circuit failures to confirm VPN backup activation
 Parallel path scenarios to identify asymmetric routing patterns
 BGP route advertisement during failover events
 ＂
 Turn on monitoring and alerting for service health:   Set up monitoring for hub routers,
 gateways, and routing infrastructure to detect problems before users report outages.
 Create alerts for performance degradation for early response.
 Turn on diagnostic logs across all Virtual WAN components to support troubleshooting
 through event correlation. Azure Resource Health distinguishes Azure service problems
 from customer-side connectivity problems.
 ＂
Recommendation   Benefit
 Choose the   Virtual WAN Standard SKU   for production
 deployments to get critical reliability capabilities. The
 Standard SKU provides zone redundancy, supports
 advanced routing scenarios, and provides hub-to-hub and
 branch-to-branch connectivity patterns.
 Provides zone-redundant gateway
 deployment across availability zones for
 datacenter-level fault tolerance. Supports
 global transit architecture for multiregion
 connectivity patterns.
 Select   NVAs   that have native Virtual WAN hub integration.
 Native integration provides better reliability and support
 and avoids complex custom routing configurations.
 Eliminates user-defined route maintenance
 overhead. Provides combined Microsoft
 and partner support for integrated
 solutions.
 Deploy virtual hubs in at least two   Azure regions   to
 establish redundancy. Choose regions close to users and
 workloads. Consider Azure paired regions for enhanced
 disaster recovery capabilities.
 Maintains network operations during
 complete region failures. Preserves branch
 and virtual network connectivity through
 alternate region hubs. Supports workload
 distribution for load balancing.
 Set up VPN gateways by using a   zone-redundant SKU   to
 provide automatic distribution across availability zones.
 Verify that the target region supports availability zones and
 confirm successful zone distribution through gateway
 properties.
 Maintains VPN tunnel availability during
 availability zone failures. Eliminates single
 datacenter dependency through automatic
 instance distribution.
 Set up   site-to-site VPN tunnels   in active-active
 configuration. Create a separate tunnel to each VPN
 gateway instance by using identical settings. Use BGP
 peering on both tunnels for dynamic routing and
 immediate failover without convergence delay.
 Eliminates convergence delays during
 failover events. Provides instant traffic
 routing through alternative tunnels when
 the primary fails. Improves throughput
 compared to active-passive deployments.
 Advertise routes from on-premises to Azure across all
 ExpressRoute circuits   for active-active route advertisement.
 Use BGP autonomous system (AS) path prepending for
 traffic engineering when needed. Monitor the route
 advertisement status on all connections.
 Maximizes ExpressRoute redundancy and
 bandwidth through automatic failover.
 Provides traffic distribution control via AS
 path prepending. Optimizes network
 utilization through active-active forwarding.
 Set   virtual hub routing infrastructure units   to exceed
 baseline requirements to accommodate anticipated
 growth. Set units based on expected traffic and growth
 projections. Monitor routing capacity utilization metrics to
 identify scaling needs and prevent performance
 degradation as traffic increases.
 Avoids routing performance bottlenecks
 when traffic exceeds baseline capacity.
 Prevents the 25-minute scaling delay from
 affecting active connections. Supports
 workload expansion without service
 disruption.
 Set VPN and ExpressRoute   gateway scale units   for
 expected aggregate throughput with extra capacity for
 Prevents capacity bottlenecks and
 connectivity degradation from gateway
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 future growth. Size gateway scale units based on
 throughput requirements and growth projections.
 Gateways don't automatically scale, and scale unit changes
 require maintenance windows.
 exhaustion. Avoids packet loss when traffic
 exceeds capacity. Reduces operational
 overhead by minimizing gateway resize
 tasks.
 Create a   global VPN profile   across all hubs to provide
 automatic hub selection for point-to-site connections. The
 global profile directs VPN clients to the nearest available
 hub and provides resilience when the primary hub
 becomes unavailable.
 Ensures remote user connectivity during
 hub outages through automatic failover.
 Connects users to the nearest hub for
 optimal latency. Maintains productivity
 during regional failures.
 Size the   point-to-site address pool   with capacity to support
 double the expected user count. Size the address pool to
 prevent exhaustion during gateway instance redistribution.
 Monitor address pool utilization for ongoing capacity
 planning.
 Prevents address exhaustion during
 gateway maintenance or failures. Provides
 single VPN profile deployment to all users.
 Supports business continuity for remote
 workforce.
 Use   site-to-site VPN as backup connectivity   for
 ExpressRoute circuits by deploying a VPN gateway
 alongside the ExpressRoute gateway in the virtual hub. Set
 the BGP preference to favor ExpressRoute over VPN.
 Maintains connectivity when ExpressRoute
 fails. Preserves application availability for
 on-premises dependent services.
 Turn on   diagnostic settings   for all Virtual WAN resources,
 like virtual hubs, gateways, and firewalls. Send the logs to a
 Log Analytics workspace for visibility.
 Supports proactive problem detection and
 rapid incident response. Identifies
 connectivity problems before users report
 outages. Notifies operations teams instantly
 when failures occur.
 Create alerts for   Virtual WAN metrics and Resource Health
 events. Create alerts for gateway connectivity failures and
 BGP peer session status changes. Set alerts for routing
 infrastructure capacity thresholds and turn on Resource
 Health alerts.
 Accelerates troubleshooting through
 centralized log correlation. Provides
 historical data for pattern identification.
 Supports automated remediation
 workflows for common problems.
 Review the   Virtual WAN disaster recovery guidance   to learn
 about failure scenarios and mitigation strategies.
 Systematic FMA identifies reliability risks
 early in design. Supports proactive
 mitigation through redundancy and failover
 mechanisms before production
 deployment.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design of Virtual WAN.
 Security
Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Workload design checklist
 Establish a security baseline:   Apply the   Azure security baseline for Virtual WAN   as your
 foundational security baseline. The baseline covers Virtual WAN-specific controls for hub
 security, gateway configuration, routing security, and connection encryption.
 This standardized approach addresses Virtual WAN service endpoints, like virtual hubs,
 VPN gateways, ExpressRoute gateways, and Azure Firewall integration. It provides
 compliance mapping for network infrastructure requirements.
 ＂
 Implement network segmentation through routing controls:   Control network
 segmentation in Virtual WAN through routing tables. Create custom route tables to isolate
 routing domains and prevent unauthorized traffic between zones. Apply route maps when
 standard route table isolation doesn't meet connection requirements.
 Deploy a secured virtual hub to inspect traffic centrally. Use Azure Firewall for threat
 intelligence and Azure service integration, or deploy partner NVAs for deep packet
 inspection and advanced threat prevention.
 ＂
 Establish private connectivity and protect public endpoints:   Deploy private endpoints in
 spoke networks to access Azure platform as a service (PaaS) solutions without internet
 exposure. On-premises users reach these services through ExpressRoute or VPN
 connections. Routing through secured hubs provides inspection but adds latency and cost.
 Protect public-facing spoke workloads by using Azure DDoS Protection at the virtual
 network or IP address level. Hub public IP addresses don't support DDoS Protection.
 ＂
 Implement identity and access management:   Select your point-to-site VPN
 authentication method based on requirements.
 Microsoft Entra ID authentication provides Microsoft Entra Conditional Access policies,
 multifactor authentication (MFA), device compliance checks, and risk-based
 authentication.
 Certificate-based authentication requires public key infrastructure (PKI) and certificate
 life cycle management.
 Remote Authentication Dial-In User Service (RADIUS) authentication integrates with
 existing RADIUS infrastructure.
 Control Virtual WAN configuration access by using role-based access control (RBAC):
 Apply RBAC assignments to control who can modify Virtual WAN configuration.
 Use built-in Network Contributor and Reader roles for most scenarios.
 ＂
Create custom roles for more granular permission boundaries when built-in roles are
 too permissive.
 Control and filter network traffic by using defense in depth:   Deploy security controls at
 multiple network layers. Use the Virtual WAN Standard SKU to deploy Azure Firewall or
 partner security solutions in the hub for centralized application-aware filtering and threat
 protection. Deploy network security groups (NSGs) in spoke networks for subnet-level
 filtering based on IP addresses, ports, and protocols.
 Each layer addresses different security requirements. Hub security controls enforce
 organization-wide policies and detect threats across all connected networks. Spoke NSGs
 provide workload-specific controls that teams define based on application requirements.
 ＂
 Ensure encrypted connectivity:   Select strong encryption algorithms like AES-256-GCM or
 AES-256-CBC to protect data confidentiality. Use strong integrity algorithms like SHA-256
 or SHA-384 to prevent tampering. To prevent tunnel establishment failures, align Internet
 Protocol Security (IPsec) and Internet Key Exchange (IKE) encryption policies for site-to-site
 VPN between Azure and on-premises VPN devices.
 ＂
 Manage encryption for ExpressRoute and point-to-site VPN:   Evaluate ExpressRoute
 encryption requirements separately from VPN requirements because each connection type
 requires different configurations. Manage point-to-site VPN encryption based on client
 requirements and security policies.
 ＂
 Harden architecture by following Zero Trust principles:   Assume breach and limit the blast
 radius. Implement deny-by-default network access controls with explicit permit rules for
 required traffic only.
 Turn off unused features to reduce attack surface:
 Avoid legacy or weak VPN cipher suites like DES, 3DES, and MD5.
 Remove unnecessary point-to-site authentication modes.
 Eliminate unneeded public IP address assignments.
 Turn on diagnostic logging, metric alerts, and Microsoft Sentinel threat detection to
 monitor for breaches.
 ＂
 Implement security monitoring and threat detection:   Turn on diagnostic logging for
 Virtual WAN components, like hubs, gateways, and Azure Firewall, for security event
 visibility. Use a Log Analytics workspace to provide centralized log collection, long-term
 retention, and query-based analysis.
 Create Azure Monitor alerts for reactive notification of specific metric thresholds or log
 patterns. Deploy Microsoft Sentinel to add proactive threat detection through machine
 learning and correlation with broader organizational signals.
 ＂
Recommendation   Benefit
 Create   custom route tables   that match your defined
 security zones. Set   route table associations   on spoke
 virtual network connections. Set route table propagations
 to control which route tables receive routes from
 connections. Set the route table association to   None   to
 completely isolate a connection and prevent any route
 sharing.
 Prevents unauthorized traffic between
 segmented zones through route control.
 Reduces blast radius by limiting
 communication with compromised
 resources. Provides granular connectivity
 control.
 Create   private endpoints   in spoke virtual networks for
 PaaS services that require private connectivity, like Azure
 Storage, Azure SQL Database, Azure Cosmos DB, and
 other   supported services . Integrate private endpoints with
 spoke virtual network subnets. Route private endpoint
 traffic through a secured virtual hub when inspection is
 required.
 Eliminates data exfiltration risks from PaaS
 services. Reduces attack surface by removing
 public endpoints. Provides secure PaaS
 access from on-premises networks.
 Turn on   DDoS Protection   at the virtual network level, or
 turn on DDoS IP Protection for individual public IP
 addresses. Apply protection to public IP addresses on
 workload resources.
 Virtual WAN hub public IP addresses don't support DDoS
 Protection, so implement it at the spoke level.
 Detects and mitigates volumetric attacks
 that attempt to overwhelm network
 bandwidth. Absorbs attack traffic before it
 reaches workloads. Automatically scales
 mitigation capacity during attacks.
 Register the   Azure VPN application   in your Microsoft Entra
 ID tenant and use Microsoft Entra ID authentication for
 the VPN gateway. Deploy Azure VPN Client to user
 devices with a profile that authenticates through Microsoft
 Entra ID.
 Prevents unauthorized VPN access through
 MFA. Supports risk-based authentication
 that adapts to user risk, sign-in risk, and
 device posture.
 Create   Conditional Access policies   that target the Azure
 VPN application to enforce MFA, device compliance, and
 location restrictions.
 Enforces adaptive access controls for VPN
 connections. Requires MFA for high-risk
 sign-ins. Restricts access to compliant
 devices and trusted locations.
 Assign the   Network Contributor role   for full management
 permissions, and assign the Reader role for view-only
 access. Create custom RBAC roles when built-in roles
 exceed required permissions.
 Prevents unauthorized configuration
 changes through permission limits. Reduces
 the impact of compromised accounts
 through least privilege. Supports separation
 of duties through role-based job functions.
 Select the Virtual WAN Standard SKU to deploy security
 solutions. Deploy   Azure Firewall   or a partner security
 solution in the virtual hub for centralized filtering. Use
 Delivers traffic filtering through centralized
 hub security and distributed spoke controls.
 Supports workload-specific controls via
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 routing intent   to automatically route traffic through the
 security solution. Use internet traffic routing intent for
 outbound traffic inspection.
 spoke NSGs. Provides flexibility for
 implementing controls at the appropriate
 architectural layer.
 Implement   NSGs   on subnets in spoke virtual networks for
 subnet-level filtering. Deploy a hub security solution for
 application and threat inspection. Use spoke NSGs for
 network-level filtering based on IP addresses, ports, and
 protocols.
 Spoke NSGs provide granular workload-
 specific controls that complement hub
 security policies. This layered approach
 supports explicit permit rules for required
 traffic and enforces deny-by-default posture.
 It reduces the attack surface and limits
 lateral movement after compromise.
 Turn on   diagnostic settings   on Virtual WAN resources,
 virtual hubs, VPN gateways, ExpressRoute gateways,
 point-to-site gateways, and Azure Firewall. Turn on log
 categories, including AllMetrics, GatewayDiagnosticLog,
 TunnelDiagnosticLog, RouteDiagnosticLog, and
 IKEDiagnosticLog.
 Route logs to a Log Analytics workspace for centralized
 collection. Build queries that target security-relevant
 events, like authentication failures, connection anomalies,
 and configuration changes.
 Supports security event detection through
 analysis of suspicious activities and
 anomalous behaviors. Supports compliance
 and audit requirements through long-term
 event retention. Provides forensic evidence
 for security incident investigation.
 Create   metric alerts   for security-relevant metrics, like VPN
 gateway connection status, ExpressRoute circuit status,
 BGP peer status, and bandwidth utilization anomalies. Set
 alert thresholds based on established baseline metrics for
 normal operations. Use action groups to route alerts to
 security operations or automated response systems.
 Supports rapid detection of connectivity
 failures that indicate security problems or
 denial of service. Identifies bandwidth
 anomalies that indicate data exfiltration.
 Provides early detection of BGP routing
 problems that affect segmentation.
 Connect   Microsoft Sentinel   to the Log Analytics
 workspace that receives Virtual WAN logs. Turn on the
 Azure Firewall data connector   in Microsoft Sentinel.
 Create analytics rules for Virtual WAN threat scenarios, like
 anomalous VPN authentication patterns, unusual traffic
 volumes, and firewall policy violations. Create incident
 response playbooks that automate actions like blocking
 suspicious source IP addresses and compromised VPN
 users.
 Provides advanced threat detection through
 machine learning and behavioral analytics.
 Correlates Virtual WAN security events with
 organizational security telemetry. Provides
 security operations teams with unified
 monitoring.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 Cost Optimization
requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Virtual WAN
 and its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Workload design checklist
 Understand pricing structures to create accurate cost models:   Virtual WAN pricing has
 fixed and variable components. Fixed costs include SKU selection and allocated scale and
 connection units. Variable costs include data transfer charges and active features.
 Data transfer costs represent significant variable expenses. Hub-to-hub transfers across
 regions incur cross-region charges, while hub router processing contributes to hub data
 processing costs. Estimate both fixed and variable costs before deployment to avoid
 budget surprises.
 ＂
 Monitor costs and hub utilization for ongoing optimization:   Implement daily cost
 tracking for Virtual WAN spending. Focus on hub data processing charges, gateway
 connection usage, and cross-region data transfer costs.
 Organize resources by business unit or application by using tags for cost allocation.
 Implement chargeback or showback reporting. Monitor spending against budgets to
 detect unexpected increases early.
 ＂
 Establish spending guardrails by using budgets and alerts:   Implement budgets and alerts
 to prevent unexpected spending. Set graduated alert thresholds for early warnings before
 budget exhaustion.
 Track metrics that directly affect variable costs. Monitor hub router traffic volume for hub
 data processing charges and connection unit usage for capacity costs.
 Apply governance policies to prevent unauthorized cost increases. Use Azure Policy to
 require approvals for high-cost changes and mandate reviews before you add capacity.
 ＂
 Rightsize infrastructure capacity based on actual workload requirements:   Size routing
 infrastructure units based on actual workload needs rather than maximum theoretical
 capacity. Each unit increases virtual machine (VM) capacity and costs.
 ＂
Recommendation   Benefit
 Use the   Azure pricing calculator   to model deployment costs
 before implementation. Set up expected hubs across regions,
 select connection types with appropriate scale units, and
 estimate monthly data transfer volumes. Estimate bandwidth
 Supports budget planning and
 approval with accurate cost estimates.
 Anticipates variable costs from data
 Each hub incurs fixed monthly costs regardless of traffic volume. Add hubs only where
 connectivity requirements justify the cost. Size gateway scale units based on actual
 throughput requirements. Track usage patterns and adjust capacity when monitoring
 shows sustained changes in demand.
 Choose cost-effective connection types and integrated service SKUs:   Site-to-site VPN
 provides cost-effective connectivity for lower bandwidth and noncritical connections.
 ExpressRoute delivers higher performance at substantially higher cost. Point-to-site VPN
 supports remote users that have different cost characteristics.
 Use VPN for development and test environments where lower cost justifies variable
 performance. Use ExpressRoute for production workloads that require consistent
 bandwidth and reliability. Implement hybrid approaches that route routine traffic through
 a VPN and direct business-critical applications through ExpressRoute.
 ＂
 Optimize routing to minimize data transfer costs:   Traffic flow patterns directly affect
 variable costs. Hub-to-hub communication across regions generates cross-region charges.
 Hub router processing contributes to hub data processing costs.
 Optimize the routing topology to reduce costs without sacrificing connectivity. Use direct
 virtual network peering for spoke-to-spoke communication to bypass hub processing
 charges. Evaluate the hub location based on dominant traffic patterns to minimize cross-
 region transfer charges. Balance cost optimization against security and routing policy
 requirements.
 ＂
 Develop a cost-effective scaling strategy for growth:   Plan hub placement to balance
 latency requirements with costs. Position hubs near user populations to reduce latency
 and avoid excessive hub count. Consolidate regions where acceptable latency thresholds
 permit.
 Optimize connection unit allocation based on actual bandwidth requirements rather than
 theoretical capacity. Monitor utilization to identify optimization opportunities as demand
 fluctuates.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 requirements to determine gateway scale units. Calculate
 minimum hub capacity in routing infrastructure units based on
 anticipated VM workload and throughput needs.
 transfer and hub processing before
 deployment.
 Apply tags to Virtual WAN hubs , VPN gateways, ExpressRoute
 gateways, and connections. Use consistent naming
 conventions, like business unit, application name, environment,
 or cost center. Use Azure Policy to enforce mandatory tags on
 resource creation. Create Microsoft Cost Management reports
 to aggregate and filter costs by tag values. Use tagged cost
 data for chargeback or showback to business units.
 Provides accurate cost allocation to
 business units or applications. Supports
 chargeback models for internal cost
 recovery and departmental
 accountability.
 Use   Azure Monitor   to collect hub router traffic volume metrics
 continuously. Create workbooks or dashboards that visualize
 trends over time. Establish baseline traffic patterns to identify
 normal versus anomalous behavior.
 Use traffic volume data to identify optimization opportunities.
 Detect high-volume spoke-to-spoke traffic that can use direct
 peering instead of hub routing, unexpected spikes that require
 investigation, or inefficient routing patterns that increase hub
 processing costs.
 Supports data-driven optimization
 decisions based on actual traffic
 patterns. Supports cost forecasting
 through traffic trend tracking.
 Create a   Cost Management budget   for the Virtual WAN
 resource group or subscription based on cost model
 projections. Set alert thresholds at 90%, 100%, and 110%.
 Assign stakeholder email addresses or action groups to receive
 alerts at each threshold.
 Create metric alerts on hub router traffic volume when it
 approaches levels that correlate with budget concerns. Analyze
 historical patterns to establish a baseline and set alert
 thresholds before traffic reaches budget-critical levels.
 Proactive notification prevents
 unexpected cost overruns and supports
 timely intervention before costs exceed
 budget. Provides greater visibility into
 Virtual WAN spending patterns for
 better cost management.
 Set virtual hub routing infrastructure units to the minimum
 level adequate for current workload. Start conservatively by
 using baseline capacity rather than anticipated peak. Each unit
 supports a specific VM count and   throughput capacity . Set
 VPN gateway scale units   to match anticipated site-to-site
 throughput, with each unit providing 500-megabits per second
 (Mbps) capacity.
 Set ExpressRoute gateway scale units to match connection
 needs, with each unit delivering 2-gigabits per second (Gbps)
 bandwidth. Schedule capacity adjustments during planned
 maintenance windows. Increase capacity when utilization
 monitoring shows that you're approaching limits, or reduce
 capacity when monitoring shows consistently low utilization.
 Optimizes hub costs by aligning
 capacity with actual workload, which
 prevents overprovisioning waste from
 excessive unit allocation. Maintains
 adequate capacity for performance
 requirements without excessive
 spending.
Recommendation   Benefit
 Assess connectivity requirements for each site, branch, or
 connection endpoint to determine appropriate connection
 types based on workload criticality and performance needs.
 Use   site-to-site VPN connections   for development
 environments, testing workloads, nonproduction scenarios,
 backup connectivity paths, or moderate bandwidth
 requirements that don't require guaranteed SLAs.
 Use   ExpressRoute connections   for mission-critical production
 workloads that require guaranteed bandwidth. Implement
 hybrid connectivity by using VPN connections and
 ExpressRoute together. Route general connectivity through a
 VPN and direct critical application traffic through ExpressRoute.
 Reduces connectivity costs through
 appropriate use of lower-cost VPN
 options. Maintains performance and
 reliability for critical workloads.
 Supports cost-effective scaling by using
 VPN connections for noncritical growth.
 Assess whether specific virtual network-to-virtual network
 traffic flows require hub-mediated routing by determining if
 centralized routing policy enforcement is necessary or if Azure
 Firewall or NVA inspection is required.
 Use   direct virtual network peering   between virtual networks
 that have high-volume communication and don't require hub
 processing. Create peering connections between source and
 destination virtual networks, update route tables to use
 peering instead of a hub router, and verify connectivity
 through the direct path.
 Reduces hub data processing costs by
 eliminating the hub router from virtual
 network-to-virtual network traffic
 paths. Improves network latency for
 peered virtual networks and saves
 money.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Virtual WAN.
 Operational Excellence
 Workload design checklist
 Implement infrastructure as code (IaC) for consistent deployments:   Use Azure Resource
 Manager templates (ARM templates), Bicep, or Terraform for repeatable Virtual WAN
 deployments across environments. ARM templates and Bicep provide native Azure
 integration. Terraform supports multicloud scenarios.
 ＂
Design modular IaC templates:   Separate core hub infrastructure from connection policies
 and routing rules. Core infrastructure changes infrequently, and routing rules change more
 often. Parameterize environment-specific values like scale units and address spaces.
 ＂
 Orchestrate resource dependencies:   Sequence operations correctly because gateways
 require hubs, connections require gateways, and routing policies require connections.
 Include wait conditions in your automation to verify route propagation before you mark
 the deployment complete.
 ＂
 Establish build and deployment pipelines for automation:   Design deployment pipelines
 with stage separation for validation, approval, and deployment. Implement quality gates
 between stages to block problematic changes.
 Include static validation for syntax checking, policy compliance, and security rule
 verification. Implement predeployment testing for configuration validation against
 organizational standards.
 ＂
 Implement monitoring for topology, services, and dependencies:   Establish complete
 visibility across topology, service health, and operational telemetry. Monitor global hub
 distribution, spoke connectivity, and gateway operational status.
 Collect gateway performance metrics for throughput utilization and connection counts.
 Track connection reliability metrics for tunnel availability. Monitor routing health metrics
 for route propagation status.
 Design role-based operational views. Create real-time health dashboards for operations
 teams and capacity trend views for architects. Set data retention periods that balance the
 need for historical investigation with storage costs.
 ＂
 Create alerting for connectivity and performance problems:   Design alerting around
 failure scenarios that affect operations. Target connectivity failures that disrupt user access,
 performance degradation that slows applications, and configuration anomalies that
 indicate errors.
 Define specific measurable conditions like tunnel disconnections, gateway CPU saturation
 above safe thresholds, and unexpected routing changes. Balance alert thresholds between
 early detection and alert fatigue. Establish notification routing that matches alert severity
 with appropriate urgency.
 ＂
 Automate operational tasks and connectivity validation:   Automate repetitive Virtual
 WAN tasks like connection status validation and multihub configuration updates.
 Automate time-sensitive operations to reduce manual effort.
 ＂
Recommendation   Benefit
 Use   ARM templates   or   Bicep   for Virtual WAN infrastructure
 deployment. Define modular templates that separate resource
 types, like hubs, VPN and ExpressRoute gateways,
 connections, and routing policies.
 Parameterize environment-specific values, like hub address
 spaces, gateway scale units, connection settings, and routing
 preferences. Deploy templates by using the Azure CLI or Azure
 PowerShell with environment-specific parameter files. Store
 templates in version control with continuous integration and
 continuous delivery (CI/CD) pipeline integration.
 Ensures consistent configuration
 through declarative syntax. Tracks
 changes and supports rollback through
 version control. Deploys identical
 architectures across environments by
 using parameterization.
 Create a CI/CD pipeline by using   Azure Pipelines   or   GitHub
 Actions   for Virtual WAN deployment automation. Define a
 multistage pipeline that has separate stages for validation,
 development deployment, and production deployment.
 Set up the validation stage with ARM template validation,
 Azure Policy compliance checks, and security scanning. Add
 approval gates that require manual approval before
 Reduces manual effort and eliminates
 human error through automation.
 Prevents problematic changes from
 reaching production by using approval
 gates. Supports compliance and incident
 investigation through deployment
 history.
 Implement scheduled automation for routine health checks. Use event-driven automation
 for configuration drift remediation. Create validation scripts and troubleshooting tools that
 operators can run on demand.
 Use Virtual WAN native automation capabilities, including automatic route advertisement,
 route propagation across hub infrastructure, and gateway autoscaling that responds to
 load patterns.
 Implement progressive deployment practices:   Deploy to development first and then to
 staging, and validate at each step. Run static configuration validation and policy
 compliance checks before deployment. Follow deployment with smoke tests to verify
 gateway reachability and connection establishment.
 ＂
 Establish rollback capability:   Maintain configuration versioning in an IaC repository.
 Document rollback procedures for reverting gateway settings and routing policies.
 Separate routine deployments from emergencies. Route routine changes through full
 validation with approvals. Allow emergencies to skip extended approvals while still
 validating syntax.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 production deployment. Define deployment stages with
 environment-specific parameters and service connections.
 Use   Azure Monitor Insights   for Virtual WAN to access
 integrated topology visualization and   metrics workbooks .
 Collect metrics for gateway throughput, connection counts,
 BGP peer status, and routing table health.
 Set the metric collection interval and aggregation granularity
 based on monitoring requirements. For long-term analysis,
 export metrics to a Log Analytics workspace for retention
 beyond the default 93-day period.
 Provides unified visibility across regions
 and hubs. Delivers immediate value
 without custom development through
 built-in dashboards. Supports rapid
 diagnosis and capacity planning through
 historical data.
 Turn on   diagnostic settings   for Virtual WAN hub, VPN
 gateway, and ExpressRoute gateway resources. Collect logs for
 GatewayDiagnosticLog, TunnelDiagnosticLog,
 RouteDiagnosticLog, and IKEDiagnosticLog categories. Send
 logs to a Log Analytics workspace for centralized analysis.
 Create operational dashboards by using   Azure dashboards   or
 workbooks   to visualize gateway status, connection counts,
 error trends, and throughput metrics. Set dashboard refresh
 intervals and time ranges for operational monitoring needs.
 Supports effective troubleshooting
 through detailed telemetry. Provides
 operational visibility by capturing
 gateway events and state transitions.
 Supports audit and compliance
 requirements through change
 documentation.
 Create   metric alert rules   for Virtual WAN gateway and hub
 resources. Set alert conditions for VPN gateway metrics, like
 TunnelEgressPacketDropCount,
 TunnelIngressPacketDropCount, and TunnelBandwidth
 thresholds. Set ExpressRoute gateway alerts for
 BitsInPerSecond and BitsOutPerSecond when they approach
 circuit capacity.
 Create Virtual WAN hub alerts for PacketCount drops and
 RoutingState changes that indicate routing propagation
 problems. Create   action groups   that specify notification
 methods, like email, SMS, or webhook. Assign recipients based
 on alert severity.
 Set the alert evaluation frequency and lookback window to
 balance detection latency with alert accuracy. This approach
 prevents excessive false positives and maintains timely
 problem detection.
 Minimizes business impact through
 rapid detection of connectivity or
 performance problems. Provides early
 warning before critical failures. Supports
 root cause analysis and proactive
 capacity planning through historical
 alert data.
 Use the   Azure Network Watcher connection monitor   for
 automated connectivity testing across Virtual WAN
 infrastructure. Define test groups with source and destination
 endpoints that cover hub-to-hub, hub-to-spoke, and on-
 premises paths.
 Continuous validation detects
 connectivity problems before they affect
 users. Automated testing validates all
 paths and identifies failures
 immediately.
Recommendation   Benefit
 Define test parameters, like Transmission Control Protocol
 (TCP) or Internet Control Message Protocol (ICMP), port
 numbers, probe frequency, and success thresholds. Set alert
 thresholds for test failures and latency that exceed acceptable
 limits. Integrate results with operational dashboards for
 continuous connectivity visibility.
 End-to-end testing verifies complete
 connectivity, including routing and
 network paths. This approach reduces
 mean time to detection (MTTD)
 compared to reactive user reporting.
 Create   Azure Automation   runbooks for repetitive Virtual WAN
 tasks. Examples include gateway scaling automation that
 monitors capacity metrics and updates configuration, VPN site
 management for bulk operations, and health validation that
 checks gateway status and routing tables.
 Invoke runbooks by using scheduled triggers for routine tasks
 or event-driven triggers based on Azure Monitor alerts.
 Use Azure Policy for drift detection and automatic
 remediation. Define policies that validate gateway SKU
 compliance, diagnostic settings, and network security rules.
 Set up   automatic remediation   by using DeployIfNotExists or
 Modify effects.
 Eliminates time-consuming repetitive
 tasks. Applies standards uniformly
 across hubs and gateways. Provides
 proactive maintenance and reactive
 responses to operational events.
 Maintains desired state through drift
 remediation and reduces
 misconfiguration risk.
 Define   customer-controlled maintenance   windows for VPN
 and ExpressRoute gateways. Define a maintenance schedule
 for a day of week, start time, and duration that aligns with
 low-traffic periods. Apply schedules to gateways individually
 or stagger them across hubs.
 Use phased deployment in your   CI/CD pipeline . Deploy to
 development and test environments first with connectivity
 validation. Then deploy to the first production hub. Monitor
 the hub for a period before you expand to the remaining
 hubs.
 Maintain rollback capability through IaC version control.
 Maintain previous configuration versions by using rollback
 tags in your Git repository. Deploy rollbacks by using previous
 ARM template versions and parameter files. Consider blue-
 green deployment patterns for instant traffic shifting.
 Predictable maintenance timing reduces
 unplanned disruption risk. Scheduling
 maintenance during planned periods
 allows coordination with application
 teams.
 Phased rollout detects problems in
 development before they affect
 production. Automated rollback
 supports immediate recovery, and blue-
 green patterns support instant traffic
 shifting.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 Performance Efficiency
The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency   for
 defining a baseline based on key performance indicators for Virtual WAN.
 Workload design checklist
 Conduct capacity planning for components:   Plan Virtual WAN capacity by assessing VPN
 and ExpressRoute gateways, hub routers, and routing infrastructure. Start by estimating
 VPN gateway throughput per tunnel because all active tunnels share the total gateway
 capacity.
 Monitor current utilization across gateways and hub routers to establish performance
 baselines. Use these baselines to project future capacity needs accurately. Include peak
 traffic scenarios, expected business growth, and planned site connections in your capacity
 plans.
 ＂
 Implement performance monitoring:   Implement performance monitoring for every
 Virtual WAN component to maintain optimal operation. Establish a performance baseline
 during normal operations to identify typical behavior and detect deviations.
 Monitoring data supports capacity planning initiatives and identifies optimization
 opportunities before performance degradation occurs. Tracking performance trends over
 time helps you predict future requirements and plan infrastructure changes proactively.
 ＂
 Design for scalable architecture:   Plan for horizontal scaling by adding hubs within regions
 when requirements exceed per-hub limits. Design routing infrastructure to support
 anticipated inter-hub and spoke-to-spoke traffic volumes while balancing performance
 requirements with cost considerations.
 Validate scaling effectiveness through performance monitoring and capacity utilization
 analysis to ensure that the architecture meets business needs as requirements evolve.
 ＂
 Establish performance testing practices:   Performance testing practices require deploying
 nonproduction Virtual WAN environments that match production configuration for
 validation. Test routing configurations, connectivity scenarios, and feature activation
 before production deployment to ensure optimal performance.
 Use testing to validate performance for branch-to-Azure, branch-to-branch, and virtual
 network-to-virtual network traffic patterns. Evaluate gateway performance under peak
 traffic and concurrent connection loads. Compare test results against performance targets
 ＂
Recommendation   Benefit
 Turn on native   Azure Monitor metrics   for the hub
 router, ExpressRoute gateway, and VPN gateway
 components. Collect throughput metrics,
 connection health indicators, bandwidth utilization,
 packet loss rates, and latency measurements with
 appropriate retention periods.
 Set the metric retention to support historical trend
 Identifies performance bottlenecks before they
 affect users. Supports capacity planning through
 historical data. Simplifies monitoring through
 native Azure Monitor integration.
 and baselines before you implement changes to prevent performance problems in
 production environments.
 Optimize hub placement for minimal latency:   Optimize hub placement by positioning
 hubs in regions close to user populations and branch office locations to minimize network
 latency. Optimize hub placement for dominant traffic patterns like branch-to-Azure,
 branch-to-branch, or virtual network-to-virtual network connectivity. Consider cross-
 region traffic requirements and inter-hub connectivity performance.
 ＂
 Optimize configurations for performance:   Evaluate gateway sizing strategies by assessing
 VPN and ExpressRoute gateway capacity against bandwidth requirements and traffic
 projections. Account for peak traffic scenarios and expected business growth when you
 choose appropriate gateway SKUs.
 Select IPsec encryption algorithms that balance security requirements with gateway CPU
 efficiency. Design routing path preferences to optimize business-critical traffic patterns.
 Consider the performance characteristics of different routing options, like hub-to-hub
 paths versus ExpressRoute paths for virtual network-to-virtual network scenarios.
 ＂
 Validate routing for performance troubleshooting:   Design operational procedures to
 verify route learning and propagation across hybrid network components. Document
 troubleshooting workflows for routing-related performance problems. Apply findings from
 routing incidents to improve monitoring and preventive measures.
 ＂
 Monitor and optimize capacity continuously:   Establish proactive practices that maintain
 performance as requirements evolve. Design a proactive capacity management approach
 that includes regular performance reviews. Plan capacity adjustments before utilization
 reaches limits to avoid negative performance impact. This approach aligns capacity
 optimization with business growth and changing connectivity patterns.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 analysis and capacity planning requirements. Create
 alert rules for critical performance thresholds
 including gateway throughput limits and hub
 capacity constraints.
 Set   routing infrastructure units   at hub deployment
 based on calculated inter-hub and spoke-to-spoke
 throughput requirements. Deploy multiple hubs
 within the same region when traffic volumes exceed
 single hub limits or when you need different routing
 configurations.
 Prevents bottlenecks in inter-hub and spoke-to-
 spoke connectivity. Supports expected traffic
 volumes without overprovisioning. Supports cost-
 effective performance with rightsized
 infrastructure.
 Identify the geographic distribution of users, branch
 offices, and on-premises datacenters to position
 hubs optimally for highest-volume and most critical
 traffic patterns. Test network path latency to validate
 region selection before deployment. Evaluate
 multiregion deployment when populations span
 large geographic areas.
 Minimizes network latency for users and
 applications. Improves application performance
 and user experience. Decreases network round-
 trip times for critical workloads.
 Set the   hub routing preference   to   ExpressRoute ,
 VPN Gateway , or   AS Path   based on primary
 connectivity type and performance requirements for
 spoke-to-spoke traffic. Select   ExpressRoute   when
 ExpressRoute circuits provide lower latency paths
 between spoke virtual networks.
 Test the selected routing preference in a
 nonproduction environment before production
 deployment.
 Reduces latency for critical connectivity scenarios.
 Provides efficient traffic path selection. Improves
 throughput efficiency for inter-hub and spoke
 traffic.
 Set the GCMAES256 algorithm for both IPsec
 encryption and IPsec integrity parameters on site-
 to-site VPN connection   custom IPsec policies . Apply
 a custom IPsec policy with GCMAES256 settings to
 VPN connections during connection creation.
 Reduces CPU overhead on VPN gateways and
 supports higher throughput on VPN site-to-site
 connections. Maintains security and maximizes
 gateway capacity utilization for improved
 performance.
 Monitor   virtual hub effective routes   in hub routing
 tables. Verify that expected routes are present and
 learned correctly from connected resources. Monitor
 VM network interface card (NIC) effective routes to
 confirm that VMs receive correct routes from Virtual
 WAN hubs.
 Verify that route advertisements from on-premises
 BGP routers reach Virtual WAN hubs with expected
 metrics. Create Azure Monitor alerts for routing
 Identifies routing problems before they affect
 users and reduces mean time to resolution (MTTR)
 for connectivity and performance problems.
 Prevents performance degradation from routing
 misconfigurations through proactive monitoring.
Recommendation   Benefit
 anomalies, like missing expected routes or route
 metric changes.
 Monitor   VPN Gateway   throughput metrics and
 ExpressRoute gateway   throughput metrics. Track
 utilization against gateway SKU capacity limits.
 Monitor connection counts, packet rates per second,
 and active tunnel metrics to identify capacity
 constraints.
 Establish utilization threshold alerts at 70% capacity
 to trigger gateway resizing evaluation. Resize
 gateway SKUs when sustained utilization exceeds
 80% capacity or during performance degradation.
 Proactive capacity management maintains
 network performance as usage grows. Maintains
 consistent connection speeds and application
 response times as traffic patterns change.
 Early detection at 70% capacity provides time to
 plan gateway upgrades during scheduled
 maintenance windows. Prevents sudden decreases
 in performance that force emergency changes and
 disrupt users. Monitoring connection counts and
 packet rates helps you find capacity trends before
 they become problems.
 Azure provides an extensive set of built-in policies related to Virtual WAN and its
 dependencies. Some of the preceding recommendations can be audited through Azure Policy.
 For example, you can check whether:
 Azure Firewall protects virtual hubs for centralized security inspection.
 VPN gateways avoid using the Basic SKU because it lacks reliability and performance
 features.
 Point-to-site VPN connections use Microsoft Entra ID authentication for enhanced
 security.
 For comprehensive governance, review the   Azure Policy built-in definitions for Virtual WAN   and
 other policies that might affect network infrastructure security.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Foundational architecture that demonstrates the key recommendations:   Hub-spoke network
 topology that uses Virtual WAN .
 Azure Policy
 Azure Advisor recommendations
 Example architecture
Virtual WAN FAQ
 Training: Introduction to Virtual WAN
 Virtual WAN partners, regions, and locations
 Last updated on   02/02/2026

---
## 🔗 Related Context Links

* **Pillars**: [Reliability](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/reliability.md) | [Security](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/security.md) | [Performance Efficiency](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/performance_efficiency.md)
* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
