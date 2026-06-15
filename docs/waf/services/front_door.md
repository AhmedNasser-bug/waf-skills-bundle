---
title: "Architecture best practices for Azure Front"
date: "11/21/2025"
source_range: "L35043-L35882"
---

# Architecture best practices for Azure Front

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L35043-L35882)

Architecture best practices for Azure Front
 Door
 08/17/2025
 Azure Front Door is a global load balancer and content delivery network (CDN) that routes
 HTTP and HTTPS traffic. Azure Front Door delivers and distributes traffic that's closest to the
 application users.
 This article assumes that as an architect you've reviewed the   load balancing options   and
 chosen Azure Front Door as the load balancer for your workload. It also assumes that your
 application is deployed to multiple regions in an active-active or active-passive model. The
 guidance in this article provides architectural recommendations that are mapped to the
 principles of the   Azure Well-Architected Framework pillars .
 This review focuses on the interrelated decisions for the following Azure resources:
 Azure Front Door
 Technology scope
The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 The   Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the tiers and CDN capabilities.
 Extend the strategy to include more approaches as needed.
 Reliability
 Workload design checklist
 Choose your deployment strategy . The fundamental deployment approaches are   active-
 active   and   active-passive . Active-active deployment means that multiple environments or
 stamps that run the workload serve traffic. Active-passive deployment means that only the
 ＂
primary region handles all traffic, but it fails over to the secondary region when necessary.
 In a multiregion deployment, stamps or application instances run in different regions for
 higher availability with a global load balancer, like Azure Front Door, that distributes traffic.
 Therefore, it's important to configure the load balancer for the appropriate deployment
 approach.
 Azure Front Door supports several routing methods, which you can configure to distribute
 traffic in an active-active or active-passive model.
 The preceding models have many variations. For example, you can deploy the active-
 passive model with a warm spare. In this case, the secondary hosted service deploys with
 the minimum possible compute and data sizing and runs without load. Upon failover, the
 compute and data resources scale to handle the load from the primary region. For more
 information, see   Architecture strategies for multiregion design .
 Some applications need the user connections to stay on the same origin server during the
 user session. From a reliability perspective, we don't recommend keeping user connections
 on the same origin server. Avoid session affinity as much as possible.
 Use the same host name on each layer . To ensure that cookies or redirect URLs work
 properly, preserve the original HTTP host name when you use a reverse proxy, like Azure
 Front Door, in front of a web application.
 ＂
 Implement the health endpoint monitoring pattern . Your application should expose
 health endpoints, which aggregate the state of the critical services and dependencies that
 your application needs to serve requests. Azure Front Door health probes use the
 endpoint to detect origin servers' health. For more information, see   Health Endpoint
 Monitoring pattern .
 ＂
 Cache static content . The content delivery feature of Azure Front Door has hundreds of
 edge locations and can help withstand traffic surges and distributed denial of service
 (DDoS) attacks. These capabilities help improve reliability.
 ＂
 Consider a redundant traffic management option . Azure Front Door is a globally
 distributed service that runs as a singleton in an environment. Azure Front Door is a
 potential single point of failure in the system. If the service fails, then clients can't access
 your application during the downtime.
 Redundant implementations can be complex and costly. Consider them only for mission-
 critical workloads that have a very low tolerance to outage. Carefully consider the
 tradeoffs .
 If you absolutely need redundant routing, see   Global routing redundancy .
 If you need redundancy only to serve cached content, see   Global content delivery .
 ＂
