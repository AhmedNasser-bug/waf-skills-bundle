---
title: "Reliability tradeoffs"
date: "01/21/2026"
source_range: "L2033-L3321"
---

# Reliability tradeoffs

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L2033-L3321)

 Next steps
 Reliability tradeoffs
Reliability tradeoffs
 Article   •   10/10/2024
 A reliable workload consistently meets its defined reliability objectives. It should reach
 established resiliency targets, ideally by circumventing events that affect reliability.
 Realistically, however, a workload must tolerate and control the impact of such events
 and maintain operations at a predetermined level during active malfunction. Even
 during a disaster, a reliable workload must recover to a specific state within a given
 period of time, both of which are agreed upon among the stakeholders. An incident
 response plan that enables you to achieve rapid detection and recovery is vital.
 During the design phase of a workload, you need to consider how decisions based on
 the   Reliability design principles   and the recommendations in the   Design review checklist
 for Reliability   might influence the goals and optimizations of other pillars. Certain
 decisions might benefit some pillars but constitute a tradeoff for others. This article
 describes example tradeoffs that a workload team might encounter when designing
 workload architecture and operations for reliability.
 Tradeoff: Increased workload surface area.   The Security pillar prioritizes a
 reduced and contained surface area to minimize attack vectors and reduce the
 management of security controls.
 Reliability is often obtained through replication. Replication can occur at the
 component level, at the data level, or even at a geographic level. Replicas, by
 design, increase the surface area of a workload. From a security perspective, a
 reduced and contained surface area is preferred to minimize potential attack
 vectors and streamline the management of security controls.
 Similarly, disaster recovery solutions, like backups, increase a workload's surface
 area. However, they're often isolated from the workload's runtime. These solutions
 require the implementation of additional security controls, which might be specific
 to the disaster recovery approach.
 For the sake of reliability goals, additional components might be needed for the
 architecture, which increases the surface area. For example, a message bus might
 be added to make requests resilient through decoupling. This increased complexity
 increases the surface area of the workload by adding new components that need
 Reliability tradeoffs with Security
to be secured, possibly in ways that aren't already used in the system. Typically,
 these components are accompanied by additional code and libraries to support
 their use or general reliability patterns, which also increases application surface
 area.
 Tradeoff: Security control bypass.   The Security pillar recommends that all
 controls remain active in both normal and stressed systems.
 When a workload is experiencing a reliability event that's being addressed under
 active incident response, urgency might create pressure for workload teams to
 bypass security controls that are optimized for routine access.
 Troubleshooting activities can cause the team to temporary disable security
 protocols, leaving an already stressed system potentially exposed to additional
 security risks. There's also a risk that the security protocols won't be reestablished
 promptly.
 Granular implementations of security controls, like custom role-based access
 control assignments or narrow firewall rules, introduce configuration complexity
 and sensitivity, increasing the chance for misconfiguration. Mitigating this potential
 reliability impact by using broad rules erodes all three Zero Trust architecture
 principles.
 Tradeoff: Old software versions.   The Security pillar encourages a "get current,
 stay current" approach to vendor security patches.
 Applying security patches or software updates can potentially disrupt the target
 component, causing unavailability during the software change. Delaying or
 avoiding patching might avoid the potential reliability risks, but it leaves the
 system unprotected against evolving threats.
 The preceding consideration also applies to the workload's code. For example, it
 applies to application code that uses old libraries and containers that use old base
 images. If updating and deploying application code is viewed as an unmitigated
 reliability risk, the application is exposed to additional security risks over time.
 Tradeoff: Increased implementation redundancy or waste.   A cost-optimized
 workload minimizes underutilized resources and avoids over-provisioning resources.
 Reliability tradeoffs with Cost Optimization
Replication is a key strategy for reliability. Specifically, the strategy is to have
 enough replication to handle a given number of concurrent node failures. The
 tolerance for more concurrent node failures requires a higher replica count, which
 leads to increased costs.
 Over-provisioning is another technique for absorbing unexpected load on a
 system, such as during a failover event, that could otherwise lead to a reliability
 issue. Any excess capacity that's not utilized is considered wasteful.
 If a workload uses a disaster recovery solution that excessively satisfies the
 workload's recovery point and time objectives, the excess leads to higher costs
 because of waste.
 Workload deployments themselves are a potential source for reliability impact, and
 that impact is often mitigated by redundancy at deployment time via a
 deployment strategy like blue/green. This transient duplication of resources during
 safe deployment typically increases the overall cost of the workload during those
 periods. Costs increase with frequency of deployments.
 Tradeoff: Increased investment in operations that aren't aligned with
 functional requirements.   One approach to cost optimization is evaluating the value
 that's provided by any deployed solution.
 To achieve reliability, a system requires observability. Monitoring systems require
 observability data transfer and collection. As monitoring capabilities increase, the
 frequency and volume of data increase, leading to additional costs.
 Reliability affordances in workloads necessitate testing and drills. Designing and
 running tests takes time and potentially specialized tooling, which incurs costs.
 Workloads with high reliability targets often have a rapid response process that
 requires technical team members to be part of a formal on-call rotation. This
 process incurs additional personnel costs and lost opportunity costs because of
 attention that could be directed elsewhere. It also incurs potential tooling costs for
 management of the process.
 Support contracts with technology providers are a key component of a reliable
 workload. Support contracts that aren't utilized because the level of support is
 over-provisioned incur waste.
 Reliability tradeoffs with Operational Excellence
Tradeoff: Increased operational complexity.   Operational Excellence, like
 Reliability itself, prioritizes simplicity.
 Reliability usually increases the complexity of a workload. As the complexity of a
 workload increases, the operational elements of the workload can also increase to
 support the added components and processes in terms of deployment
 coordination and configuration surface area.
 Having a comprehensive monitoring strategy for a workload is a key part of
 operational excellence. Introducing additional components into an architecture to
 implement reliability design patterns results in more data sources to manage,
 increasing the complexity of implementing distributed tracing and observability.
 Using multiple regions to overcome single region resource capacity constraints
 and/or implement an active/active architecture increases the complexity of the
 workload's operational management. This complexity is introduced by the need to
 manage multiple regions and the need to manage the data replication between
 them.
 Tradeoff: Increased effort to generate team knowledge and awareness.   The
 Operational Excellence pillar recommends keeping and maintaining a
 documentation repository for procedures and topologies.
 As a workload becomes more robust through the addition of reliability
 components and patterns, it takes more time to maintain operational procedures
 and artifact documentation.
 Training becomes more complex as the number of components in the workload
 increases. This complexity affects the time required for onboarding. The complexity
 also increases the knowledge that's needed to track product roadmaps and the
 latest service-level guidance.
 Tradeoff: Increased latency.   Performance Efficiency requires a system to
 achieve performance targets for user and data flows.
 Reliability tradeoffs with Performance
 Efficiency
Reliability patterns often incorporate data replication to survive replica
 malfunction. Replication introduces additional latency for reliable data-write
 operations, which consumes a part of the performance budget for a specific user
 or data flow.
 Reliability sometimes employs various forms of resource balancing to distribute or
 redistribute load to healthy replicas. A dedicated component that's used for
 balancing usually affects the performance of the request or process that's being
 balanced.
 Distributing components across geographical boundaries or availability zones to
 survive a scoped impact introduces network latency in the communication
 between components that span those availability boundaries.
 Extensive processes are used to observe the health of a workload. Although
 monitoring is critical for reliability, instrumentation can affect system performance.
 As observability increases, performance might decrease.
 Tradeoff: Increased over-provisioning.   The Performance Efficiency pillar
 discourages over-provisioning, instead recommending the use of just enough
 resources to satisfy demand.
 Automatic scaling operations aren't instantaneous and therefore can't reliably
 handle a sudden and dramatic spike in demand that can't be shaped or smoothed.
 Therefore, over-provisioning via either larger instances or more instances is a
 critical reliability tactic to account for the lag between demand signal and supply
 creation to help absorb bursts. Unused capacity counters the goals of performance
 efficiency.
 Sometimes a component can't be scaled in reaction to demand, and that demand
 isn't fully predictable. Using large instances to cover the worst case leads to over-
 provisioning waste in situations that are outside that use case.
 Explore the tradeoffs for the other pillars:
 Security tradeoffs
 Cost Optimization tradeoffs
 Operational Excellence tradeoffs
 Performance Efficiency tradeoffs
 Related links
