---
title: "Architecture strategies for using availability"
date: "03/16/2026"
source_range: "L49569-L50488"
---

# Architecture strategies for using availability

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L49569-L50488)

 Related links
Architecture strategies for using availability
 zones and regions
 09/09/2025
 This guide describes recommendations for determining when to deploy workloads across
 availability zones or regions.
 When you design a solution for Azure, you need to decide whether to deploy across multiple
 availability zones in a region or deploy into multiple regions. This decision affects your
 solution's reliability, cost, and performance, and your team's ability to operate the solution. This
 guide provides information about the key business requirements that influence your decision,
 the approaches that you can consider, the trade-offs involved in each approach, and the effect
 of each approach on the core pillars of the Azure Well-Architected Framework.
 The Azure regions that you use for your solution are a critical choice. The   Select Azure Regions
 guide   describes how to select and operate in multiple geographic regions. How you use
 regions and availability zones within your solution also affects several pillars of the Well-
 Architected Framework:
 Reliability:   Your deployment approach can help you mitigate various types of risks. In
 general, by spreading your workload across a more geographically distributed area, you
 can achieve higher resiliency.
 Cost Optimization:   Some architectural approaches require you to deploy more resources
 than other approaches, which can increase your resource costs. Other approaches involve
 sending data across geographically separated availability zones or regions, which might
 incur network traffic charges. It's also important to consider the ongoing cost of
 managing your resources, which is often higher when you have comprehensive business
 requirements.
 Performance Efficiency:   Availability zones are connected together through a high-
 bandwidth, low-latency network link. This link is sufficient for most workloads to enable
 synchronous replication and communication across the zones. However, if you test your
 workload and determine that it's sensitive to network latency across zones, you might
 need to consider physically locating your workload's components close together to
 minimize latency when they communicate.
 Operational Excellence:   A complex architecture takes more effort to deploy, configure,
 and manage. For a highly available solution, you might also need to plan how to fail over
 to a secondary set of resources. Failover, failback, and transparently redirecting your
 traffic can be complex, especially when manual steps are required. It's a good practice to
automate your deployment and management processes. For more information, see the
 Operational Excellence pillar guides, including   OE:05 Infrastructure as code ,   OE:09 Task
 automation ,   OE:10 Automation design , and   OE:11 Deployment practices .
 The Security pillar applies regardless of how you design your solution. Usually, decisions about
 whether and how you use availability zones and regions doesn't change your security posture.
 Azure applies the same security rigor to every region and availability zone.
 Definitions
 Term   Definition
 Active-active   An architecture in which multiple instances of a solution actively process requests at
 the same time.
 Active-passive   An architecture in which one instance of a solution is designated as the   primary   and
 processes traffic, and one or more   secondary   instances are deployed to serve traffic
 if the primary instance is unavailable.
 Asynchronous
 replication
 A data replication approach in which data is written and committed to one location.
 At a later time, the changes are replicated to another location.
 Availability zone   A separated group of datacenters within a region . Each availability zone is
 independent of the other availability zones and has its own power, cooling, and
 networking infrastructure.   Many regions support availability zones .
 Datacenter   A facility that contains servers, networking equipment, and other hardware to
 support Azure resources and workloads.
 Locally redundant
 deployment
 A deployment model in which a resource is deployed into a single region without
 reference to an availability zone. In a region that supports availability zones, the
 resource might be deployed in any of the region's availability zones.
 Multi-region   A deployment model in which resources are deployed into multiple Azure regions.
 > [!TIP]
 For many production workloads, a   zone-redundant deployment   provides the best
 balance of trade-offs. You can extend this approach with   asynchronous data backup to
 another region . If you aren't sure which approach to select, start with this type of
 deployment.
 Consider other workload approaches when you need the specific benefits that those
 approaches provide, but be aware of the trade-offs.
 ﾉ   Expand table
Term   Definition
 deployment
 Paired regions   A relationship between two Azure regions.   Some Azure regions   are connected to
 another defined region to enable specific types of multi-region solutions.   Newer
 Azure regions aren't paired .
 Region   A geographic perimeter that contains a set of datacenters.
 Region
 architecture
 The specific configuration of the Azure region, including the number of availability
 zones and whether the region is paired with another region.
 Synchronous
 replication
 A data replication approach in which data is written and committed to multiple
 locations. Each location must acknowledge completion of the write operation
 before the overall write operation is considered complete.
 Zonal (pinned)
 deployment
 A deployment model in which a resource is deployed into a specific availability
 zone.
 Zone-redundant
 deployment
 A deployment model in which a resource is deployed across multiple availability
 zones. Microsoft manages data synchronization, traffic distribution, and failover if a
 zone experiences an outage.
 Azure has many datacenters around the world. An Azure   region   is a geographic perimeter that
 contains a set of datacenters. You need to have a complete understanding of Azure regions
 and availability zones.
 Azure regions have various configurations, which are also known as   region architectures .
 Many Azure regions provide   availability zones , which are separate groups of datacenters.
 Within a region, availability zones are close enough to have low-latency connections to other
 availability zones but far enough apart to reduce the likelihood that more than one zone is
 affected by local outages or weather. Availability zones have independent power, cooling, and
 networking infrastructure. They're designed so that if one zone experiences an outage, the
 remaining zones can continue to support regional services, capacity, and high availability.
 The following diagram shows several example Azure regions. Regions 1 and 2 support
 availability zones.
 Understand how regions and availability zones are
 organized in Azure