Recommendation   Benefit
 Choose a   routing method   that supports your deployment strategy.
 The weighted method, which distributes traffic based on the
 configured weight coefficient, supports active-active models.
 A priority-based value that configures the primary region to receive
 all traffic and send traffic to the secondary region as a backup
 supports active-passive models.
 Combine the preceding methods with latency sensitivity
 configurations so that the origin with the lowest latency receives
 traffic.
 You can select the best origin
 resource by using a series of
 decision steps and your design.
 The selected origin serves traffic
 within the allowable latency range
 in the specified ratio of weights.
 Support redundancy by having   multiple origins in one or more
 origin groups .
 Always have redundant instances of your application and make
 sure each instance exposes an origin. You can place those origins in
 one or more origin groups.
 Multiple origins support
 redundancy by distributing traffic
 across multiple instances of the
 application. If one instance is
 unavailable, then other origins can
 still receive traffic.
 Set up health probes on the origin .
 Configure Azure Front Door to conduct health checks to determine
 if the origin instance is available and ready to continue receiving
 requests. For more information, see   Best practices on health
 probes .
 Enabled health probes are part of
 the health monitoring pattern
 implementation. Health probes
 make sure that Azure Front Door
 only routes traffic to instances that
 are healthy enough to handle
 requests.
 Set a timeout on forwarding requests to the origin, and avoid long-
 running requests.
 Adjust the timeout setting according to your endpoints' needs. If
 you don't, Azure Front Door might close the connection before the
 origin sends the response.
 You can also lower the default timeout for Azure Front Door if all of
 your origins have a shorter timeout.
 For more information, see   Troubleshooting unresponsive requests .
 Long-running requests consume
 system resources. Timeouts help
 prevent performance issues and
 availability issues by terminating
 requests that take longer than
 expected to complete.
 Use the same host name on Azure Front Door and your origin.
 Azure Front Door can rewrite the host header of incoming requests,
 which is useful when you have multiple custom domain names that
 route to one origin. However, rewriting the host header might
 cause issues with request cookies and URL redirection. For more
 Set the same host name to prevent
 malfunction with session affinity,
 authentication, and authorization.
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 information, see [Preserve the original HTTP host name]
 (/azure/architecture/best-practices/host-name-preservation
 between a reverse proxy and its origin web application).
 Decide if your application requires   session affinity . If you have high
 reliability requirements, we recommend that you disable session
 affinity.
 With session affinity, user
 connections stay on the same
 origin during the user session. In
 some situations, a single origin
 might become overloaded with
 requests while other origins are
 idle.
 If that origin becomes unavailable,
 the user experience might be
 disrupted.
 Take advantage of the   rate-limiting rules   that are included with a
 web application firewall (WAF).
 Limit requests to prevent clients
 from sending too much traffic to
 your application. Rate limiting can
 help you avoid problems like a
 retry storm.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals
 by applying approaches to the technical design in restricting traffic coming through Azure
 Front Door.
 Start your design strategy based on the   design review checklist for Security . Identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Security
 Workload design checklist
 Review the security baseline for   Azure Front Door . ＂
 Protect the origin servers . Azure Front Door is the front end, and is the single point of
 ingress to the application.
 Azure Front Door uses Azure Private Link to access an application's origin. Private Link
 creates segmentation so that the origins don't need to expose public IP addresses and
 ＂