Feedback
 Was this page helpful?      Yes      No
Reliability Maturity Model
 07/14/2025
 The reliability journey is a step-by-step process where each stage builds on the previous one to
 ensure systems stay available and meet user expectations. This maturity model is intended to
 help you assess your current state and offer a structured path for improvement.
 The foundation begins by bootstrapping basic reliability capabilities offered by Azure by using
 built-in Azure reliability features like zone redundancy for immediate improvements without
 extensive optimization overhead.
 Counterintuitively, the way to achieve high reliability is to accept failures are inevitable. Rather
 than trying to prevent every issue, it's more effective to plan how your system will respond
 when problems occur. Your business requirements help determine which risks are worth
 addressing proactively. Teams invest in advanced monitoring capabilities with structured
 observability, extend failure mitigation to include application-level concerns, and begin testing
 resiliency measures.
 Next, teams integrate business insights with technical skills. Teams implement health modeling,
 conduct failure mode analysis, and prepare comprehensive disaster recovery plans. This stage
 ensures accountability through measurable objectives and systematic preparation for various
 failure scenarios.
 After the system is live, the emphasis moves to managing the challenges of production
 environments, including change management and dealing with data growth and operational
 complexity, and how these affect your system's reliability.
 The final level runs indefinitely, and staying resilient is its goal. This level represents the
 evolution beyond technical controls to architectural adaptability. This level focuses on enabling
 systems to withstand new and unforeseen risks as workloads evolve and grow.
 The model is structured into five distinct maturity levels, each with a primary goal and a set of
 core strategies. Use the tabbed views below to explore each level. Be sure to also review the
 highlighted tradeoffs and associated risks as you progress.
 Establish a solid groundwork for resiliency in workload infrastructure and
 operations, rather than spending time on optimization tasks.
 Level 1 of the maturity model is designed to help workload teams build a strong
 foundation for system reliability. The focus is on bootstrapping, which is the process of
 Level 1: Get resilient
setting up the basics for future reliability decisions. This stage mostly involves functional
 implementation with minor extensions to current practices.
 This stage includes researching, gaining insights, and creating an inventory of your
 systems. It also uses built-in reliability features on Azure, like enabling zone redundancy
 for immediate improvements.
 By establishing these basics, you can prepare your team to advance through the levels of
 the reliability maturity model to progressively enhance your system's resilience and
 performance.
 Key strategies
 This strategy is fundamentally a   build   versus a   buy or rely   approach. The decision depends
 on how much responsibility is manageable at this stage while still supporting future
 development. You want to use resources that are relevant to the workload, but you should
 always explore opportunities to offload their maintenance. Here are some classic use cases
 where you might want to apply this approach.
 Offload responsibilities to the cloud platform   by choosing platform as a service
 (PaaS) solutions. They provide ready-made solutions for common resiliency needs
 like replication, failover, and backup stores. When you take this approach, the cloud
 provider handles hosting, maintenance, and resilience improvements.
 For example, the cloud provider replicates data across multiple compute nodes and
 distributes the replicas across availability zones. If you build your own solution on
 virtual machines (VMs), you need to manage these aspects yourself, which can be
 time-consuming and complex.
 Offload responsibilities for operations   that aren't directly tied to the workload's
 business objectives. Some specialized operations, such as database management and
 Evaluate opportunities to offload operational responsibility ＂
 Identify the critical user and system flows ＂
 Select the right design model, resources, and features ＂
 Deploy with a basic level of redundancy ＂
 Enable metrics, logs, and traces to monitor flows ＂
 Start building a failure mitigation playbook ＂
 Add mechanisms to recover from transient failures ＂
 Run basic tests ＂
 ✓   Evaluate opportunities to offload operational responsibility
security, can potentially affect the reliability of your workload. Explore the possibility
 of having experienced teams, technology, or both handle those tasks.
 For example, if your team doesn't have database expertise, use managed services to
 help shift the responsibility to the provider. This approach can be useful when you
 start out because it allows your team to focus on the functionality of the workload.
 Many enterprises have shared, centrally managed services. If platform teams are
 available, use them to handle these operations. However, this approach might add
 dependencies and organizational complexity.
 Alternatively, if your team has the right expertise, you might make an explicit
 decision to use their skills and select services that don't include management
 capabilities.
 Offload responsibilities to non-Microsoft vendors.   Choose off-the-shelf products as
 the starting point. Build customized solutions only when they contribute to your
 workload's business value.
 Risk:   If the   buy or rely   option partially fulfills your requirements, you might need
 to implement custom extensions. This method can result in a "customization lock-in"
 situation, where updates and modernization become impractical. Regularly review
 your requirements and compare them with the solution's capabilities. Develop an exit
 strategy for when there is a significant deviation between the two.
 The opposite scenario is also a risk. Although the   buy or rely   option might seem
 simpler at first, it might require re-evaluation and redesign later if the limitations of
 the PaaS service, vendor solution, or platform-owned resources don't meet the
 necessary granularity or level of autonomy needed for the workload.
 Breaking down the workload into flows is crucial at this stage. Focus on   user   and   system
 flows. User flows determine user interactions, and system flows determine communication
 between workload components that aren't directly associated with user tasks.
 For example, in an e-commerce application, customers perform front-end activities like
 browsing and ordering. Meanwhile, back-end transactions and system-triggered processes
 fulfill user requests and handle other tasks. Those distinct flows are part of the same
 system, but they involve different components and serve different purposes.
 Start building a catalog of flows at this stage. Observe user interactions and component
 communication. List and categorize flows, define their start and end points, and note
 ✓   Identify the critical user and system flows
dependencies. Document outcomes and exceptions by using diagrams for clarity. This
 catalog can serve as an important tool for the initial conversation with business
 stakeholders to identify the most important aspects from their perspective. This
 conversation can inform the first level of prioritization.
 Classify a flow as critical by evaluating the risk and impact on primary business activities. If
 you expect an outage, graceful degradation focuses on maintaining these critical flows. In
 the e-commerce example, critical flows include product searches, adding items to the cart,
 and checkout because these tasks are essential for business. Other processes, like
 updating product data and maintaining product images, aren't as critical. Ensure that
 critical flows remain operational during an outage to prevent revenue loss by allowing
 users to continue searching for products and adding items to the cart.
 For more information, see   Azure Well-Architected Framework: Optimize workload design
 by using flows .
 You should apply this strategy at the following levels:
 Architecture:   The workload design should account for reliability expectations at
 various infrastructure layers. Your initial decisions might be the choice between
 containerization or PaaS for hosting the application. Or, you might consider
 networking setups like hub and spoke or a single virtual network.
 You should also set boundaries that create segmentation based on functionality. For
 example, instead of hosting everything on one VM with a single-zone virtual disk,
 consider splitting compute and data storage and using dedicated services.
 > [!NOTE]
 A business process can be critical even if it's not time sensitive. Time criticality is a key
 factor. For example, meeting auditing requirements is a critical process, but you might
 not need to present data for an audit immediately. The process remains important,
 but its reliability isn't time critical because recovery within a few hours is acceptable.
 ✓   Select the right design model, resources, and features
 Ｕ   Caution
 In migration scenarios, adopting a lift-and-shift approach without reviewing new
 opportunities can lead to missed benefits and inefficiencies. It's important to