If you deploy into an   Azure region that contains availability zones , you can use multiple
 availability zones together. By using multiple availability zones, you can keep separate copies of
 your application and data within separate physical datacenters in a large metropolitan area.
 There are two ways to use availability zones in a solution:
 Zonal resources   are pinned to a specific availability zone. You can combine multiple zonal
 deployments across different zones to meet high reliability requirements. You're
 responsible for managing data replication and distributing requests across zones. If an
 outage occurs in a single availability zone, you're responsible for failover to another
 availability zone.
 Zone-redundant resources   are spread across multiple availability zones. Microsoft
 manages the distribution of requests and the replication of data across zones. If an
 outage occurs in a single availability zone, Microsoft manages failover automatically.
 Azure services support one or both of these approaches. Platform as a service (PaaS) solutions
 typically support zone-redundant deployments. Infrastructure as a service (IaaS) solutions
 typically support zonal deployments. For more information about how Azure services work with
 availability zones, see   Azure services with availability zone support .
 Microsoft tries to use approaches that are the least disruptive during service update
 deployments. For example, Microsoft aims to deploy updates to a single availability zone at a
 time. This approach can reduce the impact that updates might have on an active workload
 because the workload can continue to run in other zones while the update is in process.
 However, it's ultimately the workload team's responsibility to ensure that their workload
 continues to function during platform upgrades. For example, when you use   virtual machine
 scale sets with the flexible orchestration mode , or most Azure PaaS services, Azure intelligently
 places your resources to reduce the impact of platform updates. Consider   overprovisioning ,
 which is deploying more instances of a resource, so that some instances remain available while
other instances are upgraded. For more information about how Azure deploys updates, see
 Advance safe deployment practices   .
 Many regions also have a   paired region . Paired regions support certain types of multi-region
 deployment approaches. Some newer regions have   multiple availability zones and don't have a
 paired region . You can still deploy multi-region solutions into these regions, but the
 approaches that you use might be different.
 For more information about how Azure uses regions and availability zones, see   Azure regions
 and availability zones .
 The   shared responsibility principle   describes how responsibilities are divided between the
 cloud provider and you. Depending on the type of services that you use, you might take on
 more or less responsibility for operating the service.
 Microsoft provides availability zones and regions to give you flexibility in how you design your
 solution to meet your requirements. When you use managed services, Microsoft takes on more
 of the management responsibilities for your resources. These responsibilities might include
 data replication, failover, failback, and other tasks related to operating a distributed system.
 Your own code needs to follow   recommended practices and design patterns for handling
 failures gracefully . These practices are especially important during failover operations, such as
 operations that happen when an availability zone or region failover occurs, because failover
 between zones or regions often requires your application to retry connections to services.
 To make an informed decision about how to use availability zones and regions in your solution,
 you need to understand your requirements. Discussions between solution designers and
 business stakeholders should drive these requirements.
 Different organizations have varying degrees of risk tolerance. Even within a single
 organization, risk tolerance often differs by workload. Most workloads don't require extremely
 high availability. However, some workloads are so critical that it's worth mitigating even
 unlikely risks, such as major natural disasters that affect a wide geographic area.
 The following table lists a few of the common risks that you should consider in a cloud
 environment.
 Understand shared responsibilities
 Identify key business and workload requirements
 Risk tolerance
Risk   Examples   Likelihood
 Hardware
 outage
 - Problem with hard disk or networking equipment
 - Host reboots
 High. Any resiliency strategy
 should account for these risks.
 Datacenter
 outage
 - Power, cooling, or network failure across an entire
 datacenter
 - Natural disaster in one part of a metropolitan area
 Medium
 Region
 outage
 - Major natural disaster that affects a wide
 geographical area
 - Network or service problem that makes one or
 more Azure services unavailable in an entire region
 Low
 It's ideal to mitigate every possible risk for every workload. However, this approach isn't
 practical or cost effective. It's important to have an open discussion with business stakeholders
 so that you can make informed decisions about the risks that you should mitigate.
 It's important to understand the resiliency requirements for your workload, including the
 recovery time objective (RTO) and recovery point objective (RPO). These objectives help you
 decide which approaches to rule out. If you don't have clear requirements, you can't make an
 informed decision about which approach to follow. For more information, see   Architecture
 strategies for identifying and rating flows .
 You should understand your solution's expected uptime service-level objective (SLO). For
 example, you might have a business requirement that your solution needs to meet 99.9%
 ﾉ   Expand table
 > [!TIP]
 Regardless of reliability targets, all workloads must have some mitigation for disaster
 recovery (DR). If your workload demands high reliability targets, then your mitigation
 strategies should be comprehensive and you should reduce the risk of even low-likelihood
 events. For other workloads, make an informed decision on which risks are acceptable and
 which risks need mitigation.
 Resiliency requirements
 Service-level objectives