endpoints. For more information, see   Secure your origin with Private Link in Azure Front
 Door Premium .
 Configure your back-end services to accept only requests with the same host name that
 Azure Front Door uses externally.
 Allow only authorized access to the control plane . Use Azure Front Door   role-based
 access control (RBAC)   to restrict access to only the identities that need it.
 ＂
 Block common threats at the edge . WAF is integrated with Azure Front Door. Enable WAF
 rules on the front ends to protect applications from common exploits and vulnerabilities at
 the network edge, closer to the attack source. Consider geo-filtering to restrict access to
 your web application by countries or regions.
 For more information, see   Azure Web Application Firewall on Azure Front Door .
 ＂
 Protect against unexpected traffic .   The architecture of Azure Front Door provides built-in
 DDoS protection   to protect application endpoints from DDoS attacks. If you need to
 expose other public IP addresses from your application, consider adding the Azure DDoS
 Protection standard plan for those addresses for advanced protection and detection
 capabilities.
 There are also WAF rule sets that detect bot traffic or unexpectedly large volumes of traffic
 that could potentially be malicious. Where possible, use capabilities that perform threat
 analysis with AI-powered security capabilities. For example,   Azure Web Application Firewall
 integration with Microsoft Security Copilot   can expedite threat identification by
 summarizing contextual insights and threat mitigation suggestions.
 ＂
 Protect data in transit . Enable end-to-end Transport Layer Security (TLS), HTTP to HTTPS
 redirection, and managed TLS certificates when applicable. For more information, see   TLS
 best practices for Azure Front Door .
 ＂
 Monitor anomalous activity . Regularly review the logs to check for attacks and false
 positives. Send   WAF logs from Azure Front Door   to your organization's centralized security
 information and event management (SIEM), such as Microsoft Sentinel, to detect threat
 patterns and incorporate preventative measures in the workload design.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Enable WAF rule sets that detect and block potentially
 malicious traffic. This feature is available on the
 Premium tier. We recommend these rule sets:
 -   Default
 -   Bot protection
 -   IP restriction
 -   Geo-filtering
 -   Rate limiting
 Default rule sets are updated frequently based
 on OWASP top-10 attack types and
 information from Microsoft Threat Intelligence.
 The specialized rule sets detect certain use
 cases. For example, bot rules classify bots as
 good, bad, or unknown based on the client IP
 addresses. They also block bad bots and
 known IP addresses and restrict traffic based
 on geographical location of the callers.
 By using a combination of rule sets, you can
 detect and block attacks with various intents.
 Create exclusions   for managed rule sets.
 Test a WAF policy in detection mode for a few weeks
 and adjust any false positives before you deploy it.
 Reduce false positives and allow legitimate
 requests for your application.
 Send the   host header   to the origin.   The back-end services should be aware of the
 host name so that they can create rules to
 accept traffic only from that host.
 Secure the connections   from Azure Front Door to your
 origins.   Enable Private Link connectivity   to supported
 origins. If your origin doesn't support Private Link
 connectivity, use service tags and the   X-Azure-FDID
 header to verify the source of the request is your Azure
 Front Door profile.
 Ensure that all traffic flows through Azure Front
 Door, and gets the security benefits such as
 DDoS protection and WAF inspection.
 Enable end-to-end TLS, HTTP to HTTPS redirection, and
 managed TLS certificates when applicable.
 Review the   TLS best practices for Azure Front Door .
 Use TLS version 1.2 as the minimum allowed version
 with ciphers that are relevant for your application.
 Azure Front Door managed certificates should be your
 default choice for ease of operations. However, if you
 want to manage the lifecycle of the certificates, use
 your own certificates in   Azure Front Door custom
 domain   endpoints and store them in Key Vault.
 TLS ensures that data exchanges between the
 browser, Azure Front Door, and the origins are
 encrypted to prevent tampering.
 Key Vault offers managed certificate support
 and simple certificate renewal and rotation.
 Cost Optimization
Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Azure Front
 Door and its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Workload design checklist
 Review service tiers and pricing . Use the   pricing calculator   to estimate the realistic costs
 for each tier of Azure Front Door.   Compare the features   and suitability of each tier for your
 scenario. For instance, only the Premium tier supports connecting to your origin via Private
 Link.
 The Standard SKU is more cost-effective and suitable for moderate traffic scenarios. In the
 Premium SKU, you pay a higher unit rate, but you gain access to security benefits and
 advanced features like managed rules in WAF and Private Link. Consider the tradeoffs on
 reliability   and   security   based on your business requirements.
 ＂
 Consider bandwidth costs . The bandwidth costs of Azure Front Door depend on the tier
 that you choose and the type of data transfer. To learn about Azure Front Door billing, see
 Understand Azure Front Door billing .
 Azure Front Door provides built-in reports for billable metrics. To assess your costs related
 to bandwidth and where you can focus your optimization efforts, see   Azure Front Door
 reports .
 ＂
 Optimize incoming requests . Azure Front Door bills the incoming requests. You can set
 restrictions in your design configuration.
 Reduce the number of requests by using design patterns like   Backend for Frontends   and
 Gateway Aggregation . These patterns can improve the efficiency of your operations.
 WAF rules restrict incoming traffic, which can optimize costs. For example, use rate limiting
 to prevent abnormally high levels of traffic, or use geo-filtering to allow access only from
 specific regions or countries.
 ＂