Azure services:   Use decision trees to help you select the right services for your
 design. Choose components that meet your current needs, but remain flexible so
 that you can switch services as your workload evolves and requires more features.
 SKUs or tiers within Azure services:   Review the features of each SKU and understand
 the platform's availability guarantees. Evaluate service-level agreements to
 understand the coverage provided around the published percentile.
 Features that support reliability:   Choose cloud-native services to enhance
 availability through simple configurations without changing the code. It's important
 to understand the options and intentionally select configurations, such as increasing
 zone redundancy or replicating data to a secondary region.
 Within each part of your solution, avoid single points of failure, such as single instances.
 Create multiple instances for redundancy instead. Azure services often handle redundancy
 for you, especially with PaaS services, which usually include local redundancy by default
 and options to upgrade. Preferably, use zone redundancy to spread those instances across
 multiple Azure datacenters. If you don't, at least ensure local redundancy, but this method
 comes with higher risk. In future levels, you evaluate whether your reliability requirements
 might be met by extending the solution with geo-redundant components.
 Trade-off:   One significant trade-off is the increased cost of redundancy. Also,
 cross-zone communication can introduce latency. For legacy applications that require
 minimal latency, redundancy can degrade performance.
 Risk:   If an application isn't designed for a multiple-instance environment, it might
 struggle with multiple active instances, which can lead to inconsistent data. Also, if an
 application is built for an on-premises setup that has low latency, using availability
 zones might disrupt its performance.
 Choose platform-native tools like Azure Monitor to ensure visibility of metrics, logs, and
 traces. Use built-in features to set alerts for potential problems. You should have basic
 research modernization early to avoid being stuck with setups that are difficult
 to change and to take advantage of better options and improvements.
 ✓   Deploy with a basic level of redundancy
 ✓   Enable metrics, logs, and traces to monitor flows
alerting in place to send notifications and get alerts. Take advantage of Azure platform
 capabilities that indicate changes in the health status of services, such as:
 Azure Service Health   to check the platform-level health status.
 Azure Resource Health   to check the resource-level health status.
 Set up   Azure Monitor action groups   for both the infrastructure and the application.
 Trade-off:   As you collect more logs, you need to manage the increasing volume,
 which affects the storage-related costs of those logs. Use retention policies to manage
 the volume. Use Azure Monitor to set a daily cap on a workspace. For more
 information, see   Configuration recommendations for Reliability .
 Start building observability at the following layers.
 Start by enabling diagnostic logs and making sure that you gather native metrics from
 platform components for analysis. Gather information about resource usage, such as CPU,
 memory, input/output, and network activity.
 Collect application-level metrics, such as memory consumption or request latency, and log
 application activities. Do logging operations in a thread or process that's separate from
 the main application thread. This approach doesn't cause logging to slow down the
 application's primary tasks.
 Also, check the   basic availability tests   in Application Insights.
 To monitor databases at a basic level, collect key metrics that the database resources emit.
 Similar to infrastructure components, track resource usage in the context of data stores,
 such as networking metrics. Gathering data about how connections are pooled is
 important for improving efficiency at later stages.
 For reliability, it's important to track connection metrics, such as monitoring active and
 failed connections. For example, in Azure Cosmos DB, a 429 status code is returned when
 the number of requests exceeds the allocated request units and connections start failing.
 Infrastructure
 Application
 Data
Failures range from intermittent to slightly extended transient failures and catastrophic
 outages.
 In Level 1, focus on platform failures. Even though they're beyond your control, you should
 still have strategies for handling them. For example, address zonal outages by using
 availability zones. Anticipate transient faults at the platform level and handle them in your
 workload.
 The process of handling these failures varies based on complexity. Start documenting
 potential platform-level failures, their associated risks, and mitigation strategies. This
 exercise is primarily theoretical and matures with automation at later levels.
 You should document failures, including factors like their likelihood, impact, and mitigation
 strategies. Use a criticality scale that aligns with your workload's goals. Your scale might
 include:
 High. A complete system outage that results in significant financial loss and a decline
 in user trust.
 Medium. A temporary disruption that affects part of the workload and causes user
 inconvenience.
 Low. A minor software problem that affects a nonessential feature of the application
 and causes minimal downtime for users.
 Here's an example template:
 Problem   Risk   Source   Severity   Likelihood   Mitigation
 Transient
 network failure
 The client
 loses their
 connection to
 the
 application
 server.
 Azure platform   High   Very likely   Use design
 patterns in client-
 side logic, such
 as retry logic and
 circuit breakers.
 Zone outage   The user can't
 reach the
 application.
 Azure platform   High   Not likely   Enable zone
 resiliency on all
 components.
 Transport Layer
 Security (TLS)
 The client
 can't establish
 a TLS session
 Human error   High   Likely   Use automated
 TLS certificate
 management.
 ✓   Start building a failure mitigation playbook
 ﾉ   Expand table
Problem   Risk   Source   Severity   Likelihood   Mitigation
 certificate
 expiration
 with the
 application.
 CPU or
 memory usage
 reaches
 defined limits
 and causes the
 server to fail.
 Requests time
 out.
 Application   Medium   Likely   Implement
 automatic
 restarts.
 Component is
 unavailable
 during an
 update.
 The user
 experiences
 an unhandled
 error in the
 application.
 Deployment or
 change in
 configuration
 Low   Highly likely
 during
 deployments
 and not likely at
 other times
 Handle
 components in
 client-side logic.
 At Level 1, don't strive for completeness because there are always unforeseen failure cases.
 If you experience unexpected outages, document the causes and mitigations in the
 playbook. Treat this asset as a living document that you update over time.
 In a cloud environment, transient failures are common. They indicate short-term problems
 that retries can usually resolve within seconds.
 Use built-in SDKs and configurations to handle these faults to keep the system active.
 Built-in configurations are often the default setting, so you might need to test to validate
 the implementation. Also, implement patterns that are designed to handle transient
 failures in your architecture. For more information, see   Cloud design patterns that support
 reliability .
 Persistant problems might indicate a failure that isn't transient or the start of an outage.
 This scenario requires more than just fixing localized problems within the application. It
 involves examining the critical user and system flows of the system and adding self-
 preservation techniques and recovery efforts. These methods are mature practices that
 Level 2 describes.
 Integrate basic reliability testing in the early stages of the software development lifecycle.
 Look for opportunities to do testing, starting with unit tests to validate functionality and
 configurations.
 ✓   Add mechanisms to recover from transient failures
 ✓   Run basic tests
Also, develop simple test cases for the problems that you identify in the risk mitigation
 playbook. Focus on higher impact, lower effort mitigations. For example, simulate network
 outages or intermittent connectivity problems to see how your retry logic resolves the
 disruptions.
 Risk:   Testing often introduces friction in the development cycle. To mitigate this
 risk, make reliability testing trackable alongside development tasks.
 Feature development is the priority, and testing can introduce friction in the
 development cycle. It's easier to start testing before feature development is complete.
 Designing nonfunctional aspects of the application at the beginning allows you to
 extend them as you add functional capabilities, rather than building up a backlog of
 problems to address later. Although this approach requires more effort initially, it's
 manageable and prevents larger problems later.
 Review the   Reliability design review checklist   to get details on the recommendations.
 Next steps