uptime.
 Azure provides service-level agreements (SLAs) for each service. An SLA indicates the level of
 uptime that you should expect from the service and the conditions that you need to meet to
 achieve that expected SLA. However, remember that the way an Azure SLA defines service
 availability might not always align with how you assess the health of your workload.
 Your architectural decisions affect your solution's   composite SLO . In general, the more
 redundancy that you build into your solution, the higher your SLO is likely to be. Many Azure
 services provide higher SLAs when you deploy services in a zone-redundant or multi-region
 configuration. Review the SLAs for each of the Azure services that you use to ensure that you
 understand how to maximize the resiliency and SLA of the service.
 Some organizations place restrictions on the physical locations into which their data can be
 stored and processed. Sometimes these requirements are based on legal or regulatory
 standards. In other scenarios, an organization might decide to adopt a data residency policy to
 avoid customer concerns. If you have strict data residency requirements, you might need to use
 a single-region deployment or use a subset of Azure regions and services.
 By understanding where your users are located, you can make an informed decision about how
 to optimize latency and reliability for your needs. Azure provides many options to support a
 geographically dispersed user base.
 If your users are concentrated in one area, a single-region deployment can simplify your
 operational requirements and reduce your costs. However, you need to consider whether a
 single-region deployment meets your reliability requirements. For mission-critical applications,
 you should still use a multi-region deployment even if your users are colocated.
 If your users are geographically dispersed, it might make sense to deploy your workload across
 multiple regions. Azure services provide different capabilities to support a multi-region
 deployment, and you can use the global Azure footprint to improve your user experience and
 Data residency
 > [!NOTE]
 Avoid making unfounded assumptions about your data residency requirements. If you
 need to comply with specific regulatory standards, verify what those standards actually
 specify.
 User location
bring your applications into closer proximity to your user base. You might use the   Deployment
 Stamps pattern   or the   Geodes pattern , or replicate your resources across multiple regions.
 Even if your users are in different geographical areas, consider whether you need a multi-
 region deployment. Consider whether you can achieve your requirements within a single
 region by using global traffic acceleration, like the acceleration that   Azure Front Door   provides.
 If you operate under a constrained budget, it's important to consider the costs involved in
 deploying redundant workload components. These costs can include extra resource charges,
 networking costs, and the operational costs of managing more resources and a more complex
 environment.
 It's a good practice to avoid unnecessary complexity in your solution architecture. The more
 complexity that you introduce, the harder it becomes to make decisions about your
 architecture. Complex architectures are harder to operate, harder to secure, and often less
 performant. Ensure that you follow the   principle of simplicity .
 By providing regions and availability zones, Azure enables you to select a deployment
 approach that fits your needs. Each approach provides specific benefits and incurs associated
 costs.
 To illustrate the deployment approaches that you can use, consider an example scenario.
 Suppose that you want to deploy a new solution that includes an application that writes data
 to some sort of storage.
 This example isn't specific to any specific Azure services. It's intended to provide an example
 for illustrating fundamental concepts.
 There are multiple ways to deploy this solution. Each approach provides a different set of
 benefits and incurs different costs. At a high level, you can consider a   locally redundant ,   zonal
 (pinned) ,   zone-redundant , or   multi-region   deployment. The following table summarizes some of
 the pillar concerns.
 Budget
 Complexity
 Example scenario
Pillar   Locally redundant   Zonal (pinned)   Zone-redundant   Multi-region
 Reliability   Low reliability   Depends on
 approach
 High or very high
 reliability
 High or very high
 reliability
 Cost
 Optimization
 Low cost   Depends on
 approach
 Moderate cost   High cost
 Performance
 Efficiency
 Acceptable
 performance (for
 most workloads)
 High
 performance
 Acceptable
 performance (for
 most workloads)
 Depends on
 approach
 Operational
 Excellence
 Low operational
 requirements
 High operational
 requirements
 Low operational
 requirements
 High operational
 requirements
 The following table summarizes some of the approaches that you can use and how they affect
 your architecture.
 Architectural concern   Locally
 redundant
 Zonal (pinned)   Zone-redundant   Multi-region
 Compliance with data
 residency
 High   High   High   Depends on
 region
 Regional availability   All regions   Regions with
 availability zones
 Regions with
 availability zones
 Depends on
 region
 The rest of this article describes each of the approaches listed in the preceding table. The list of
 approaches isn't exhaustive. You might decide to combine multiple approaches or use different
 approaches in different parts of your solution.
 If you don't specify multiple availability zones or regions when you deploy your resources,
 Azure doesn't make any guarantees about whether the resources are deployed into a single
 datacenter or split across multiple datacenters in the region. In some scenarios, Azure might
 also move your resource between availability zones.
 ﾉ   Expand table
 ﾉ   Expand table
 Deployment approach 1: Locally redundant
 deployments
Most Azure resources are highly available by default, with high SLAs and built-in redundancy
 within a datacenter that the platform manages. However, from a reliability perspective, if any
 part of the region experiences an outage, there's a chance that your workload might be
 affected. If it is, your solution might be unavailable, or your data can be lost.
 For highly latency-sensitive workloads, this approach might also result in lower performance.
 Your workload components might not be colocated in the same datacenter, so you might
 observe some latency for intra-region traffic. Azure might also transparently move your service
 instances between availability zones, which might slightly affect performance. However, this dip
 in performance isn't a concern for most workloads.
 The following table summarizes some of the pillar concerns.
 Pillar   Impact
 Reliability   Low reliability.   Services are subject to outages if a datacenter fails. However, you can
 build an application to be resilient to other types of failures.
 Cost
 Optimization
 Lowest cost.   You only need to have a single instance of each resource, and you don't
 incur any inter-region bandwidth costs.
 Performance
 Efficiency
 -   For most workloads:   Acceptable performance.   This approach is likely to provide
 satisfactory performance.
 -   For highly latency-sensitive workloads:   Low performance.   Components might reside
 in different availability zones, so highly latency-sensitive components can experience
 lower performance.
 Operational
 Excellence
 High operational efficiency.   You only need to deploy and manage a single instance of
 each resource.
 The following table summarizes some of the concerns from an architectural perspective.
 ﾉ   Expand table
 ﾉ   Expand table