Recommendation   Benefit
 Use caching   for endpoints that support it.   Caching optimizes data transfer costs because it
 reduces the number of calls from your Azure Front
 Door instance to the origin.
 Consider enabling file compression .
 For this configuration, the application must
 support compression and caching must be
 enabled.
 Compression reduces bandwidth consumption and
 improves performance.
 Disable health checks in origin groups with a
 single origin.
 If you have only one origin configured in your
 Azure Front Door origin group, these calls are
 unnecessary.
 You can save on bandwidth costs by disabling health
 check requests that aren't required to make routing
 decisions.
 Use resources efficiently . Azure Front Door uses a routing method that helps with
 resource optimization. Unless the workload is extremely latency sensitive, distribute traffic
 evenly across all environments to effectively use deployed resources.
 Azure Front Door endpoints can serve many files. One way to reduce bandwidth costs is to
 use compression.
 Use caching in Azure Front Door for content that doesn't change often. Because content is
 served from a cache, you save on bandwidth costs that are incurred when the request is
 forwarded to the origins.
 ＂
 Consider using a shared instance that's provided by the organization . Costs incurred
 from centralized services are shared between the workloads. However, consider the
 tradeoff with   reliability . For mission-critical applications that have high availability
 requirements, we recommend an autonomous instance.
 ＂
 Pay attention to the amount of data logged . Costs related to both bandwidth and
 storage can accrue if certain requests aren't necessary or if logging data is retained for a
 long period of time.
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Operational Excellence
Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Azure Front Door.
 Recommendation   Benefit
 Use HTTP to HTTPS redirection   to support
 forward compatibility.
 When redirection is enabled, Azure Front Door automatically
 redirects clients that are using older protocol to use HTTPS
 for a secure experience.
 Workload design checklist
 Use infrastructure as code (IaC) technologies . Use IaC technologies like   Bicep and Azure
 Resource Manager templates   to provision the Azure Front Door instance. These declarative
 approaches provide consistency and straightforward maintenance. For example, by using
 IaC technologies, you can easily adopt new ruleset versions. Always use the latest API
 version.
 ＂
 Simplify configurations . Use Azure Front Door to easily manage configurations. For
 example, suppose your architecture supports microservices. Azure Front Door supports
 redirection capabilities , so you can use path-based redirection to target individual services.
 Another use case is the configuration of wildcard domains.
 ＂
 Handle progressive exposure . Azure Front Door provides   multiple routing methods . For a
 weighted load balancing approach   you can use a canary deployment to send a specific
 percentage of traffic to an origin. This approach helps you test new features and releases
 in a controlled environment before you roll them out.
 ＂
 Collect and analyze operational data as part of your workload monitoring . Capture
 relevant Azure Front Door logs and metrics with Azure Monitor Logs. This data helps you
 troubleshoot, understand user behaviors, and optimize operations.
 ＂
 Offload certificate management to Azure . Ease the operational burden associated with
 certification rotation and renewals.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Capture logs and metrics .
 Include resource activity logs, access logs,
 health probe logs, and WAF logs.
 Set up alerts .
 Monitoring ingress flow is a crucial part of monitoring an
 application. You want to track requests and make
 performance and security improvements. You need data to
 debug your Azure Front Door configuration.
 With alerts in place, you can get instant notifications of any
 critical operational issues.
 Review the   built-in analytics reports .   A holistic view of your Azure Front Door profile helps drive
 improvements based on traffic and security reports through
 WAF metrics.
 Use managed TLS certificates   when
 possible.
 Azure Front Door can issue and manage certificates for you.
 This feature eliminates the need for certificate renewals and
 minimizes the risk of an outage due to an invalid or expired
 TLS certificate.
 Use wildcard TLS certificates   with
 managed certificate support for automatic
 provisioning and renewal.
 Configure managed certificates for
 wildcard domains to enable automatic
 certificate lifecycle management for
 multiple subdomains under a single
 certificate.
 You don't need to modify the configuration to add or
 specify each subdomain separately. Managed wildcard
 certificates provide automatic provisioning and renewal for
 all subdomains, reducing operational overhead for
 organizations with multiple branded storefronts or services.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for Azure Front Door.
 Performance Efficiency
 Workload design checklist
 Plan capacity by analyzing your expected traffic patterns . Conduct thorough testing to
 understand how your application performs under different loads. Consider factors like
 simultaneous transactions, request rates, and data transfer.
 ＂