Cloud design patterns that support
 reliability
 Article   •   10/10/2024
 When you design workload architectures, you should use industry patterns that address
 common challenges. Patterns can help you make intentional tradeoffs within workloads
 and optimize for your desired outcome. They can also help mitigate risks that originate
 from specific problems, which can impact security, performance, cost, and operations. If
 not mitigated, those risks will eventually cause reliability issues. These patterns are
 backed by real-world experience, are designed for cloud scale and operating models,
 and are inherently vendor agnostic. Using well-known patterns as a way to standardize
 your workload design is a component of operational excellence.
 Many design patterns directly support one or more architecture pillars. Design patterns
 that support the Reliability pillar prioritize workload availability, self-preservation,
 recovery, data and processing integrity, and containment of malfunctions.
 The following table summarizes cloud design patterns that support the goals of
 reliability.
 Pattern   Summary
 Ambassador   Encapsulates and manages network communications by offloading cross-
 cutting tasks that are related to network communication. The resulting
 helper services initiate communication on behalf of the client. This
 mediation point provides an opportunity to add reliability patterns to
 network communication, such as retry or buffering.
 Backends for
 Frontends
 Individualizes the service layer of a workload by creating separate services
 that are exclusive to a specific frontend interface. Because of this
 separation, a malfunction in the service layer that supports one client
 might not affect the availability of another client's access. When you treat
 various clients differently, you can prioritize reliability efforts based on
 expected client access patterns.
 Bulkhead   Introduces intentional and complete segmentation between components
 to isolate the blast radius of malfunctions. This failure isolation strategy
 attempts to contain faults to just the bulkhead that's experiencing the
 problem, preventing impact to other bulkheads.
 Design patterns for reliability
 ﾉ   Expand table
Pattern   Summary
 Cache-Aside   Optimizes access to frequently read data by introducing a cache that's
 populated on demand. The cache is then used on subsequent requests
 for the same data. Caching creates data replication and, in limited ways,
 can be used to preserve the availability of frequently accessed data if the
 origin data store is temporarily unavailable. Additionally, if there's a
 malfunction in the cache, the workload can fall back to the origin data
 store.
 Circuit Breaker   Prevents continuous requests to a malfunctioning or unavailable
 dependency. By doing so, this pattern prevents overloading a faulting
 dependency. You can also use this pattern to trigger graceful degradation
 in the workload. Circuit breakers are often coupled with automatic
 recovery to provide both self-preservation and self-healing.
 Claim Check   Separates data from the messaging flow, providing a way to separately
 retrieve the data related to a message. Message buses don't provide the
 same reliability and disaster recovery that are often present in dedicated
 data stores, so separating the data from the message can provide
 increased reliability for the underlying data. This separation also allows
 for a message queue recovery approach after a disaster.
 Compensating
 Transaction
 Provides a mechanism to recover from failures by reversing the effects of
 previously applied actions. This pattern addresses malfunctions in critical
 workload paths by using compensation actions, which can involve
 processes like directly rolling back data changes, breaking transaction
 locks, or even executing native system behavior to reverse the effect.
 Competing
 Consumers
 Applies distributed and concurrent processing to efficiently handle items
 in a queue. This model builds redundancy in queue processing by
 treating consumers as replicas, so an instance failure doesn't prevent
 other consumers from processing queue messages.
 Event Sourcing   Treats state change as series of events, capturing them in an immutable,
 append-only log. You can use this pattern when a reliable history of
 changes is crucial in a complex business process. It also facilitates state
 reconstruction if you need to recover state stores.
 Federated Identity   Delegates trust to an identity provider that's external to the workload for
 managing users and providing authentication for your application.
 Offloading user management and authentication shifts reliability for
 those components to the identity provider, which usually has a high SLA.
 Additionally, during workload disaster recovery, authentication
 components probably don't need to be addressed as part of the
 workload recovery plan.
 Gateway Aggregation   Simplifies client interactions with your workload by aggregating calls to
 multiple backend services in a single request. This topology enables you
Pattern   Summary
 to shift transient fault handling from a distributed implementation across
 clients to a centralized implementation.
 Gateway Offloading   Offloads request processing to a gateway device before and after
 forwarding the request to a backend node. Offloading this responsibility
 to a gateway reduces the complexity of application code on backend
 nodes. In some cases, offloading completely replaces functionality with a
 reliable platform-provided feature.
 Gateway Routing   Routes incoming network requests to various backend systems based on
 request intents, business logic, and backend availability. Gateway routing
 enables you to route traffic to only healthy nodes in your system.
 Geode   Deploys systems that operate in active-active availability modes across
 multiple geographies. This pattern uses data replication to support the
 ideal that any client can connect to any geographical instance. It can help
 your workload withstand one or more regional outages.
 Health Endpoint
 Monitoring
 Provides a way to monitor the health or status of a system by exposing an
 endpoint that's specifically designed for that purpose. You can use this
 endpoint to manage your workload's health and for alerting and
 dashboarding. You can also use it as a signal for self-healing remediation.
 Index Table   Optimizes data retrieval in distributed data stores by enabling clients to
 look up metadata so that data can be directly retrieved, avoiding the
 need to do full data store scans. Because clients are pointed to their
 shard, partition, or endpoint through a lookup process, you can use this
 pattern to facilitate a failover approach for data access.
 Leader Election   Establishes a   leader   of instances of a distributed application. The leader
 coordinates responsibilities that are related to accomplishing a goal. This
 pattern mitigates the effect of node malfunctions by reliably redirecting
 work. It also implements failover via consensus algorithms when a leader
 malfunctions.
 Pipes and Filters   Breaks down complex data processing into a series of independent stages
 to achieve a specific outcome. The single responsibility of each stage
 enables focused attention and avoids the distraction of commingled data
 processing.
 Priority Queue   Ensures that higher-priority items are processed and completed before
 lower-priority items. Separating items based on business priority enables
 you to focus reliability efforts on the most critical work.
 Publisher/Subscriber   Decouples components of an architecture by replacing direct client-to-
 service or client-to-services communication with communication via an
 intermediate message broker or event bus.
Pattern   Summary
 Queue-Based Load
 Leveling
 Controls the level of incoming requests or tasks by buffering them in a
 queue and letting the queue processor handle them at a controlled pace.
 This approach can provide resilience against sudden spikes in demand by
 decoupling the arrival of tasks from their processing. It can also isolate
 malfunctions in queue processing so that they don't affect intake.
 Rate Limiting   Controls the rate of client requests to reduce throttling errors and avoid
 unbounded retry-on-error scenarios. This tactic protects the client by
 acknowledging the limitations and costs of communicating with a service
 when the service is designed to avoid reaching specified limits. It works
 by controlling the number and/or size of operations that are sent to the
 service during a specific time period.
 Retry   Addresses failures that might be transient or intermittent by retrying
 certain operations, in a controlled way. Mitigating transient faults in a
 distributed system is a key technique for improving a workload's
 resilience.
 Saga distributed
 transactions
 Coordinates long-running and potentially complex transactions by
 decomposing the work into sequences of smaller, independent
 transactions. Each transaction must also have compensating actions to
 reverse failures in execution and maintain integrity. Because monolithic
 transactions across multiple distributed systems are usually impossible,
 this pattern provides consistency and reliability by implementing
 atomicity and compensation.
 Scheduler Agent
 Supervisor
 Efficiently distributes and redistributes tasks across a system based on
 factors that are observable in the system. This pattern uses health metrics
 to detect failures and reroute tasks to a healthy agent in order to mitigate
 the effects of a malfunction.
 Sequential Convoy   Maintains concurrent messaging ingress while also supporting processing
 in a defined order. This pattern can eliminate race conditions that are
 hard to troubleshoot, contentious message handling, or other
 workarounds for addressing incorrectly ordered messages that can lead
 to malfunctions.
 Sharding   Directs load to a specific logical destination to handle the specific
 request, enabling colocation for optimization. Because the data or
 processing is isolated to the shard, a malfunction in one shard remains
 isolated to that shard.
 Strangler Fig   Provides an approach for systematically replacing the components of a
 running system with new components, often during a migration or
 modernization of the system. This pattern's incremental approach can
 help mitigate risks during a transition.
 Throttling   Imposes limits on the rate or throughput of incoming requests to a
 resource or component. You can design the limits to help prevent
Feedback
 Was this page helpful?
 Pattern   Summary
 resource exhaustion that might lead to malfunctions. You can also use
 this pattern as a control mechanism in a graceful degradation plan.
 Review the cloud design patterns that support the other Azure Well-Architected
 Framework pillars:
 Cloud design patterns that support security
 Cloud design patterns that support cost optimization
 Cloud design patterns that support operational excellence
 Cloud design patterns that support performance efficiency
 Next steps
    Yes      No