Architectural concern   Impact
 Compliance with data
 residency
 High.   When you deploy a solution that uses this approach, data is stored in
 the Azure region that you select.
 Regional availability   High.   This approach can be used in any Azure region.
 You can extend a locally redundant deployment by performing regular backups of your
 infrastructure and data to a secondary region. This approach adds an extra layer of protection
 to mitigate against an outage in your primary region.
 When you implement this approach, you need to carefully consider your RTO and RPO.
 Recovery time:   If a regional outage occurs, you might need to rebuild your solution in
 another Azure region, which affects your recovery time. Consider building your solution
 by using an infrastructure as code (IaC) approach so that you can quickly redeploy into
 another region if a major disaster occurs. Ensure that your deployment tools and
 processes are as resilient as your applications so that you can use them to redeploy your
 solution even if there's an outage. Plan for and rehearse the steps that are required to
 restore your solution back to a working state.
 Recovery point:   Your backup frequency determines the amount of data loss that you
 might experience, which is known as your   recovery point . You can typically control the
 frequency of backups so that you can meet your RPO.
 The following table summarizes some of the pillar concerns.
 Pillar   Impact
 Reliability   Moderate reliability.   Services are subject to outages if a datacenter fails. Data is backed
 up asynchronously to a geographically separated region, which reduces the effect of a
 full region outage by minimizing data loss. In a full region outage, you can manually
 Locally redundant deployments with backup across regions
 ﾉ   Expand table
Pillar   Impact
 restore operations into another region. However, recovery processes can be complex,
 and it can take time to manually restore into the other region.
 Cost
 Optimization
 Low cost.   Typically, adding a backup to another region costs only slightly more than
 deploying a locally redundant resource.
 Performance
 Efficiency
 -   For most workloads:   Acceptable performance.   This approach is likely to provide
 satisfactory performance.
 -   For highly latency-sensitive workloads:   Low performance.   Components might reside in
 different availability zones, so highly latency-sensitive components can experience lower
 performance.
 Operational
 Excellence
 During any outage within a region:   Low operational efficiency.   Failover is your
 responsibility and might require manual operations and redeployments.
 The following table summarizes some of the concerns from an architectural perspective.
 Architectural
 concern
 Impact
 Compliance with
 data residency
 Depends on region selection.   Data is primarily stored in the Azure region that you
 specify. However, you need to select another region to store your backups, so it's
 important that you select a region that's compatible with your data residency
 requirements.
 Regional
 availability
 High.   You can use this approach in any Azure region.
 In a   zonal   deployment, you specify that your resources should be deployed to a specific
 availability zone. This approach is sometimes known as a   zone-pinned   deployment.
 ﾉ   Expand table
 Deployment approach 2: Zonal (pinned)
 deployments
A zonal approach reduces the latency between your components. However, by itself, it doesn't
 increase the resiliency of your solution. To increase your resiliency, you need to deploy multiple
 instances of your components into multiple availability zones and decide how to route traffic
 between each instance. This example shows an   active-passive   traffic routing approach.
In the previous example, a load balancer is deployed across multiple availability zones. It's
 important to consider how you route traffic between instances in different availability zones
 because a zone outage might also affect the networking resources deployed into that zone.
 You might also consider using a global load balancer, like   Azure Front Door   or   Azure Traffic
 Manager , which isn't deployed into a region at all.
 When you use a zonal deployment model, you assume many responsibilities:
 You need to deploy resources to each availability zone, and configure and manage those
 resources individually.
 You need to decide how and when to replicate data between the availability zones, and
 then configure and manage the replication.
 You're responsible for distributing the requests to the correct resources, such as by using
 a load balancer. You need to ensure that the load balancer meets your resiliency
requirements. You also need to decide whether to use an active-passive or an active-
 active request distribution model.
 If an availability zone experiences an outage, you need to handle the failover to send
 traffic to resources in another availability zone.
 An active-passive deployment across multiple availability zones is sometimes known as   in-
 region DR   or   metro DR .
 The following table summarizes some of the pillar concerns.
 Pillar   Impact
 Reliability   -   When deployed in a single availability zone:   Low reliability.   A zonal deployment
 doesn't provide any resiliency to an outage in a datacenter or availability zone. You
 must deploy redundant resources across multiple availability zones to achieve high
 resiliency.
 -   When deployed in multiple availability zones:   High reliability.   Services can be made
 resilient to a datacenter or availability zone outage.
 Cost
 Optimization
 -   When deployed in a single availability zone:   Low cost.   A single-zone deployment
 requires only a single instance of each resource.
 -   When deployed in multiple availability zones:   High cost.   You deploy multiple instances
 of the resources, each of which are billed separately.
 Performance
 Efficiency
 High performance.   Latency can be very low when the components that serve a request
 are located in the same availability zone.
 Operational
 Excellence
 Low operational efficiency.   You need to configure and manage multiple instances of
 your service. You need to replicate data between availability zones. During an
 availability zone outage, failover is your responsibility.
 The following table summarizes some of the concerns from an architectural perspective.
 Architectural concern   Impact
 Compliance with data
 residency
 High.   When you deploy a solution that uses this approach, data is stored in
 the Azure region that you select.
 Regional availability   Regions with availability zones.   This approach is available in any region that
 supports   availability zones .
 ﾉ   Expand table
 ﾉ   Expand table