Base your SKU choices on that planning. The Standard SKU is more cost-effective and
 suitable for moderate traffic scenarios. If you anticipate higher loads, we recommend the
 Premium SKU.
 Analyze performance data by regularly reviewing performance metrics .   Azure Front
 Door reports   provide insights into various metrics that serve as performance indicators at
 the technology level.
 Use Azure Front Door reports to set realistic performance targets for your workload.
 Consider factors like response times, throughput, and error rates. Align the targets with
 your business requirements and user expectations.
 ＂
 Optimize data transfers.
 Use caching to reduce latency in serving static content, such as images, stylesheets, and
 JavaScript files, or content that doesn't change frequently.
 Optimize your application for caching. Use cache expiration headers in the application
 that control how long the content should be cached by clients and proxies. Longer
 cache validity means less frequent requests to the origin server, which results in
 reduced traffic and lower latency.
 Reduce the size of files that are transmitted over the network. Smaller files lead to faster
 load times and improved user experience.
 Minimize the number of back-end requests in the application.
 For example, a web page displays user profiles, recent orders, balances, and other
 related information. Instead of making separate requests for each set of information,
 use design patterns to structure your application so that multiple requests are
 aggregated into a single request.
 Update clients to use the   HTTP/2 protocol , which can combine multiple requests into a
 single TCP connection.
 Use   WebSockets   to support realtime full-duplex communication, rather than making
 repeated HTTP requests or polling.
 By aggregating requests, you send less data between the front end and the back end
 and establish fewer connections between the client and the back end, which reduces
 overhead. Also, Azure Front Door handles fewer requests, which prevents overload.
 ＂
 Optimize the use of health probes . Get health information from health probes only when
 the state of the origins change. Strike a balance between monitoring accuracy and
 minimizing unnecessary traffic.
 ＂
Recommendation   Benefit
 Enable caching .
 You can optimize   query strings for caching . For
 purely static content, ignore query strings to
 maximize your use of the cache.
 If your application uses query strings, consider
 including them in the cache key. Including the
 query strings in the cache key allows Azure Front
 Door to serve cached responses or other responses,
 based on your configuration.
 Azure Front Door offers a robust content delivery
 network solution that caches content at the edge
 of the network. Caching reduces the load on the
 origin servers and reduces data movement across
 the network, which helps offload bandwidth usage.
 Use file compression   when you're accessing
 downloadable content.
 Compression in Azure Front Door helps deliver
 content in the optimal format, has a smaller
 payload, and delivers content to the users faster.
 When you configure health probes in Azure Front
 Door, consider using   HEAD   requests instead of   GET
 requests.
 HEAD   requests let you query a state change without
 fetching its entire content.
 Health probes are typically used to assess the health of multiple origins within a group. If
 you have only one origin configured in your Azure Front Door origin group, disable health
 probes to reduce unnecessary traffic on your origin server. Because there's only one
 instance, the health probe status won't impact routing.
 Review the origin routing method . Azure Front Door provides various routing methods,
 including latency-based, priority-based, weighted, and session affinity-based routing, to
 the origin. These methods significantly affect your application's performance. To learn
 more about the best traffic routing option for your scenario, see   Traffic routing methods to
 origin .
 ＂
 Review the location of origin servers . Your origin servers' location impacts the
 responsiveness of your application. Origin servers should be closer to the users. Azure
 Front Door ensures that users from a specific location access the nearest Azure Front Door
 entry point. The performance benefits include faster user experience, better use of latency-
 based routing by Azure Front Door, and minimized data transfer time by using caching,
 which stores content closer to users.
 For more information, see   Traffic by location report .
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 The health probe reads only the status code, not
 the content.
 Evaluate whether you should enable   session affinity
 when requests from the same user should be
 directed to the same origin server.
 From a reliability perspective, we don't recommend
 this approach. If you use this option, the application
 should gracefully recover without disrupting user
 sessions.
 There's also a tradeoff on load balancing because it
 restricts the flexibility of distributing traffic across
 multiple origins evenly.
 Optimize performance and maintain continuity for
 user sessions, especially when applications rely on
 maintaining state information locally.
 Azure provides an extensive set of built-in policies related to Azure Front Door and its
 dependencies. Some of the preceding recommendations can be audited through Azure
 Policies. For example, you can check whether:
 You need the Premium tier to support managed WAF rules and Private Link in Azure Front
 Door profiles.
 You need to use the minimum TLS version, which is version 1.2.
 You need secure, private connectivity between Azure Front Door Premium and Azure PaaS
 services.
 You need to enable resource logs. WAF should have request body inspection enabled.
 You need to use policies to enforce the WAF rule set. For example, you should enable bot
 protection and turn on rate-limiting rules.
 For comprehensive governance, review the   built-in definitions for Azure Content Delivery
 Network   and other Azure Front Door policies that are listed in   Azure Policy built-in policy
 definitions .
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Azure policies
 Azure Advisor recommendations