Recommendations for designing for
 simplicity and efficiency
 Article   •   12/01/2023
 Applies to this Azure Well-Architected Framework Reliability checklist
 recommendation:
 RE:01   Design your workload to align with business objectives and avoid unnecessary
 complexity or overhead. Use a practical and balanced approach to make design
 decisions that deliver the desired results. Contain your design to the necessities to
 reduce inefficiencies and potential problems.
 This guide describes the recommendations for minimizing unnecessary complexity and
 overhead to keep your workloads simple and efficient. Choose the best components to
 perform the necessary workload tasks to optimize the reliability of your workload. To
 lessen your development and management burdens, take advantage of efficiencies that
 platform-provided services offer. This design helps you create a workload architecture
 that's resilient, repeatable, scalable, and manageable.
 Definitions
 Term   Definition
 Workload   A discrete capability or computing task that you can logically separate from other
 tasks.
 A key tenet of designing for reliability is to keep things simple and efficient. Focus your
 workload design on meeting business requirements to reduce the risk of unnecessary
 complexity or excess overhead. Consider the recommendations in this article to help you
 make decisions about your design to create a lean, efficient, and reliable workload.
 Different workloads might have different requirements for availability, scalability, data
 consistency, and disaster recovery.
 You must justify every design decision with a business requirement. This design principle
 might seem obvious, but it's crucial for workload design. Does your application support
 ﾉ   Expand table
 ﾉ   Expand table
 Key design strategies
millions of users, or a few thousand? Are there large traffic bursts, or a steady workload?
 What level of application outage is acceptable? Business requirements drive these
 design considerations.
 Tradeoff : A complex solution can offer more features and flexibility, but it
 might affect the reliability of the workload because it requires more coordination,
 communication, and management of components. Alternatively, a simpler solution
 might not fully meet user expectations, or it might have a negative effect on
 scalability and extensibility as the workload evolves.
 Work with stakeholders to:
 Define and assign a criticality level to your workload's user flows and system
 flows . Focus your design on   critical flows   to help you determine the required
 components and the best approach to achieve the required resiliency level.
 Define functional and nonfunctional requirements . Consider functional
 requirements to determine whether an application performs a task. Consider
 nonfunctional requirements to determine how well the application performs a task.
 Ensure that you understand nonfunctional requirements like scalability, availability,
 and latency. These requirements influence design decisions and technology
 choices.
 Decompose workloads into components . Prioritize simplicity, efficiency, and
 reliability in your design. Determine the components that you need to support
 your flows. Some components support multiple flows. Identify which challenge a
 component conceptually addresses, and consider removing a component from
 individual flows to simplify the overall design while still providing full functionality.
 For more information, see   Recommendations for performing failure mode analysis .
 Use failure mode analysis   to identify single points of failure and potential risks.
 Consider whether you need to account for unlikely situations, for example a
 geographic area that experiences a major natural disaster that affects all the
 availability zones in the region. It's expensive and involves significant tradeoffs to
 mitigate these uncommon risks. Clearly understand your business's tolerance for
 risk. For more information, see   Recommendations for performing failure mode
 analysis .
 Define availability and recovery targets   for your flows to inform your workload's
 architecture. Business metrics include service-level objectives (SLOs), service-level
 Collaborative design exercises
agreements (SLAs), mean time to recover (MTTR), mean time between failure
 (MTBF), recovery time objectives (RTOs), and recovery point objectives (RPOs).
 Define target values for these metrics. This exercise might require compromise and
 mutual understanding between technology and business teams to ensure that
 each team's goals meet business objectives and are realistic. For more information,
 see   Recommendations for defining reliability targets .
 You can perform the following recommendations without stakeholder engagement:
 Strive for simplicity and clarity   in your design. Use the appropriate level of
 abstraction and granularity for your components and services. Avoid
 overengineering or under-engineering your solution. For example, if you break
 down your code into multiple small functions, it's hard to understand, test, and
 maintain.
 Concede that all successful applications change over time , whether to fix bugs,
 implement new features or technologies, or make existing systems more scalable
 and resilient.
 Use platform as a service (PaaS) options   instead of infrastructure as a service
 (IaaS) when possible. IaaS is like having a box of parts. You can build anything, but
 you have to assemble it yourself. PaaS options are easier to configure and
 administer. You don't need to set up virtual machines (VMs) or virtual networks.
 You also don't have to perform maintenance tasks, such as installing patches and
 updates.
 Use asynchronous messaging   to decouple the message producer from the
 consumer.
 Abstract infrastructure away from domain logic . Ensure that domain logic doesn't
 interfere with infrastructure-related functionality, such as messaging or persistence.
 Offload cross-cutting concerns to a separate service . Minimize the need to
 duplicate code across different functions, prefer reusing services with well-defined
 interfaces that can be easily consumed by different components. For example, if
 several services need to authenticate requests, you can move this functionality into
 its own service. Then you can evolve the authentication service. For example, you
 can add a new authentication flow without touching any of the services that use it.
 Evaluate the suitability of common patterns and practices   for your needs. Avoid
 following trends or recommendations that might not be best for your context or
 Additional design recommendations
requirements. For example, microservices aren't the best option for every
 application because they can introduce complexity, overhead, and dependency
 issues.
 The principles of simplicity, efficiency, and reliability also apply to your development
 practices. In a loosely coupled, componentized workload, determine the functionality
 that a component provides. Develop your flows to take advantage of that functionality.
 Consider these recommendations for your development practices:
 Use platform capabilities when they meet your business requirements. For
 example, to offload development and management, use low-code, no-code, or
 serverless solutions that your cloud provider offers.
 Use libraries and frameworks.
 Introduce pair programming or dedicated code review sessions as a development
 practice.
 Implement an approach to identify   dead code . Be skeptical of the code that your
 automated tests don't cover.
 In the past, many organizations stored all their data in large relational SQL databases.
 Relational databases provide atomic, consistent, isolated, and durable (ACID) guarantees
 for relational data transactions. But these databases come with disadvantages:
 Queries can require expensive joins.
 You need to normalize the data and restructure it for schema on write.
 Lock contention can affect performance.
 In a large solution, a single data store technology likely doesn't meet all your needs.
 Alternatives to relational databases include:
 Key-value stores
 Document databases
 Develop just enough code
 Use the best data store for your data
 Alternatives to relational databases
Search engine databases
 Time series databases
 Column family databases
 Graph databases
 Each option has pros and cons. Different data types are better suited for different data
 store types. Pick the storage technology that's the best fit for your data and how you
 use it.
 For example, you might store a product catalog in a document database, such as Azure
 Cosmos DB, which supports a flexible schema. Each product description is a self-
 contained document. For queries over the entire catalog, you might index the catalog
 and store the index in Azure Cognitive Search. Product inventory might go into a SQL
 database because that data requires ACID guarantees.
 Consider other data stores. Relational databases aren't always appropriate. For
 more information, see   Understand data store models .
 Remember that data includes more than just persisted application data. It also
 includes application logs, events, messages, and caches.
 Embrace polyglot persistence or solutions that use a combination of data store
 technologies.
 Consider the type of data that you have. For example, store:
 Transactional data in a SQL database.
 JSON documents in a document database.
 Telemetry in a time series database.
 Application logs in Azure Cognitive Search.
 Blobs in Azure Blob Storage.
 Prioritize availability over consistency. The   CAP theorem   implies that you have to
 make tradeoffs between availability and consistency in a distributed system. You
 can't completely avoid network partitions, which is the other component of the
 CAP theorem. But you can adopt an eventual consistency model to achieve higher
 availability.
 Recommendations