This approach is typically used for workloads that are based on virtual machines (VMs). For a
 complete list of services that support zonal deployments, see   Availability zone service and
 regional support .
 When you plan a zonal deployment, verify that the Azure services that you use are supported
 in the availability zones that you plan to use. To list which VM SKUs are available in each
 availability zone, see   Check VM SKU availability .
 When you use this approach, your application tier is spread across multiple availability zones.
 When requests arrive, a load balancer that's built into the service disperses the requests across
 the instances in each availability zone. The service itself spans availability zones. If an
 availability zone experiences an outage, the load balancer directs traffic to instances in the
 healthy availability zones.
 Your storage tier is also spread across multiple availability zones. Copies of your application's
 data are distributed across multiple availability zones via   synchronous replication . When the
 application makes a change to data, the storage service writes the change to multiple
 availability zones. The transaction is considered complete only when all of these changes are
 complete. This process ensures that each availability zone always has an up-to-date copy of the
 data. If an availability zone experiences an outage, another availability zone can be used to
 access the same data.
 > [!TIP]
 When you deploy a resource into a specific availability zone, you select the zone number.
 The sequence of zone numbers is different for each Azure subscription. If you deploy
 resources across multiple Azure subscriptions, verify the zone numbers that you should
 use in each subscription. For more information, see   Physical and logical availability zones .
 Deployment approach 3: Zone-redundant
 deployments
A zone-redundant approach increases your solution's resiliency to problems like datacenter
 outages. However, because data is replicated synchronously, your application has to wait for
 the data to be written across multiple separate locations that might be in different parts of a
 metropolitan area. For most applications, the latency in inter-zone communication is negligible.
 However, for some highly latency-sensitive workloads, synchronous replication across
 availability zones might affect the application's performance.
 The following table summarizes some of the pillar concerns.
 Pillar   Impact
 Reliability   High reliability.   Services are resilient to an outage of a datacenter or availability zone.
 Data is synchronously replicated across availability zones with no delay.
 Cost
 Optimization
 Moderate cost.   Depending on the services that you use, you might incur some costs
 for higher service tiers to enable zone redundancy.
 Performance
 Efficiency
 -   For most workloads:   Acceptable performance.   This approach is likely to provide
 satisfactory performance.
 -   For highly latency-sensitive workloads:   Low performance.   Some components might
 be sensitive to latency because of inter-zone traffic or data replication time.
 Operational
 Excellence
 High operational efficiency.   You typically need to manage only a single logical
 instance of each resource. For most services, during an availability zone outage,
 failover is the responsibility of Microsoft and occurs automatically.
 The following table summarizes some of the concerns from an architectural perspective.
 ﾉ   Expand table
Architectural concern   Impact
 Compliance with data
 residency
 High.   When you deploy a solution that uses this approach, data is stored in
 the Azure region that you select.
 Regional availability   Regions with availability zones.   This approach is available in any region that
 supports   availability zones .
 This approach is possible with many Azure services, including Azure Virtual Machine Scale Sets,
 Azure App Service, Azure Functions, Azure Kubernetes Service (AKS), Azure Storage, Azure SQL,
 Azure Service Bus, and many other services. For a complete list of services that support zone
 redundancy, see   Availability zone service and regional support .
 You can extend a zone-redundant deployment by performing regular backups of your
 infrastructure and data to a secondary region. This approach gives you the benefits of a zone-
 redundant approach and adds a layer of protection to mitigate the extremely unlikely event of
 a full region outage.
 When you implement this approach, you need to carefully consider your RTO and RPO.
 Recovery time:   If a regional outage does occur, you might need to rebuild your solution
 in another Azure region, which affects your recovery time. Consider building your solution
 by using an IaC approach so that you can quickly redeploy into another region during a
 major disaster. Ensure that your deployment tools and processes are as resilient as your
 applications so that you can use them to redeploy your solution even if an outage occurs.
 Plan for and rehearse the steps required to restore your solution back to a working state.
 ﾉ   Expand table
 Zone-redundant deployments with backup across regions
Recovery point:   Your backup frequency determines the amount of data loss that you
 might experience, known as your   recovery point . You can typically control the frequency of
 backups to meet your RPO.
 The following table summarizes some of the pillar concerns.
 Pillar   Impact
 Reliability   Very high reliability.   Services are resilient to an outage of a datacenter or availability
 zone. For most services, data is replicated across zones automatically with no delay. Data
 is backed up asynchronously to a geographically separated region. This backup reduces
 the effect of a full region outage by minimizing data loss. After a full region outage, you
 can manually restore operations into another region. However, recovery processes can
 be complex, and it can take time to manually restore into the other region.
 Cost
 Optimization
 Moderate cost.   Typically, adding a backup to another region costs only slightly more
 than implementing zone redundancy.
 Performance
 Efficiency
 -   For most workloads:   Acceptable performance.   This approach is likely to provide
 satisfactory performance.
 -   For highly latency-sensitive workloads:   Low performance.   Some components might be
 sensitive to latency because of inter-zone traffic or data replication time.
 Operational
 Excellence
 -   During an availability zone outage:   High operational efficiency.   Failover is the
 responsibility of Microsoft and happens automatically.
 -   During a regional outage:   Low operational efficiency.   Failover is your responsibility and
 might require manual operations and redeployments.
 The following table summarizes some of the concerns from an architectural perspective.
 Architectural
 concern
 Impact
 Compliance with
 data residency
 Depends on region selection.   Data is stored primarily in the Azure region that you
 specify, but you need to select another region to store your backups. Select a
 > [!TIP]
 This approach often provides a good balance for all architectural concerns. If you aren't
 sure which approach to use, start with this type of deployment.
 ﾉ   Expand table
 ﾉ   Expand table