Foundational architecture that demonstrates the key recommendations:   AKS baseline for
 multiregion clusters .
 Azure Front Door
 Best practices for Azure Front Door
 Example architecture
 Related content
Architecture best practices for Azure
 Functions
 Azure Functions is a serverless compute service that you can use to run event-driven code
 without having to manage the infrastructure directly. Azure Functions is a function as a service
 offering that abstracts the underlying infrastructure. This abstraction allows you to focus on
 your code. Azure Functions automatically scales based on demand and charges you only for
 the resources consumed during operation.
 This article assumes that as an architect, you've reviewed the   compute decision tree   and chose
 Azure Functions as the compute solution for your workload. The guidance in this article
 provides architectural recommendations that are mapped to the principles of the   Well-
 Architected Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resource:
 Function apps
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 The   Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 > [!NOTE]
 This service guide builds on guidance in the   Azure App Service (Web Apps)   service guide.
 Azure Functions is a serverless compute service. Functions are deployed on App Service
 plans, which provide the underlying compute infrastructure for your workload. You can
 choose from several hosting plans.
 The Consumption plan is fully managed and doesn't support access to the associated App
 Service instance. The Dedicated and Premium hosting plans give you the ability to
 configure and manage the App Service instance. Refer to the App Service service guide for
 recommendations and considerations when you choose the Dedicated or Premium
 hosting plan.
 Reliability
Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the specific features and
 configurations of Azure Functions. Extend the strategy to include more approaches as needed.
 Workload design checklist
 Understand the triggers:   Ensure that you fully understand how Azure Functions is
 triggered. Triggers include HTTP requests, timers, queues, and more. Choose triggers that
 match the reliability requirements of your application.
 For example, if your function processes messages from a queue, ensure that the queue
 itself is resilient and that messages can be reprocessed if a failure occurs.
 ＂
 Implement retries and durable patterns:   Use built-in retry policies for transient failures.
 For more complex workflows, consider using the Durable Functions extension of Azure
 Functions. It provides state management and coordination across multiple function
 operations.
 Durable Functions is particularly useful for scenarios that require reliability across long-
 running workflows. It supports automatic retries and durable task management.
 ＂
 Ensure proper exception handling:   Implement robust exception handling to help ensure
 that functions fail gracefully. Log errors and consider implementing alerting mechanisms
 for critical failures.
 ＂
 Plan for scalability:   Azure Functions automatically scales out based on demand. Ensure
 that your application is designed to handle spikes by testing its performance under load.
 Consider using Application Insights to monitor performance and track how your functions
 scale in real time.
 ＂
 Design for idempotency:   Ensure that your functions can be safely retried without causing
 unintended side effects. Idempotency is crucial for functions that interact with external
 systems or modify data.
 ＂
 Use Durable Functions for long-running operations:   For operations that require
 orchestration or long-running processes, use Durable Functions to maintain state and help
 ensure reliability across multiple steps.
 ＂
 Monitor the health of your solution:   Integrate your Azure Functions solution into your
 overall workload health monitoring and alerting system.
 ＂
 Configuration recommendations