Consider the skill set of your development team. There are advantages to using
 polyglot persistence, but it's possible to go overboard. It requires new skill sets to
 adopt a new data storage technology. To get the most out of the technology, your
 development team must:
 Optimize queries.
 Tune for performance.
 Work with the appropriate usage patterns.
 Consider these factors when you choose a storage technology:
 Use compensating transactions. With polyglot persistence, a single transaction
 might write data to multiple stores. If there's a failure, use compensating
 transactions to undo any steps that have finished.
 Consider bounded contexts, which is a domain-driven design concept. A bounded
 context is an explicit boundary around a domain model. A bounded context
 defines which parts of the domain that the model applies to. Ideally, a bounded
 context maps to a subdomain of the business domain. Consider polyglot
 persistence for bounded contexts in your system. For example, products might
 appear in the product catalog subdomain and the product inventory subdomain.
 But most likely, these two subdomains have different requirements for storing,
 updating, and querying products.
 Azure offers the following services:
 Azure Functions   is a serverless compute service that you can use to build
 orchestration with minimal code.
 Azure Logic Apps   is a serverless workflow integration platform that you can use
 to build orchestration with a GUI or by editing a configuration file.
 Azure Event Grid   is a highly scalable, fully managed publish-subscribe message
 distribution service that offers flexible message consumption patterns that use the
 MQTT and HTTP protocols. With Event Grid, you can build data pipelines with
 device data, build event-driven serverless architectures, and integrate applications.
 For more information, see:
 Choose an Azure compute service
 Azure facilitation
Choose a compute option for microservices
 Review your data options
 For an example workload that determines components and their features based on
 requirements, see   Reliable Web App pattern .
 Azure serverless
 Cloud-native applications
 Types of databases on Azure
 Refer to the complete set of recommendations.
 Example
 Related links
 Reliability checklist
 Reliability checklist
Recommendations for identifying and
 rating flows
 Article   •   01/25/2024
 Applies to this Azure Well-Architected Framework Reliability checklist
 recommendation:
 RE:02   Identify and rate user and system flows.   Use a criticality scale based on your business
 requirements to prioritize the flows.
 This guide describes the recommendations for identifying and prioritizing workload
 flows. Identifying and prioritizing workload flows involves mapping user flows and
 system flows to determine their criticality to the organization. This practice ensures you
 identify and prioritize the most critical workload functionality to reduce the risk of
 damaging failures. Failure to identify and prioritize workload flows can lead to system
 breakdowns and compromised workload reliability.
 Definitions
 Term   Definition
 User flow   The paths or sequences of actions that users take within an application or system.
 System
 flow
 The flow of information and processes within a system. The system automatically
 follows this flow to enable user flows or workload functionality.
 When you design your workload, it's essential to define the user flows and system flows.
 User flows chart the movement of a user through your application. They focus on the
 user interface, interactions, decisions, and the steps required to complete a task. User
 flows provide a user-centric perspective on user experience and interface design. System
 flows chart the internal workings of your workload. They focus on data movement, input
 processing, output processing, and interactions among workload components, backend
 services, and external APIs. System flows indicate the intricate details of how the
 workload operates internally.
 ﾉ   Expand table
 ﾉ   Expand table
 Key design strategies
You should identify and define flows early in the design phase of your workload. It gives
 you a clearer understanding of what affects the reliability of your workload. It aligns
 your architectural decisions closely with the reliability goals of your workload.
 The output of identifying all user and system flows is a catalog of all the flows in your
 workload. This identification process requires you to map out every user interaction and
 process within a system from beginning to end. This mapping is a prerequisite for
 identifying critical flows. Here are recommendations for identifying all user and system
 flows in a workload:
 Interview stakeholders.   Stakeholders can provide valuable information to identify
 flows, and they can even help you map and prioritize flows. You can also interview
 users, business analysts, and technical teams to gather insights about user
 interactions and dependencies within the workload.
 Review documentation.   In the design phase, you might not have documentation to
 review. However, if documentation exists, you should use it. Ask for system
 architecture diagrams, user manuals, and process descriptions. These documents
 can help you understand the intended functionality of the workload and its
 individual flows.
 Observe the workload.   Monitor the workload in operation, noting how users
 interact with it and how different components speak with each other. You should
 analyze system logs, performance metrics, and user activity logs to identify
 patterns, frequent tasks, and system responses.
 List identified flows.   The interviews, documentation, and observation should enable
 you to identify all the flows in the workload. Compile a list of all the flows you
 identify and categorize them into user flows (focusing on user interactions) and
 system flows (focusing on backend processes and data movement).
 Define flow start and end points.   For each identified flow, clearly define where the
 flow starts and where it ends. For user flows, document each user interaction and
 its expected outcome. Focus on the user experience and interface design. For
 system flows, you need to identify its underlying triggers and expected outcomes.
 Break down each flow.   Break down each flow into individual steps, describing the
 actions, decisions, or processes that occur at each point. Note how each step
 interacts with other parts of the system, including dependencies on other flows or
 external systems. You should be able to pinpoint how flows integrate with and
 Identify all user and system flows
affect the workload and user experience. This dual approach provides a holistic
 view of your entire workload.
 Document unique outputs.   Identify any alternative paths or exceptions within each
 flow, such as error handling or conditional branching. If a flow has multiple
 possible outcomes, you should add it to the catalog as distinct entries. For user
 flows, you should identify the intended behavior of the interaction. For system
 flows, you should identify the intended behavior of the process.
 Visualize with diagrams.   Create flowcharts or diagrams to visually represent the
 flow and its steps. You can use tools like Microsoft Visio, UML sequence diagrams,
 use-case diagrams, simple drawing tools, or a descriptive list in text format ( see
 Example flow catalog ).
 Update flow mapping iteratively.   Flow mapping is an iterative process. Flows can
 change, split, or combine, especially in the design phase. As the workload flows
 become more clearly defined, you should update the catalog of flows to match.
 Validate and refine your flow diagrams with feedback from stakeholders to ensure
 accuracy and completeness.
 Business processes are a series of tasks to achieve an output, such as order fulfillment,
 customer service management, or inventory control. The identification of business
 processes for each flow involves mapping flows to one or more business processes. This
 mapping helps you understand the importance of each flow to the business.
 You might have existing documentation or business plans that provide a mapping of
 flows to business processes. Sometimes user manuals, training materials, or system
 specifications can provide insights into the intended use and purpose of the workload
 and its flows. If not, you need to map flows to the business processes they support. Here
 are recommendations to identify business processes for each flow:
 Use workload outputs.   You can use the workload outputs and flow breakdown to
 correlate flows with the business processes they support. First, review the outputs
 the workload generates. The output could be sales reports, data files, or completed
 tasks.
 Conduct interviews.   Speak with team members and stakeholders who interact with
 the workload. You should ask specific questions about their daily tasks, how they
 use the workload, and what objectives they achieve with it. Technical teams often
 have a deeper understanding the workload structure and can provide insights into
 the business processes it supports.
 Identify business processes for each flow