Architectural
 concern
 Impact
 region that's compatible with your data residency requirements.
 Regional
 availability
 Regions with availability zones.   This approach is available in any region that
 supports   availability zones .
 You can use multiple Azure regions together to distribute your solution across a wide
 geographical area. You can use this multi-region approach to improve your solution's reliability
 or to support geographically distributed users. By deploying into multiple regions, you also
 reduce the risk of encountering a temporary resource capacity constraint in a single region. If
 data residency is an important concern for your solution, carefully consider which regions that
 you use to ensure that your data is stored only in locations that meet your requirements.
 Multi-region architectures are complex, and there are many ways to design a multi-region
 solution. For some workloads, it makes sense to have multiple regions actively processing
 requests simultaneously (active-active deployments). For other workloads, it's better to
 designate one   primary region   and use one or more   secondary regions   for failover (active-
 passive deployments). This section focuses on the second scenario, in which one region is
 active and another is passive. For more information about active-active multi-region solutions,
 see   Deployment Stamps pattern   and   Geode pattern .
 Cross-region communication is much slower than intra-region communication. In general, a
 larger geographic distance between two regions incurs more network latency because of the
 longer physical distance that data needs to travel. For more information about the expected
 network latency when you connect between two regions, see   Azure network round-trip latency
 statistics .
 Cross-region network latency can significantly affect your solution design because you need to
 carefully consider how the extra latency affects data replication and other transactions. For
 many solutions, a cross-region architecture requires   asynchronous   replication to minimize the
 effect of cross-region traffic on performance.
 Deployment approach 4: Multi-region
 deployments
 Active and passive regions
 Data replication
When you implement asynchronous replication across regions, your application doesn't wait
 for all regions to acknowledge a change. After the change is committed in the primary region,
 the transaction is considered complete. The change is replicated to the secondary regions at a
 later time. This approach ensures that inter-region connection latency doesn't directly affect
 application performance. However, because of the delay in replication, a region-wide outage
 might result in some data loss. This data loss can occur because a region might experience an
 outage after a write is completed in the primary region but before the change is replicated to
 another region.
 The following table summarizes some of the pillar concerns.
 Pillar   Impact
 Reliability   High reliability.   The solution is resilient to an outage of a datacenter, an availability
 zone, or an entire region. Data is replicated but might not be synchronous, so some
 data loss is possible in a failover scenario.
 Cost
 Optimization
 High cost.   You need to deploy separate resources in each region, and each resource
 incurs deployment and maintenance costs. Data replication across regions might also
 incur significant costs.
 Performance
 Efficiency
 High performance.   Application requests don't require cross-region traffic, so traffic is
 typically low latency.
 Operational
 Excellence
 Low operational efficiency.   You need to deploy and manage resources across multiple
 regions. You're also responsible for failover between regions during a regional outage.
 The following table summarizes some of the concerns from an architectural perspective.
 Asynchronous data replication
 ﾉ   Expand table
Architectural
 concern
 Impact
 Compliance with
 data residency
 Depends on region selection.   This approach requires you to select multiple regions
 for your workload to run in. Choose regions that are compatible with your data
 residency requirements.
 Regional
 availability
 Many Azure regions   are paired.   Some Azure services use paired regions to
 replicate data automatically. If you run your workload in a   region that doesn't have
 a pair , you might need to use a   different approach to replicate your data .
 If you implement a synchronous multi-region solution, your application needs to wait for write
 operations to complete in each Azure region before the transaction is considered complete.
 The latency incurred by waiting for write operations depends on the distance between the
 regions. For many workloads, inter-region latency can make synchronous replication too slow
 to be useful.
 The following table summarizes some of the pillar concerns.
 Pillar   Impact
 Reliability   Very high reliability.   The solution is resilient to an outage of a datacenter, an
 availability zone, or an entire region. Data is always synced across regions. So even if an
 entire region fails, your data remains complete and available in another region.
 ﾉ   Expand table
 Synchronous data replication
 ﾉ   Expand table
Pillar   Impact
 Cost
 Optimization
 High cost.   You need to deploy separate resources in each region, and each resource
 incurs deployment and maintenance costs. Data replication across regions might also
 incur significant costs.
 Performance
 Efficiency
 Low performance.   Application requests require cross-region traffic. Depending on the
 distance between the regions, synchronous replication might add significant latency to
 requests.
 Operational
 Excellence
 Low operational efficiency.   You need to deploy and manage resources across multiple
 regions. You're also responsible for failover between regions during a regional outage.
 The following table summarizes some of the concerns from an architectural perspective.
 Architectural
 concern
 Impact
 Compliance with
 data residency
 Depends on region selection.   This approach requires you to select multiple regions
 for your workload to run in. Select regions that are compatible with your data
 residency requirements.
 Regional
 availability
 Many Azure regions   are paired.   Some Azure services use paired regions to
 replicate data automatically. If you run your workload in a   region that doesn't have
 a pair , you might need to use a   different approach to replicate your data .
 When you design a multi-region solution, consider whether the Azure regions that you plan to
 use are paired.
 You can create a multi-region solution even when the regions aren't paired. However, the
 approaches that you use to implement a multi-region architecture might be different. For
 example, in Storage, you can use geo-redundant storage (GRS) with paired regions. If GRS isn't
 available, consider using features like Storage   object replication , or design your application to
 write to multiple regions.
 You should combine multi-zone and multi-region statements if your business requirements
 demand such a solution. For example, you might deploy zone-redundant components into
 each region and also configure replication between the regions. For some solutions, this
 ﾉ   Expand table
 Region architectures
 Combine multi-zone and multi-region approaches