Recommendation   Benefit
 Configure   automatic retries   for transient errors. Learn
 more about   Azure Functions error handling and
 retries .
 Improves reliability by automatically retrying
 failed runs, which reduces the likelihood of data
 loss or interruption.
 Use   Durable Functions   for orchestrating complex
 workflows and long-running processes.   Learn more
 about Durable Functions .
 Provides reliable operation of long-running
 workflows, with built-in state management and
 automatic retries.
 Implement   monitoring   and   centralized logging   by
 using Application Insights.   Set up Application
 Insights .
 Enhances monitoring and troubleshooting by
 providing detailed insights into function
 operations and dependencies.
 Scale out automatically   based on the Functions
 hosting plan, trigger type, and demand.   Learn more
 about scaling .
 Helps ensure that your application can handle
 increases in traffic without manual intervention,
 which improves reliability and performance.
 Use Availability Zones for enhanced resilience.   The
 Flex Consumption plan   supports deployment across
 Availability Zones for zone-redundant resilience.
 Provides protection against datacenter-level
 failures through automatic failover across
 availability zones, enhancing overall application
 reliability.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design around Azure Functions.
 Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 ﾉ   Expand table
 Security
 Workload design checklist
 Use managed identities:   Enable   managed identities   for your function apps to securely
 access other Azure services without needing to manage credentials.
 ＂
 Secure your function app with Microsoft Entra ID:   Restrict access to your functions by
 configuring Azure Functions to require   Microsoft Entra ID authentication .
 ＂