Monitor workload usage.   For existing workloads, monitor the workload and look for
 patterns in usage that indicate underlying business processes, such as data entry,
 order processing, or customer interaction.
 Connect the output to a business process.   Connect the dots from the flow outputs
 to the overall business process they support. For example, if a flow step involves
 processing customer orders, then it directly supports the business process of order
 fulfillment. Order fulfillment contributes to the business objective of maintaining
 customer satisfaction and generating revenue. Finally, use the flow breakdown to
 help determine which flow created the sales report.
 The process owner for a flow is the individual that's responsible for the successful
 execution of a given process. They're responsible for that process and the flows that
 support it. You should identify the process owner for each workload flow. You should
 also identify the stakeholders for each flow. Stakeholders can be involved in the
 workload, have dependencies on a flow, or manage a dependency that the flow has.
 You might have a responsibility assignment matrix (RAM) or RACI matrix that already
 identifies process owners and stakeholders. Typically, process owners are responsible or
 accountable for a process, and you consult or inform stakeholders.
 The identification of escalation paths is about determining channels for escalating issues
 related to a flow. Issues that need escalation could be urgent updates, security concerns,
 degradations, or technical incidents. The goal of identifying an escalation path is to
 ensure timely and effective resolution of issues.
 The escalation path you map out should start with the person or group most likely to
 resolve a particular issue. If this person or group can't resolve the issue, the escalation
 path should identify the next point of contact. The next point of contact has broader
 responsibilities and is able to coordinate mitigation strategies with more parts of the
 organization. The number of people on an escalation path varies by flow and
 organization. Too many people on an escalation path can slow the resolution efforts.
 The identification of the business impact of each flow is essential for understanding how
 each flow contributes to key business objectives. Business impact could include revenue
 Identify process owners and stakeholders for each flow
 Identify escalation paths for each flow
 Identify business impact of each flow
generation, customer satisfaction, or operational efficiency. By understanding both the
 positive and negative impact of each flow, you can prioritize efforts to ensure the
 reliability of the flows that matter the most to your business. It's important to consider
 the direct impact of flow failure and its indirect effect on other interconnected
 processes. Here are steps to identify the business impact of each flow:
 Identify positive impact.   Determine the expected benefits when a flow runs as
 intended. The expected benefits could include improved efficiency, increased
 revenue, enhanced customer satisfaction, or any other positive effect on the
 business.
 Identify negative impact.   Assess the potential negative impacts if a process fails or
 doesn't work as expected. Consider quantifying specific losses, such as revenue
 drops. Include subjective effects like damage to reputation, erosion of customer
 trust, or adverse effects on other related business processes.
 Define capacity and availability assumptions.   Establish assumptions about the
 expected capacity and availability of each process. Consider factors like throughput
 per unit of time, expected business hours, and target percentage uptime. If there
 are expectations for recovery time objective (RTO) or recovery point objective
 (RPO), you should include these expectations. These assumptions help in
 understanding reliability requirements of each flow.
 By systematically evaluating these aspects, you can gain a comprehensive view of how
 each flow impacts the business and make strategic decisions about reliability
 optimization.
 A detailed evaluation of flow importance relative to the overall business impacts allows
 you to assign a criticality rating to each flow. You can use quantitative or qualitative
 criticality ratings. The purpose is to sort the flows by priority and assign a label that
 allows you to identify the critical flows. This process is a logical continuation of
 identifying, mapping, and aligning with business processes and impact. Use the
 following criticality descriptions to assign your critical ratings:
 High criticality : High criticality flows are integral to core business functions. They
 directly affect critical aspects of a business such as customer experience, financial
 transactions, security protocols, human health, and safety. The failure or disruption
 of these flows could lead to significant immediate or long-term negative effects.
 Examples of negatives effects include loss of revenue, breach of trust, and legal
 Assign a criticality rating to each flow
issues. Prioritizing these flows ensures that the most crucial aspects of the
 workload are robust and resilient.
 Medium criticality : Medium criticality flows are important for the complete
 functionality of the system but don't directly interface with the customer or critical
 business operations. For example, if an issue disrupts an internal data processing
 flow, you can retry the data processing without immediate external effects. These
 flows are essential for smooth operations but offer a buffer in terms of immediate
 customer or financial effect, allowing for managed responses to issues.
 Low criticality : Low criticality flows don't have a direct or significant effect on the
 core business functions or customer experience. Examples include ancillary
 processes like nightly log transfers or optional user features such as feedback
 surveys. While these flows contribute to the overall system, their disruption is
 unlikely to cause significant immediate business or operational issues.
 By following this structured approach to assigning criticality, you can effectively
 prioritize resources and focus on maintaining and enhancing the reliability and
 effectiveness of your most critical flows.
 Tradeoff : Higher expectations for reliability sometimes coincide with higher
 setup costs, operational costs, and management burden for operators. Ensure that
 stakeholders understand the potential cost increases of improving the reliability of
 critical flows.
 Cloud Adoption Framework provides guidance for workloads that require business
 criticality classification.
 For more information, see   business criticality in cloud management .
 Organizational alignment
Architecture strategies for performing
 failure mode analysis
 Applies to this Azure Well-Architected Framework Reliability checklist recommendation:
 RE:03   Use failure mode analysis (FMA) to identify potential failures in your workload.   Identify
 dependencies and failure points, and develop mitigation strategies for those failures.
 This guide describes the best practices for performing failure mode analysis (FMA) for your
 workload. FMA is the practice of identifying potential points of failure within your workload
 and the associated flows and planning mitigation actions accordingly. At each step of the flow,
 you identify the blast radius of multiple failure types, which helps you design a new workload
 or refactor an existing workload to minimize the widespread effect of failures.
 A key tenet of FMA is that failures happen no matter how many layers of resiliency you apply.
 More complex environments are exposed to more types of failures. Given this reality, FMA
 allows you to design your workload to withstand most types of failures and recover gracefully
 within defined recovery objectives.
 If you skip FMA altogether or perform an incomplete analysis, your workload is at risk of
 unpredicted behavior and potential outages caused by suboptimal design.
 Definitions
 Term   Definition
 Failure
 mode
 A type of problem that can cause one or more workload components to be degraded or
 severely affected to the point of being unavailable.
 Mitigation   The activities that you have identified to address problems either proactively or reactively.
 Detection   Your infrastructure, data, and app monitoring and alerting processes and procedures.
 ﾉ   Expand table
 ﾉ   Expand table
 > [!NOTE]
 Distinguish failures from errors. A failure is an unexpected event within a system that
 prevents it from continuing to function normally. For example, a hardware malfunction
 that causes a network partition is a failure. Usually, failures require intervention or specific
 design for that class of failures. In contrast, errors are an expected part of normal
Review and implement the   recommendations for identifying flows . It’s assumed that you have
 identified and prioritized user and system flows based on criticality.
 The data that you have gathered and the artifacts that you have created in your work provide
 you with a concrete description of your data paths involved throughout the flows. To be
 successful in your FMA work, accuracy and thoroughness in your artifacts is critical.
 After you determine the critical flows, you can plan their required components. Next, follow
 each flow step by step to identify dependencies, including third-party services and potential
 points of failure, and plan your mitigation strategies.
 As you move from ideation to design, you need to identify the component types that are
 required to support your workload. Your workload determines the necessary components that
 you must plan for. Typically, you need to plan for ingress control, networking, compute, data,
 storage, supporting services (like authentication, messaging, and secret or key management),
 and egress control. At this stage in your design work, you might not know the specific
 technologies that you'll deploy, so your design might look like the following example.
 operations, are dealt with immediately and the system will continue to operate at the
 same capacity following an error. For example, errors discovered during input validation
 can be handled through business logic.
 Decompose the workload
After you create your initial architecture design, you can overlay your flows to identify the
 discrete components that are used in those flows and create lists or workflow diagrams that
 describe the flows and their components. To understand the criticality of the components, use
 the criticality definitions that you have assigned to the flows. Consider the effect of a
 component malfunction on your flows.
 Identify your workload dependencies to perform your single point-of-failure analysis.
 Decomposing your workload and overlaying flows provides insight into dependencies that are
 internal and external to the workload.
 
 Identify dependencies