approach provides a very high degree of reliability. However, configuring this type of approach
 can be complicated and this approach can be expensive.
 It's important to understand the specific details of the Azure services that you use. For example,
 some Azure services require you to set up their availability zone configuration when you first
 deploy the resource, while other services support changing the deployment approach later.
 Similarly, some service features might not be available with every deployment approach.
 To learn more about the specific deployment options and approaches to consider for each
 Azure service, visit the   Reliability hub .
 This section describes some common use cases and the key requirements that you typically
 need to consider for each workload. For each workload, one or more suggested deployment
 approaches are provided, based on the requirements and approaches described in this article.
 Contoso, Ltd., is a large manufacturing company. The company is implementing a line-of-
 business (LOB) application to manage some components of its financial processes.
 Business requirements:   The information that the system manages is difficult to replace, so data
 needs to be persisted reliably. The architects need the system to incur as little downtime and
 data loss as possible. Contoso employees use the system throughout the workday, so high
 performance is important to avoid keeping team members waiting. Cost is also a concern
 because the finance team has to pay for the solution.
 Suggested approach:   Zone-redundant deployment with backup across regions   provides
 multiple layers of resiliency with high performance.
 ）   Important
 Mission-critical workloads   should use both multiple availability zones   and   multiple
 regions.
 How Azure services support deployment
 approaches
 Use case examples
 Line-of-business application for an enterprise
Fourth Coffee is a small business. The company is developing a new internal application that
 employees can use to submit timesheets.
 Business requirements:   For this workload, cost efficiency is a primary concern. Fourth Coffee
 evaluated the business impact of downtime and decided that the application doesn't need to
 prioritize resiliency or performance. The company accepts the risk that an outage in an Azure
 availability zone or region might make the application temporarily unavailable.
 Suggested approaches:
 Locally redundant deployment with backups across regions   has the lowest cost, but also
 has significant risks.
 Zone-redundant deployment with backup across regions   provides better resiliency, but at
 a slightly higher cost.
 Fabrikam, Inc., is migrating a legacy application from an on-premises datacenter to Azure. They
 plan to use an IaaS approach that's based on VMs. The application isn't designed for a cloud
 environment, and communication between the application tier and the database is very   chatty .
 Business requirements:   Performance is a priority for this application. Resiliency is also
 important, and the application must continue to work even if an Azure datacenter experiences
 an outage.
 Suggested approach:
 Fabrikam should first try a   zone-redundant deployment . They should verify that the
 performance meets their requirements.
 If the performance of the zone-redundant solution isn't acceptable, they should consider
 a   zonal (pinned) deployment, with passive deployments across multiple availability zones
 (in-region DR) .
 Lamna Healthcare Company is implementing a new electronic health record system on Azure.
 Business requirements:   Because of the nature of the data that this solution stores, data
 residency is critically important. Lamna operates under a strict regulatory framework that
 mandates that data must remain in a specific location.
 Internal application
 Legacy application migration
 Healthcare application
Suggested approaches:
 Multi-zone multi-region deployment , if there are multiple regions that fit Lamna's data
 residency requirements.
 If there's only a single region that suits their needs, they should consider a   zone-
 redundant deployment   or a   zone-redundant deployment with backup across regions   that
 provides a single-region solution.
 Woodgrove Bank runs its core banking operations from a large solution that's deployed to
 Azure.
 Business requirements:   This system is mission critical. Any outages can cause major financial
 impact for customers. As a result, Woodgrove Bank has very low risk tolerance. The system
 needs the highest level of reliability possible, and the architecture needs to mitigate the risk of
 any failures that can be mitigated.
 Suggested approach:   For a mission-critical system, they should use a   multi-zone multi-region
 deployment   and ensure that the regions fit the company's data residency requirements.
 Proseware, Inc., builds software that companies around the world use. The company's user
 base is widely distributed geographically.
 Business requirements:   Proseware needs to enable each of its customers to choose a
 deployment region that's close to the customer. Enabling this choice is important for latency
 and for the customers' data residency requirements.
 Suggested approaches:
 Multi-zone multi-region deployment   is typically a good choice for a software as a service
 (SaaS) provider, especially when it's used within the   Deployment Stamps pattern .
 Single-region   zone-redundant deployment   with a global traffic acceleration solution, like
 Azure Front Door .
 The following reference architectures and example scenarios are for multi-zone and multi-
 region solutions:
 Banking system
 Software as a service
 Next steps
Baseline highly available zone-redundant web application
 Highly available multi-region web application
 Multi-region N-tier application
 Multi-tier web application built for high availability and DR
 Use the following Azure services to implement solutions across multiple availability zones:
 Azure Site Recovery: Enable Azure VM DR between availability zones
 Azure NetApp Files: Understand cross-zone replication of Azure NetApp Files
 Azure Storage redundancy