Recommendation   Benefit
 Enable managed identities   for secure access to
 Azure resources.   Enable managed identities
 Simplifies credential management by eliminating
 the need to store and rotate secrets. This
 approach enhances security.
 Use   Azure Key Vault   for secrets management and
 regular rotation.   Integrate Key Vault with Azure
 Functions .
 Helps protect sensitive information, such as API
 keys and connection strings, by storing it
 securely and automating secret rotation when it
 isn't feasible to use a managed identity.
 Integrate with a virtual network   and use   private
 endpoints .
 Secures function apps by restricting access to
 your internal network and preventing exposure
 to the public internet.
 Virtual network integration and private endpoints
 aren't available in the Consumption hosting plan.
 Use network-restricted Key Vault and App
 Configuration access.   The   Flex Consumption plan
 supports network-restricted references to Key Vault
 and App Configuration services.
 Enhances security by enabling secure access to
 configuration and secrets through private
 network connectivity, reducing exposure to
 public endpoints.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Azure
 Functions and its environment.
 Apply network security controls:   Understand the available   Azure Functions networking
 options   for your hosting model to help secure the Azure Functions networking
 configuration. Secure the networking to meet your requirements.
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Cost Optimization
 Workload design checklist
Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Recommendation   Benefit
 Use the   Consumption plan   for workloads with
 unpredictable traffic.   Understand the
 Consumption plan .
 Reduces costs by charging only for the resources used
 when functions are performed, which avoids costs
 associated with idle resources.
 Consider the Flex Consumption plan   for
 workloads requiring both cost efficiency and
 advanced features. See,   Flex Consumption .
 Combines serverless cost benefits with enhanced
 capabilities like Availability Zones and VNet integration,
 providing cost optimization with improved reliability
 and security features.
 Reserve capacity for   Elastic Premium plans   or
 Dedicated App Service plans   if your workload
 is predictable.
 Lowers costs through discounted pricing for predictable
 workloads with steady usage patterns.
 Regularly   monitor costs   and set up alerts for
 anomalies.   Monitor costs with alerts .
 Helps identify cost spikes early, which enables proactive
 management and optimization.
 Choose the right pricing plan:   Azure Functions has multiple pricing plans, including the
 Consumption plan, Premium plan, and Dedicated (App Service) plan. Choose a   pricing plan
 that aligns with your workload and cost considerations.
 The Consumption plan is ideal for unpredictable workloads that have infrequent
 operations because you only pay for the operation time and resources consumed. When
 your app is idle, you aren't charged.
 ＂
 Optimize operation time:   Reduce operation time by optimizing function code. Minimize
 the use of external dependencies and optimize code logic to decrease the duration of
 each operation.
 ＂
 Monitor and analyze costs:   Regularly monitor function app usage and costs by using
 Microsoft Cost Management   and set up alerts to detect cost anomalies.
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Operational Excellence
Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for
 achieving those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Azure Functions.
 Recommendation   Benefit
 Automate deployments with   CI/CD pipelines   by
 using Azure DevOps or GitHub Actions.   Set up CI/CD .
 Improves deployment consistency, reduces
 manual errors, and accelerates time-to-market for
 new features.
 Use   deployment slots   for staging changes before the
 production release.
 Reduces the risk of introducing errors into
 production and enables safe rollbacks if problems
 are detected.
 Implement   centralized monitoring   using Application
 Insights and Azure Monitor by using available
 metrics .
 Enhances visibility into function performance,
 which helps identify and resolve problems
 quickly.
 Workload design checklist
 Automate deployments:   Use continuous integration and continuous delivery (CI/CD)
 pipelines to automate the deployment of your function apps. Integrate with Azure DevOps
 or GitHub Actions for seamless deployment workflows.
 ＂
 Implement health monitoring:   Use Azure Monitor and Application Insights to track the
 health and performance of your functions. Set up alerts for critical metrics and use custom
 dashboards for real-time insights. For more information, see   Monitor Azure Functions .
 ＂
 Deploy your solution safely:   Understand the   deployment models   available for Azure
 Functions and adopt the model that best meets your safe deployment practices.
 ＂
 Plan for disaster recovery (DR):   Implement DR strategies   by using cross-region DR and
 availability zones for critical functions.
 ＂
 Configuration recommendations
 ﾉ   Expand table
 Performance Efficiency
Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for
 achieving those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for Azure Functions.
 Recommendation   Benefit
 Use the   Elastic Premium plan with a
 prewarmed instance   to minimize cold-start
 latency.   Understand cold starts .
 Reduces the latency associated with cold starts, which
 improves response times for time-sensitive
 applications.
 Optimize function code   to reduce operation
 time. Understand the   best practices for Azure
 Functions .
 Enhances performance by reducing the time and
 resources required for each function to run.
 Enable autoscaling   to automatically adjust
 capacity based on demand.   Configure
 autoscaling .
 Ensures that your function apps can handle varying
 loads without manual intervention. This approach
 helps maintain performance under pressure.
 Workload design checklist
 Optimize cold starts:   Minimize the effects of cold starts by using Premium Flex plans that
 provide prewarmed instances or ensure that your functions remain warm by using
 strategies such as the Azure Functions warmup trigger.
 ＂
 Optimize function code:   Write efficient code to reduce operation time and resource
 consumption. Avoid long-running operations and optimize external service calls.
 ＂
 Enable autoscaling:   Leverage the autoscaling capabilities of Azure Functions to
 automatically scale out based on demand. Ensure that your scaling rules are well-defined
 and tested.
 ＂
 Monitor performance metrics:   Use Application Insights to   monitor key performance
 metrics , such as operation time, CPU, and memory usage. Set up alerts for performance
 degradation.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Azure provides an extensive set of built-in policies related to Azure Functions and its
 dependencies. A set of Azure policies can audit some of the preceding recommendations. For
 example, you can check whether:
 All function apps have managed identities enabled.
 Function apps are using only private endpoints for network security.
 Diagnostic logging is enabled for all function apps.
 For comprehensive governance, review the   Azure Policy built-in definitions   and other policies
 that might affect the security of the network layer.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Foundational architecture that demonstrates the key recommendations:   Web applications
 architecture design .
 Consider the following resources to further explore the recommendations highlighted in this
 document:
 Serverless event processing
 Getting started with Azure Functions
 Last updated on   11/21/2025

---
## 🔗 Related Context Links

* **Pillars**: [Reliability](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/reliability.md) | [Security](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/security.md) | [Performance Efficiency](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/performance_efficiency.md)
* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