Internal dependencies are components in the workload scope that are required for the
 workload to function. Typical internal dependencies include APIs or secret/key management
 solutions like Azure Key Vault. For these dependencies, capture the reliability data, like
 availability SLAs and scaling limits. External dependencies are required components outside the
 scope of the workload, such as another application or third-party service. Typical external
 dependencies include authentication solutions, like Microsoft Entra ID, and cloud connectivity
 solutions, like Azure ExpressRoute.
 Identify and document the dependencies in your workload, and include them in your flow
 documentation artifacts.
 In your workload's critical flows, consider each component and determine how that
 component, and its dependencies, might be affected by a failure mode. Remember that there
 are many failure modes to consider when planning for resiliency and recovery. Any one
 component can be affected by more than one failure mode at any given time. Consider read
 failures and write failures separately because the impact and possible mitigation steps vary.
 Failure modes include:
 Regional outage. An entire Azure region is unavailable.
 Availability zone outage. An Azure availability zone is unavailable.
 Service outage. One or more Azure services are unavailable.
 Distributed denial-of-service (DDoS) or other malicious attack.
 App or component misconfiguration.
 Operator error.
 Planned maintenance outage.
 Component overload.
 The analysis should always be in the context of the flow you're attempting to analyze, so be
 sure to document the effect on the user and expected result of that flow. For example, if you
 have an e-commerce application and you’re analyzing your customer flow, the effect of a
 particular failure mode on one or more components might be that all customers are unable to
 complete the checkout.
 Consider the likelihood of each type of failure mode. Some are very unlikely, like multi-zone or
 multi-region outages, and adding mitigation planning beyond redundancy isn't a good use of
 Evaluate failure points
resources and time.
 Mitigation strategies fall into two broad categories: building more resiliency and designing for
 degraded performance.
 Building more resiliency includes adding redundancy to your components, like infrastructure,
 data, and networking, and ensuring that your application design follows best practices for
 durability, for example breaking up monolithic applications into isolated apps and
 microservices. For more information, see   Recommendations for redundancy   and
 Recommendations for self-preservation .
 To design for degraded performance, identify potential failure points that might disable one or
 more components of your flow but don't fully disable that flow. To maintain the functionality of
 the end-to-end flow, you might need to reroute one or more steps to other components or
 accept that a failed component runs a function, so the function is no longer available in the
 user experience. To return to the e-commerce application example, a failed component like a
 microservice might cause your recommendation engine to be unavailable, but the customers
 can still search for products and complete their transaction.
 You also need to plan mitigation around dependencies. Strong dependencies play a critical role
 in application function and availability. If they're absent or experiencing a malfunction, there
 might be significant effect. The absence of weak dependencies might only affect specific
 features and not affect overall availability. This distinction reflects the cost to maintain the high
 availability relationship between the service and its dependencies. Classify dependencies as
 either strong or weak to help you identify which components are essential to the application.
 If the application has strong dependencies that it can't operate without, the availability and
 recovery targets of these dependencies should align with the targets of the application itself.
 Minimize dependencies to achieve control over application reliability. For more information,
 see   Minimize coordination between application services to achieve scalability .
 If the application lifecycle is closely coupled with the lifecycle of its dependencies, the
 operational agility of the application might be limited, particularly for new releases.
 Failure detection is essential to ensure that you have correctly identified failure points in your
 analysis and properly planned your mitigation strategies. Detection in this context means the
 monitoring of your infrastructure, data and application, and alerting when issues arise.
 Automate detection as much as possible, and build redundancy into your operations processes
 Mitigation
 Detection
to ensure that alerts are always caught and are responded to quickly enough to meet your
 business requirements. For more information, see the   Recommendations for monitoring .
 For the outcome of your analysis, create a set of documents that effectively communicate your
 findings, the decisions that you have made relative to the flow components and mitigation, and
 the effect of the failure on your workload.
 In your analysis, prioritize the failure modes and mitigation strategies that you have identified
 based on severity and likelihood. Use this prioritization to focus your documentation on those
 failure modes that are common and severe enough to warrant spending the time, effort, and
 resources on designing mitigation strategies around. For example, there might be some failure
 modes that are very rare in occurrence or detection. Designing mitigation strategies around
 them isn't worth the cost.
 Refer to the following   example table   for a documentation starting point.
 During your initial FMA exercise, the documents you produce will be mostly theoretical
 planning. The FMA documents should be reviewed and updated regularly to ensure that they
 stay up-to-date with your workload. Chaos testing and real-world experiences will help you
 refine your analyses over time.
 Use   Azure Monitor   and   Log Analytics   to detect issues in your workload. For further insight into
 issues related to your infrastructure, apps, and databases, use tools like   Application Insights ,
 Container Insights ,   Network Insights ,   VM Insights , and   SQL Insights .
 Azure Chaos Studio   is a managed service that uses chaos engineering to help you measure,
 understand, and improve your cloud application and service resilience.
 Use   connection monitor   and   connection troubleshoot   in Azure Network Watcher to model and
 validate network connectivity scenarios before deployment. By simulating synthetic tests and
 troubleshooting potential routing paths, these tools help you anticipate and document
 possible failure modes in your network architecture. Also, by analyzing historical virtual
 network flow logs with   traffic analytics , you can identify patterns of blocked or anomalous
 traffic that might inform your FMA documentation across the Azure infrastructure.
 Outcome
 Azure facilitation
 Example
The following table shows an FMA example for an e-commerce website that's hosted on Azure
 App Service instances with Azure SQL databases and is fronted by Azure Front Door.
 User flow : User sign in, product search, and shopping cart interaction
 Component   Risk   Likelihood   Effect/Mitigation/Note   Outage
 Microsoft
 Entra ID
 Service outage   Low   Full workload outage. Dependent on
 Microsoft to remediate.
 Full
 Microsoft
 Entra ID
 Misconfiguration   Medium   Users unable to sign in. No downstream
 effect. Code catches authentication
 exceptions. Help desk reports
 configuration issue to development team.
 External
 only
 Azure Front
 Door
 Service outage   Low   Full outage for external users. Dependent
 on Microsoft to remediate.
 External
 only
 Azure Front
 Door
 Regional outage   Very low   Minimal effect. Azure Front Door is a
 global service, so global traffic routing
 directs traffic through non-effected Azure
 regions.
 None
 Azure Front
 Door
 Misconfiguration   Medium   Misconfigurations should be caught
 during deployment. If these happen
 during a configuration update,
 administrators must roll back changes.
 Configuration update causes a brief
 external outage.
 External
 only
 Azure Front
 Door
 DDoS attack   Medium   Potential for disruption. Microsoft
 manages DDoS (L3 and L4) protection
 and Azure Web Application Firewall
 blocks most threats. Potential risk of
 effect from L7 attacks.
 Potential
 for partial
 outage
 Azure SQL   Service outage   Low   Full workload outage. Dependent on
 Microsoft to remediate.
 Full
 Azure SQL   Regional outage   Very low   Auto-failover group fails over to
 secondary region. Potential outage
 during failover. Recovery time objectives
 (RTOs) and recovery point objectives
 (RPOs) to be determined during reliability
 testing.
 Potential
 full
 Azure SQL   Availability zone
 outage
 Low   No effect   None
 ﾉ   Expand table
Component   Risk   Likelihood   Effect/Mitigation/Note   Outage
 Azure SQL   Malicious attack
 (injection)
 Medium   Minimal risk. All Azure SQL instances are
 virtual network-bound through private
 endpoints and network security groups
 (NSGs) add further intra-virtual network
 protection.
 Low risk,
 potential
 for partial
 outage
 App Service   Service outage   Low   Full workload outage. Dependent on
 Microsoft to remediate.
 Full
 App Service   Regional outage   Very low   Minimal effect. Latency for users in
 effected regions. Azure Front Door
 automatically routes traffic to non-
 effected regions.
 None
 App Service   Availability zone
 outage
 Low   No effect. App services have been
 deployed as zone redundant. Without
 zone redundancy, there's a potential for
 effect.
 None
 App Service   DDoS attack   Medium   Minimal effect. Ingress traffic is protected
 by Azure Front Door and Azure Web
 Application Firewall.
 None
 Resiliency and dependencies
 Refer to the complete set of recommendations.
 Last updated on   01/21/2026

---
## 🔗 Related Context Links

* **Framework Index**: [WAF README](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)
* **Agent Prompts**: [WAF Agent Prompts](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/prompts.md)