Complete an Azure Well-Architected
 Review assessment
 Azure Well-Architected Review   is a self-assessment that helps a workload team examine a
 workload from the perspective of the Azure Well-Architected Framework. The assessment
 consists of approximately 60 questions based on the key recommendations from the Well-
 Architected Framework pillars. The tool can also integrate   Azure Advisor   recommendations for
 your workload's Azure subscription or resource group.
 Before starting the assessment, it is essential to prioritize the pillars according to your specific
 business needs. This approach helps you allocate your efforts more effectively and efficiently.
 Upon completion, you receive recommendations with links to supporting materials that help
 improve your workload's design. You can export these recommendations to integrate them
 into your operational processes for continuous workload improvement.
 Before you start the assessment process, familiarize yourself with these key terms.
 Term   Definition
 Brownfield workload   Existing workload that's already deployed and operational, which requires
 assessment as part of continuous improvement efforts.
 Greenfield workload   New workload in the initial design phase, where the assessment helps establish
 a baseline and guide design decisions.
 Software development
 lifecycle (SDLC)
 Structured process for planning, creating, testing, and deploying software
 systems where you integrate Well-Architected Framework recommendations.
 Technical debt   The estimated future cost of addressing shortcuts, suboptimal solutions, or
 known problems in a workload that you should address to maintain quality and
 prevent future problems.
 > [!TIP]
 The Azure Well-Architected Review assessment contains multiple sub assessments, be sure
 to select "Core Well-Architected Review" when prompted. This will allow you to evaluate
 your full workload, not just a specific technology.
 Terminology
 ﾉ   Expand table
For greenfield workloads, we recommend that you perform the assessment during the initial
 design process, entering the proposed decisions. The guidance then acts as a baseline and
 starts a feedback loop that you can use to refine the workload design as you make additional
 design decisions and periodically capture them in additional assessment milestones.
 Brownfield workloads should be examined as well, as part of the workload's continuous
 improvement cycle. Set a cadence, for example every four months, and use milestones to track
 how the workload design can continue to improve.
 After completing the assessment, the recommendations for your current milestone are
 available on the assessment's guidance page. Export these recommendations by selecting the
 Export to CSV   button. You can use the offline copy to share the recommendations and start
 prioritizing them. Although some teams might consider the CSV file sufficient, we recommend
 adding the recommendations to the workload's backlog so they can be integrated into the
 workload's software development lifecycle (SDLC).
 When to take the assessment
 Receive and integrate recommendations
 > [!TIP]
Workload owners and key stakeholders should prioritize the recommendations in accordance
 with the team's standard work prioritization process, factoring in the applicability of the
 recommendations and any tradeoffs associated with a specific design decision. For example,
 recommendations might be assigned to a specific owner, or a recommendation might be
 postponed or dismissed. Like all planned work, the recommendation should be tracked until
 it's resolved, as part of the workload's SDLC.
 Over time, the workload will evolve due to functionality changes, eliminating or accruing
 technical debt, and making tradeoffs. Use the milestone feature of the assessment to track this
 change over time, using the prior milestone as a baseline. You'll see the change over time in
 the   Azure Well-Architected Review . The workload's component of the subscription's   Azure
 Advisor   score will likely improve as well.
 The assessment is a collaborative effort that requires the active and honest participation
 of multiple experts and stakeholders within a workload. It is essential that all participants
 feel comfortable discussing shortcomings openly, without fear of repercussions, so the
 team avoids obscuring workload risks or misses opportunities for improvement.
 You should always sign in when you take assessments so that the tool can generate
 milestones.
 Select the Azure subscription or resource group that contains the biggest portion of your
 workload. Doing so helps ensure that only relevant Advisor recommendations are
 DevOps Tooling for Well-Architected Recommendation Process   provides example
 scripts that can help you create automation for backlog integration. These scripts show
 one way to import the recommendations from the Well-Architected Review CSV file into
 an existing Azure DevOps or GitHub organization.
 Prioritize and implement recommendations
 Monitor improvements
 Tips
 > [!WARNING]
 Assessments are tied to a Microsoft Learn profile. They can't be transferred to or
 accessed by other profiles.
included in exported CSV files. It's not possible to include more than one subscription or
 to exclude resource groups.
 Choose a meaningful name for the assessment, not the default value. The assessment's
 name should include the workload's name.
 Use meaningful milestone names to indicate when you're evaluating the workload.
 Use the notes feature on questions and on recommendations to capture any specifics
 that you want to discuss with the workload team.
 Rather than answering the 60 questions across all five pillars in one assessment, consider
 taking the assessment one pillar at a time, staggered by month. Be sure to include the
 name of the pillar in the assessment's name.
 Work with your   Microsoft partner   or your account team to learn how they can help you
 perform an assessment as a formal engagement. As part of that engagement, they can provide
 further details on the recommendations. These details can help you determine the applicability
 of recommendations and how to prioritize them for remediation.
 The Microsoft Assessments platform has multiple assessments that apply the Well-Architected
 Framework perspective to a narrower scope such as a specific technology or workload
 classification. You use these assessments as you are fine-tuning your design decisions for that
 specific technology or workload. Take these assessments in addition to the "Core Well-
 Architected Review" for a more complete evaluation of your design.
 Examples of other Well-Architected review assessments:
 AI workload
 Analytics
 Azure AI Search
 Azure Virtual Desktop workload
 Data Services
 SaaS workload
 To see all of the Well-Architected review assessments, use the   Microsoft Assessments browser .
 Get personalized support
 Specialized Well-Architected reviews
 Next step
Last updated on   03/16/2026

---
## 🔗 Related Context Links

* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
* **WAF README**: [WAF README](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)
