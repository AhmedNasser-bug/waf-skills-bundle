---
title: "Architecture best practices for"
date: "11/26/2025"
source_range: "L24528-L26391"
---

# Architecture best practices for

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L24528-L26391)

 Azure Advisor recommendations
 Example architecture
 Next steps
Architecture best practices for
 Application Insights
 Article   •   11/27/2024
 Application Insights is an extensible application performance management service that
 you can use to monitor live applications and automatically detect performance
 anomalies. It includes powerful analytics tools to help you diagnose problems and
 understand how users interact with your application. This architecture guide provides
 best practices for Application Insights based on the five pillars of the   Azure Well-
 Architected Framework pillars .
 This guide focuses on the interrelated decisions for the following Azure resources:
 Application Insights
 Log Analytics workspaces
 ）   Important
 How to use this guide
 Each section has a   design checklist   that presents architectural areas of concern and
 design strategies that are localized to the technology scope.
 Also included are recommendations on the technology capabilities that can help
 materialize those strategies. The recommendations aren't an exhaustive list of all
 configurations that are available for Application Insights and its dependencies.
 Instead, they provide the key recommendations mapped to the design
 perspectives. Use the recommendations to build your proof-of-concept or to
 optimize your existing environments.
 Technology scope
 > [!NOTE]
 Application Insights stores and exposes data in a Log Analytics workspace. When
 you evaluate your metrics, keep Log Analytics as a critical dependency on
 Application Insights. For more information, see   Well-Architected Framework
 perspective on Log Analytics .
The purpose of the Reliability pillar is to provide continued functionality by   building
 enough resilience and the ability to recover from failures quickly .
 The   Reliability design principles   provide a high-level design strategy applied for
 individual components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine
 its relevance to your business requirements and keep in mind the dependency on Log
 Analytics. Extend the strategy to include more approaches as needed.
 Reliability
 Design checklist for Reliability
 Align your application monitoring design with business objectives and avoid
 unnecessary complexity.   Determine the   number of Application Insights resources
 that you need and where to deploy them.
 ＂
 Configure sampling based on the criticality of the data.   Identify the user and
 system flows of your workload, determine the events that you want to gather, and
 configure sampling accordingly.
 For manually instrumented applications, see   Azure Monitor OpenTelemetry
 Distro   or   Application Insights SDKs (Classic API) .
 For autoinstrumentation, sampling is described in environment-specific articles.
 For more information, see   Configure sampling in Azure Functions .
 ＂
 Create a comprehensive resiliency plan.
 1.   Start by conducting a failure mode analysis to identify potential scenarios
 when Application Insights might fail or become unreachable. These reasons
 can include network problems, authentication problems, or service
 disruptions.
 2.   Determine how your workload should behave if Application Insights is
 unreachable at boot or during runtime based on the criticality of application
 monitoring to your business goals. Define and document the expected
 behavior of your workload.
 3.   Test your resiliency plan. For example, you can validate network failures by
 using a network security group rule, and authenticate failures by changing the
 connection string.
 ＂
 Plan for workspace resiliency and recovery by defining targets for your data
 collection components.
 ＂
Recommendation   Benefit
 Use one Application Insights resource
 per workload per environment, such as
 one for development, one for staging,
 and one for production.
 Using multiple Application Insights resources
 prevents mixing telemetry from different application
 versions and helps ensure that a misconfiguration of
 one resource doesn't affect the logging for another
 environment.
 Deploy your Application Insights
 resource in the same region as the
 underlying   Log Analytics workspace .
 Because Application Insights requires Log Analytics to
 function properly, having both resources in different
 regions doubles the chance for a regional failure to
 cause problems.
 Implement a resilient workspace design
 by using   best practices for Azure Monitor
 Logs .
 Best practices help ensure continuous and robust
 monitoring by minimizing disruptions.
 1.   Assess the criticality of the data that you collect and determine if it needs to
 be recoverable.
 2.   Review service limits for   Application Insights   and   Log Analytics workspace   to
 understand restrictions on data collection and retention, and other aspects of
 the service.
 3.   Consider moving to a   dedicated cluster   to take advantage of workspace
 resilience where the availability of Application Insights telemetry within the
 retention period defined is business critical.
 4.   Use   diagnostic settings   to export platform logs and metrics to the destination
 of your choice (for example, a storage account) for backup and recovery
 purposes.
 Implement a timely and reliable scaling strategy to plan for data ingestion
 growth.   Monitor and adjust limits on sampling and data ingestion as traffic grows
 to prevent data loss because of sampling or exceeding the   daily cap . This helps
 ensure that your data ingestion process scales effectively with traffic increases.
 ＂
 Ensure quick recovery of your application monitoring solution in case of service
 failure.   Adopt infrastructure as code and use   Bicep templates   to create or re-create
 your user experience in Application Insights, including   alerts ,   dashboards , and
 queries . This approach helps ensure that all critical components are quickly
 restored, which minimizes downtime and maintains service reliability.
 ＂
 Recommendations
 ﾉ   Expand table
The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload. Security is one of the most important aspects of any
 architecture. Azure Monitor provides features to employ both the principle of least
 privilege and defense in depth.
 The   Security design principles   provide a high-level design strategy for achieving those
 goals by applying approaches to the technical design of Application Insights. Use the
 following information to maximize the security of Application Insights and help ensure
 that only authorized users access collected data.
 Start your design strategy based on the   design review checklist for Security . Identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to
 include more approaches as needed.
 Security
 Design checklist for Security
 Review the   Azure Monitor security baseline .   It provides guidance on security best
 practices to help secure your cloud solutions on Azure, including Application
 Insights.
 ＂
 Keep Application Insights instrumentation up to date to help ensure that your
 application monitoring solution is secure.   Follow our   SDK update guidance   and
 update Application Insights SDKs (Classic API) at least once a year. We recommend
 that you follow similar practices for the   Azure Monitor OpenTelemetry Distro .
 ＂
 Define a strategy for   handling personal data in Application Insights .   To ensure
 ongoing compliance, regularly verify that the collection and handling of data,
 including IP addresses and personal data,   complies with relevant regulations , such
 as GDPR.
 ＂
 Create intentional segmentation in your application monitoring design.
 Determine the   number of Application Insights resources   that you need.
 ＂
 Use   Azure Monitor customer-managed key .   By default, data in Azure Monitor is
 encrypted with Microsoft-managed keys. You can use your own encryption key to
 protect the data and saved queries in your workspaces. Customer-managed keys in
 Azure Monitor give you greater flexibility to manage access controls to stored data.
 ＂
 Control network traffic.   Consider private connectivity for accessing Azure services.
 Private connectivity effectively isolates your traffic from the public internet. Data
 flows for private networking include both data ingestion and query operations,
 ＂
Recommendation   Benefit
 If your business needs and hosting environment
 don't require manual instrumentation, consider
 using   autoinstrumentation .
 This approach eliminates the need for manual
 SDK updates, requires no code changes, and
 eliminates the overhead of maintaining
 instrumentation code. It can also enhance
 security by helping ensure consistent
 application monitoring without manual
 intervention.
 Use   managed identities   and   Microsoft Entra ID
 for your authentication and authorization needs.
 Eliminates the need for credentials
 management because   Azure manages,
 rotates, and protects these credentials .
 Stop collecting personal data or obfuscate,
 anonymize, or adjust collected data. By default,
 Application Insights   doesn't store IP addresses .
 We recommend that you keep this default
 setting.
 Excludes your data from being considered
 personal   and prevents breaking any
 compliance requirements or local regulations.
 Use one Application Insights resource per
 workload per environment. For example, use one
 for development, one for staging, and one for
 production.
 Using multiple Application Insights resources
 helps ensure data isolation and security, and
 makes it easier to apply environment-specific
 configurations and access controls.
 Use   Azure Private Link   to access Azure services
 over a private endpoint. Follow the configuration
 and limitations. Avoid connecting your AMPLS to
 multiple virtual networks that share the same
 DNS because this causes   wrong private endpoint
 errors.
 A properly configured AMPLS topology
 enhances the confidentiality of your
 workload's logs by keeping logging traffic on
 fully private networks.
 each targeting distinct endpoints. These endpoints can be managed independently.
 This approach allows you to configure private ingestion while maintaining public
 query access, or vice versa. By doing so, you can apply defense-in-depth principles
 by creating localized network controls at all available network boundaries.
 Enhance data protection by securing storage systems and limiting access.   Visit
 the   Log Analytics service guide   to learn about how to secure the data that you
 collect.
 ＂
 Recommendations
 ﾉ   Expand table
 Cost Optimization
Cost Optimization focuses on   detecting spend patterns, prioritizing investments in
 critical areas, and optimizing in others   to meet the organization's budget while
 meeting business requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for
 achieving those goals and making tradeoffs as necessary in the technical design related
 to Application Insights and its environment.
 For more information on how data charges are calculated for the underlying Log
 Analytics workspaces of your Application Insights resources, see   Azure Monitor Logs
 cost calculations and options .
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine tune the design so that the workload aligns with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Design checklist for Cost Optimization
 Review   Azure Monitor pricing   to create a cost model.   Estimate the initial cost,
 run rates, and ongoing costs by using the   pricing calculator   . Notice that
 Application Insights is billed through the Log Analytics workspace into which its log
 data ingested.
 ＂
 Tune the amount of data collected.
 Use   sampling   on an Application Insights-level to reduce data traffic and storage
 costs while preserving a statistically correct analysis of application data.
 Application Insights has several possible   log sources . Use log levels to tune and
 reduce trace log telemetry.
 ＂
 Limit unplanned charges for your workspace.   You can set a daily cap in both
 Application Insights and Log Analytics.
 ＂
 Review costs like regional pricing and available pricing tiers regularly.   The most
 significant charges for most Azure Monitor implementations are typically ingestion
 and retention of data in your Log Analytics workspaces. For more information, see
 Azure Monitor Logs cost calculations and options   or the   Cost Optimization section
 in the Log Analytics service guide.
 ＂
 Remove or optimize legacy, unneeded, and underutilized components of your
 application monitoring solution regularly.   Edit ApplicationInsights.config   to turn
 off collection modules that you don't need. For example, you might decide that
 performance counters or dependency data isn't required. Use telemetry filters or
 ＂
Recommendation   Benefit
 Set a daily cap in both Application Insights and Log
 Analytics , but try to avoid reaching it.
 Reaching the daily cap can cause data to
 not be written in your Log Analytics
 workspace. Setting a cap is a risky but
 effective solution for throttling spend.
 For standard availability tests, the need for testing
 from different locations might vary between
 production and preproduction environments.
 Reduce the number of locations accordingly.
 Tests incur costs, so only have enough
 tests to give you confidence in your
 workload's heath.
 Deploy your Application Insights resource in the
 same region as the underlying Log Analytics
 workspace.
 This approach minimizes latency and
 reduces costs associated with cross-region
 telemetry.
 Decrease the sample rate for less critical flows and
 increase it for flows with high criticality. Use
 telemetry filters for nonessential telemetry.
 Data volume is a cost driver when
 designing your Application Insights
 integration. Reducing data volume
 through sample rates and filters is a
 processors in code to help optimize component costs by not logging or sampling
 irrelevant calls.
 Optimize environment costs.   Determine the   number of Application Insights
 resources   you need and where to deploy them. Optimize log levels and metrics
 collected per environment to manage costs effectively. For example, production
 environments might require different logging levels compared to development
 environments.
 ＂
 Optimize flow costs.   Use telemetry filters or processors in code to help optimize
 component costs by not logging or sampling irrelevant calls.
 ＂
 Optimize code costs.   Make sure to use updated Application Insights SDKs. Earlier
 versions of the ASP.NET Core SDK and Worker Service SDK   collect many counters
 by default , which were collected as custom metrics. Use later versions to specify
 only required counters .
 ＂
 Optimize personnel time.   Use Application Insights experiences such as the
 application map   and   failure and performance views , and customize saved   queries ,
 dashboards   and   workbooks   for your specific workload needs. Keep track of your
 deployments and other events with   Release Annotations .
 ＂
 Recommendations
 ﾉ   Expand table
Recommendation   Benefit
 potential solution to keeping your data
 collection under control.
 Limit the number of Ajax calls   that can be reported
 in every page view, or disable Ajax reporting. If you
 disable Ajax calls, you also disable   JavaScript
 correlation .
 Data volume is a cost driver when
 designing your Application Insights
 integration for your client application.
 Reducing data volume through reduced
 client page reporting is a potential
 solution to keeping your data collection
 costs under control.
 Use   preaggregated metrics   to handle high-volume
 telemetry data more efficiently and limit the use of
 custom metrics. However, the Application Insights
 option to   enable alerting on custom metric
 dimensions   can also increase costs. Use metrics to
 ensure that cost savings are being obtained.
 All custom metrics are stored in both logs
 and metric stores. Preaggregated metrics
 reduce storage costs related to custom
 metrics.
 If your business needs and hosting environment
 don't require manual instrumentation, consider
 using   autoinstrumentation .
 This approach optimizes software
 engineering time by eliminating the need
 for manual SDK updates, code changes
 related to new versions, and the overhead
 of maintaining instrumentation code.
 Limit unwanted trace logging:
 • Remove health checks. See   Filter out noisy traces   in
 Optimizing Cost using the Azure Monitor
 OpenTelemetry Distro   .
 • For Azure Kubernetes Service (AKS), adjust   control
 plane and data plane logs .
 • For Azure Functions,   adapt log levels and scope   to
 optimize log volume.
 Limiting unwanted trace logging reduces
 the amount of stored data, which can
 lower storage costs.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for
 achieving those goals for the operational requirements of the workload.
 Operational Excellence
 Design checklist for Operational Excellence
Start your design strategy based on the   design review checklist for Operational
 Excellence   for defining processes for observability, testing, and deployment related to
 Application Insights.
 Recommendation   Benefit
 If your business needs and hosting
 environment don't require manual
 This approach optimizes software engineering time
 by eliminating the need for manual SDK updates,
 Integrate your application monitoring team members' specializations into a
 robust set of practices to instrument and monitor your workload.   Choose an
 instrumentation method (for example, autoinstrumentation or manual
 instrumentation) that's best for your situation based on your business needs and
 supported environments, languages, and resource providers .
 ＂
 Ensure optimal performance of your application monitoring solution by keeping
 Application Insights instrumentation up to date.   Follow our   SDK update guidance
 and update Application Insights SDKs (Classic API) at least once a year. It's
 recommended to follow similar practices for the   Azure Monitor OpenTelemetry
 Distro . Using the latest SDK or Distro versions   ensures access to support services
 and provides the latest functionality and bug fixes.
 ＂
 Formalize ideation and planning processes.   Use   work item ingetration   to easily
 create work items in GitHub or Azure DevOps that have relevant Application
 Insights data embedded in them.
 ＂
 Configure Application Insights to monitor the availability and responsiveness of
 your web application.   Use built-in features like   queries   and   dashboards   based on
 your specific business needs. After you deploy your application, set up recurring
 tests to monitor availability and responsiveness.
 ＂
 Develop an effective emergency operations practice.   Use   alerts   and   workbooks   to
 identify and respond to incidents. Clearly define human responsiblities. For
 example, determine who reboots the application if your workload fails.
 ＂
 Clearly define your workload's safe deployment practices.   Use   Release
 Annotations   as part of your failure mitigation strategies to keep track of your
 deployments and other events.
 ＂
 Recommendations
 ﾉ   Expand table
Recommendation   Benefit
 instrumentation, consider using
 autoinstrumentation .
 code changes related to new versions, and the
 overhead of maintaining instrumentation code.
 If your business needs require manual
 instrumentation, adopt the   Azure Monitor
 OpenTelemetry Distro .
 Avoid a future forced migration from Application
 Insights SDKs (Classic API) by adopting an
 OpenTelemetry-based instrumentation method.
 Use   connection strings .   Make telemetry ingestion more reliable and remove
 dependencies on global ingestion endpoints.
 Performance Efficiency is about   maintaining user experience even when there's an
 increase in load   by managing capacity. The strategy includes scaling resources,
 identifying and optimizing potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for
 achieving those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance
 Efficiency . Use key performance indicators for Application Insights to define a baseline.
 Performance Efficiency
 Design checklist for Performance Efficiency
 Define performance targets related to your application monitoring requirements.
 Determine the   number of Application Insights resources   you need.
 ＂
 Conduct capacity planning.   Understand usage patterns and how much data is
 coming in, and review ingestion and sample rates.
 ＂
 Select the right region for your application monitoring solution.   Deploy your
 Application Insights resource in the same region as the underlying Log Analytics
 workspace to prevent latency and reliability problems. See   Create a resource .
 ＂
 Evaluate   how many Application Insights resources   you need.   Monitoring mulitple
 applications or application components with a single Application Insights resource
 provides a holistic view, but can also affect the performance of experiences like
 Application Map   and   Usage .
 ＂
 Optimize code and infrastructure.   Regularly evaluate custom Application Insights
 code to reduce complexity, improve performance, and ensure that the code is up to
 date.
 ＂
Recommendation   Benefit
 Use one Application Insights resource per workload per
 environment (such as one for development, one for staging,
 and one for production).
 This approach prevents mixing
 telemetry from different
 application versions.
 When applicable, ensure that   profiling frequency and
 duration is set appropriately .
 Avoid adding excessive overhead
 to the running process.
 Azure provides built-in policies related to Application Insights and its dependencies.
 Some of the preceding recommendations can be audited through Azure Policy. For
 example, you can check whether:
 Application Insights components should prevent log ingestion public networks, or
 sources that Microsoft Entra ID doesn't authenticate.
 You should enforce linking of the Application Insights component to a Log
 Analytics workspace to encrypt logs.
 For comprehensive governance, review the   Azure Policy built-in definitions for
 Application Insights   and other policies that might affect the security of the application
 performance monitoring solution.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments. Currently, Azure provides no Azure Advisor
 recommendations that are specific to Application Insights.
 Understand usage patterns and how much data is coming in by reviewing
 ingestion and sample rates.   To optimize data usage, adjust them accordingly and
 reduce the amount of   custom metrics , for example ITelemetryProcessor.
 ＂
 Continuously optimize performance.   Use built-in features like   Smart Detection ,
 queries , and   dashboards   to find components that show deteriorating performence.
 ＂
 Recommendations
 ﾉ   Expand table
 Azure policies
 Azure Advisor recommendations
Feedback
 Was this page helpful?
 The following are recommendations that can help you improve the cost effectiveness
 and operational excellence of Azure Monitor.
 Cost Optimization
 Operational Excellence
 Application Insights
 Monitoring and diagnostics guidance
 Azure Well-Architected Framework perspective on Log Analytics
 Enable application monitoring in Azure App Service for .NET, Node.js, Python, and
 Java applications
 Enable Azure Monitor OpenTelemetry for .NET, Node.js, Python, and Java
 applications
 Related content
    Yes      No
Architecture best practices for Azure App
 Service (Web Apps)
 09/12/2025
 Azure App Service is a platform as a service (PaaS) that provides a fully managed hosting
 environment for building, deploying, and scaling web applications. As a PaaS solution, App
 Service abstracts the underlying infrastructure, which enables you to focus on your application
 development. The Web Apps feature of App Service runs your apps in the context of an App
 Service plan. This plan determines the resources, operating system, region, and pricing model
 (SKU) that's used to host your app.
 This article assumes that as an architect, you've reviewed the   compute decision tree   and chose
 App Service as the compute for your workload. The guidance in this article provides
 architectural recommendations that are mapped to the principles of the   Well-Architected
 Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resources:
 App Service plans
 Web Apps
 Other Azure offerings are associated with App Service, such as Azure Functions, Azure Logic
 Apps, and App Service Environment. Those offerings are out of scope for this article. App
 Service Environment is referenced occasionally to help clarify features or options of the core
 App Service offerings.
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 The   Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the tiers and features of App
 Service and its dependencies. Extend the strategy to include more approaches as needed.
 Reliability
 Workload design checklist
Prioritize user flows:   Not all flows are equally important. Identify the critical paths in your
 application and assign priorities to each flow to guide your design decisions. User flow
 design can influence which service tiers and the number of instances that you choose for
 an App Service plan and configuration.
 For example, your application might include front-end and back-end tiers that
 communicate through a message broker. You might choose to segment the tiers in
 multiple web apps to allow for independent scaling, lifecycle management, and
 maintenance. If you place a large application in a single plan, it can result in memory or
 CPU problems that affect reliability.
 You might need more instances on the front end for optimal performance on the UI side.
 However, the back end might not require the same number of instances.
 ＂
 Anticipate potential failures:   Plan mitigation strategies for potential failures. The following
 table shows examples of failure mode analysis.
 Failure   Mitigation
 Failure of underlying or
 abstracted App Service
 components
 Have component redundancy in instances and dependencies.
 Monitor the health of instances, network performance, and
 storage performance.
 Failure of external dependencies   Use design patterns such as the   Retry pattern   and the   Circuit
 Breaker pattern . Monitor the external dependencies and set
 appropriate time-outs.
 Failure because of traffic getting
 routed to unhealthy instances
 Monitor instance health. Consider responsiveness, and avoid
 sending requests to unhealthy instances.
 For more information, see   Failure mode analysis for Azure applications .
 ＂
 ﾉ   Expand table
 Build redundancy:   Build redundancy in the application and supporting infrastructure.
 Spread instances across availability zones to improve fault tolerance. Traffic is routed to
 other zones if one zone fails. Deploy your application across multiple regions to help
 ensure that your app remains available, even if an entire region experiences an outage.
 Build similar levels of redundancy in dependent services. For instance, application
 instances bind to blob storage. Consider configuring the associated storage account with
 zone-redundant storage if an application uses a zone-redundant deployment.
 ＂
 Use multiple instances:   An immediate single-point-of-failure occurs if you run your app
 on only one instance. Allocate multiple instances to your app to help ensure high
 availability. If one instance fails, other instances can still handle incoming requests. Your
 ＂
app code should be able to handle multiple instances without synchronization issues when
 reading from data sources or writing to data sources.
 Have redundancy in networking components. For example, use zone-redundant IP
 addresses and load balancers.
 Have a reliable scaling strategy:   Unexpected load on an application can make it
 unreliable. Consider the right scaling approach based on your workload characteristics.
 Horizontal scaling, or   scaling out , allows you to add more instances to distribute the load.
 Vertical scaling, or   scaling up , increases the capacity of an existing instance, such as CPU or
 memory. Be cautious of over-provisioning because adding unnecessary instances increases
 costs without tangible performance benefits.
 You can sometimes scale up to handle the load. However, if the load continues to increase,
 scale out to new instances. Choose the automatic, or   autoscaling , approach over the
 manual approach. Always maintain a buffer of extra capacity during scaling operations to
 prevent performance degradation.
 The   App Service plan tier   that you choose affects scaling in terms of the number of
 instances and the compute units.
 Consider network protocol requirements when designing your scaling strategy, ensuring
 that both IPv4 and IPv6 traffic patterns are covered. App Service supports inbound IPv6
 connectivity alongside IPv4. IPv6-only networks can overcome IPv4 address exhaustion
 issues. However, IPv6-only clients, require IPv4-to-IPv6 translation services when IPv6 is
 not enabled, creating potential network translation overhead. For more information, see
 Inbound and outbound IP addresses in Azure App Service .
 ＂
 Ensure proper app initialization so that new instances warm up quickly and can receive
 requests.   Strive for stateless applications when possible. Reliably scaling state with new
 instances can increase complexity. Consider an external data store that you can scale
 independently if you need to store application state. Storing session state in memory can
 result in losing session state when there's a problem with the application or App Service. It
 also limits the possibility of spreading the load across other instances.
 Regularly test your autoscaling rules. Simulate load scenarios to verify that your app scales
 as expected. You should log scaling events so that you can troubleshoot problems that
 might arise and optimize your scaling strategy over time.
 App Service has a limitation on the number of instances within a plan, which can affect
 scaling reliability. To address this, one strategy is to deploy identical stamps, with each
 stamp running its own App Service plan instance and endpoint. It's essential that you front
 all stamps with an external load balancer to distribute traffic across them. Use Azure
 Application Gateway for single-zone deployments and Azure Front Door for multiple-
 ＂
region deployments. This approach is ideal for mission-critical applications when reliability
 is crucial. For more information, see   Mission-critical baseline with App Service .
 Plan your recoverability:   Redundancy is crucial for business continuity. Fail over to another
 instance if one instance is unreachable. Explore automatic healing capabilities in App
 Service, such as automatic repair of instances.
 Implement design patterns to handle graceful degradation for transient failures, such as
 network connectivity problems and large-scale events like regional outages. Consider the
 following design patterns:
 The Bulkhead pattern   segments your application into isolated groups to prevent a
 failure from affecting the entire system.
 The Queue-Based Load Leveling pattern   queues work items that serve as a buffer to
 smooth out traffic spikes.
 The Retry pattern   handles transient failures because of network glitches, dropped
 database connections, or busy services.
 The Circuit Breaker pattern   prevents an application from repeatedly trying to perform an
 operation that's likely to fail.
 You can use WebJobs to run background tasks in your web app. To run those tasks reliably,
 ensure that the app that hosts your job runs continuously on a schedule or based on
 event-driven triggers.
 For more information, see   Architecture design patterns that support reliability .
 ＂
 Conduct reliability testing:   Conduct load testing to evaluate your application's reliability
 and performance under load. Test plans should include scenarios that validate your
 automated recovery operations.
 Use fault injection to intentionally introduce failures and validate your self-healing and
 self-preservation mechanisms. For more information, see   Azure Chaos Studio fault and
 action library .
 App Service imposes resource limits on hosted apps. The App Service plan determines
 these limits. Make sure that your tests confirm that the app runs within those resource
 limits. For more information, see   App Service limits .
 ＂
 Use the health check feature to identify unresponsive workers:   App Service has built-in
 capabilities that periodically ping a specific path of your web application. The platform
 pings this path to determine whether your application is healthy and responds to requests.
 ＂
Recommendation   Benefit
 (App Service) Choose the Premium v3 tier of an
 App Service plan for production workloads.
 Set the maximum and minimum number of
 workers according to your capacity planning. For
 more information, see   App Service plan overview .
 A Premium v3 App Service plan provides advanced
 scaling features and ensures redundancy if failures
 occur.
 (App Service)   Enable zone redundancy .
 Consider provisioning more than three instances
 to enhance fault tolerance.
 Check regional support for zone redundancy
 because not all regions have this feature.
 Your application can withstand failures in a single
 zone when multiple instances are spread across
 zones. Traffic automatically shifts to healthy
 instances in other zones and maintains application
 reliability if one zone is unavailable.
 (Web Apps) Consider disabling the application
 request routing (ARR) affinity feature. ARR affinity
 creates sticky sessions that redirect users to the
 node that handled their previous requests.
 Incoming requests are evenly distributed across all
 available nodes when you disable ARR affinity.
 Evenly distributed requests prevent traffic from
 overwhelming any single node. Requests can be
 seamlessly redirected to other healthy nodes if a
 node is unavailable.
 Avoid session affinity to ensure that your App
 Service instance remains stateless. A stateless App
 Service instance reduces complexity and ensures
 When your site is scaled out to multiple instances, App Service excludes any unhealthy
 instances from serving requests. This process improves your overall availability.
 Your app's health check path should poll the essential components of your application,
 such as your database, cache, or messaging service. This step helps ensure that the status
 returned by the   health check path   is an accurate picture of the overall health of your
 application.
 Use the auto-heal feature:   Sometimes your application might experience unexpected
 behaviors that a simple restart can solve. Use the auto-heal feature to define a   condition
 that triggers auto-heal and the   action   that auto-heal initiates when that condition is met.
 For more information, see   App Service diagnostics overview .
 ＂
 App Service resiliency score report:   To review tailored best practice recommendations,
 see the   App Service diagnostics overview .
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 consistent behavior across nodes.
 Remove sticky sessions so that App Service can add
 or remove instances to scale horizontally.
 (App Service) Do not use App Service's   back up
 and restore   functionality for linked databases.
 Using native backup and restore tools for your
 linked databases provides a more reliable and
 tunable recovery solution for the state store of your
 web app.
 Backing up linked databases through App Service is
 deprecated .
 (Web Apps)   Define automatic healing rules   based
 on request count, slow requests, memory limits,
 and other indicators that are part of your
 performance baseline. Consider this configuration
 as part of your scaling strategy.
 Automatic healing rules help your application
 recover automatically from unexpected problems.
 The configured rules trigger healing actions when
 thresholds are breached.
 Automatic healing enables automatic proactive
 maintenance.
 (Web Apps)   Enable the health check feature   and
 provide a path that responds to the health check
 requests.
 Health checks can detect problems early. Then the
 system can automatically take corrective actions
 when a health check request fails.
 The load balancer routes traffic away from unhealthy
 instances, which directs users to healthy nodes.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design around hosting on App Service.
 Start your design strategy based on the   design review checklist for Security   and identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Security
 Workload design checklist
 Review security baselines:   To enhance the security posture of your application that's
 hosted on an App Service plan, review the   security baseline for App Service .
 ＂
Use the latest runtime and libraries:   Thoroughly test your application builds before you
 do updates to catch problems early and help ensure a smooth transition to the new
 version. App Service supports the   language runtime support policy   for updating existing
 stacks and retiring end-of-support stacks.
 ＂
 Create segmentation through isolation boundaries to contain breaches:   Apply identity
 segmentation. For example, implement role-based access control (RBAC) to assign specific
 permissions based on roles. Follow the principle of least privilege to limit access rights to
 only what's necessary. Also create segmentation at the network level.   Integrate App
 Service apps with an Azure virtual network   for isolation and define network security
 groups (NSGs) to filter traffic.
 App Service plans provide the App Service Environment tier that provides a high degree of
 isolation. With App Service Environment, you get dedicated compute and networking.
 ＂
 Apply access controls on identities:   Restrict inward access to the web app and outward
 access from the web app to other resources. This configuration applies access controls on
 identities and helps maintain the workload's overall security posture.
 Use Microsoft Entra ID for all authentication and authorization needs. Use built-in roles,
 such as a   Web Plan Contributor ,   Website Contributor , and a   generic Contributor, Reader,
 and Owner .
 ＂
 Apply network security controls:   Integrate your App Service with a virtual network to
 control the outbound traffic. Use private endpoints to control inbound traffic, limit access
 to your App Service instance from within your virtual network, and disable public internet
 access. For more information, see   Network routing .
 Deploy a web application firewall (WAF) to help protect against common vulnerabilities.
 Both Application Gateway and Azure Front Door have integrated WAF capabilities.
 Configure the reverse proxy rules and network settings appropriately to achieve the
 desired level of security and control. For example, add NSG rules on the private endpoint
 subnet to only accept traffic from the reverse proxy.
 Egress traffic from the application to other PaaS services should be over private endpoints.
 Consider placing a firewall component to restrict egress traffic to the public internet. Both
 approaches help prevent data exfiltration.
 For more information, see   App Service networking features .
 ＂
 Encrypt data:   Help protect data in transit by using end-to-end Transport Layer Security
 (TLS). Use your   customer-managed keys   for full encryption of data at rest.
 ＂
Recommendation   Benefit
 (Web Apps)   Assign managed identities   to the web app. To
 maintain isolation boundaries, don't share or reuse identities
 The application retrieves secrets from
 Key Vault to authenticate outward
 Don't use legacy protocols such as TLS 1.0 and 1.1. Ensure that all web apps use HTTPS
 only and enforce TLS 1.2 or higher. The default minimum TLS version is 1.2. For more
 information, see   App Service TLS overview .
 All of your App Service instances have a default domain name. Use a custom domain and
 secure that domain by using certificates.
 End-to-end TLS encryption:   End-to-end TLS encryption is available in premium App
 Service plans. This feature encrypts your traffic throughout the entire transaction, which
 minimizes the risk of traffic interception.
 ＂
 Reduce the attack surface:   Remove default configurations that you don't need. For
 example, disable remote debugging, local authentication for Source Control Manager
 (SCM) sites, and basic authentication. Disable unsecured protocols like HTTP and File
 Transfer Protocol (FTP). Enforce configurations by using Azure policies. For more
 information, see   Azure policies .
 ＂
 Implement restrictive cross-origin resource sharing (CORS) policies:   Use restrictive CORS
 policies in your web app to only accept requests from the allowed domains, headers, and
 other criteria. Enforce CORS policies by using built-in Azure policy definitions.
 ＂
 Use managed identities:   Enable   managed identities   for your App Service instance to more
 securely access other Azure services without needing to manage credentials.
 ＂
 Protect application secrets:   You need to handle sensitive information, like API keys or
 authentication tokens. Instead of hardcoding these secrets directly into your application
 code or configuration files, you can use Azure Key Vault references in app settings. When
 the application starts, App Service automatically retrieves the secret values from Key Vault
 by using the app's managed identity.
 ＂
 Enable resource logs for your application:   Enable resource logs for your application to
 create comprehensive activity trails that provide valuable data during investigations that
 follow security incidents. For more information, see   Azure Monitor resource logs .
 Consider logging as part of your threat modeling process when you assess threats.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 across applications.
 Make sure that you   securely connect to your container
 registry   if you use containers for your deployment.
 communication from the application.
 Azure manages the identity and doesn't
 require you to provision or rotate any
 secrets.
 You have distinct identities for
 granularity of control. Distinct identities
 make revocation easy if an identity is
 compromised.
 (Web Apps) Configure   custom domains   for applications.
 Disable HTTP and only accept HTTPS requests.
 Custom domains enable secure
 communication through HTTPS by using
 TLS protocol, which helps ensure the
 protection of sensitive data and builds
 user trust.
 (Web Apps) Evaluate whether   App Service built-in
 authentication   is the right mechanism to authenticate users
 that access your application. App Service built-in
 authentication integrates with Microsoft Entra ID. This feature
 handles token validation and user identity management
 across multiple sign-in providers and supports OpenID
 Connect. With this feature, you don't have authorization at a
 granular level, and you don't have a mechanism to test
 authentication.
 When you use this feature, you don't
 have to use authentication libraries in
 application code, which reduces
 complexity. The user is already
 authenticated when a request reaches
 the application.
 (Web Apps) Configure the application for   virtual network
 integration .
 Use   private endpoints for App Service apps . Block all public
 traffic.
 Route the   container image pull through the virtual network
 integration. All   outgoing traffic from the application   passes
 through the virtual network.
 Get the security benefits of using an
 Azure virtual network. For example, the
 application can securely access
 resources within the network.
 Add a private endpoint to help protect
 your application. Private endpoints limit
 direct exposure to the public network
 and allow controlled access through the
 reverse proxy.
 (Web Apps) To implement hardening:
 -   Disable basic authentication   that uses a username and
 password in favor of Microsoft Entra ID-based authentication.
 - Turn off remote debugging so that inbound ports aren't
 opened.
 - Enable   CORS policies   to tighten incoming requests.
 - Disable protocols, such as   FTP .
 We don't recommend basic
 authentication as a secure deployment
 method. Microsoft Entra ID employs
 OAuth 2.0 token-based authentication,
 which provides numerous advantages
 and enhancements that address the
 limitations that are associated with basic
 authentication.
 Policies restrict access to application
 resources, only allow requests from
Recommendation   Benefit
 specific domains, and secure cross-
 region requests.
 (Web Apps)   Always use Key Vault references as app settings .   Secrets are kept separate from your
 app's configuration. App settings are
 encrypted at rest. App Service also
 manages secret rotations.
 (App Service)   Enable Microsoft Defender for Cloud for App
 Service .
 Get real-time protection for resources
 that run in an App Service plan. Guard
 against threats and enhance your overall
 security posture.
 (App Service)   Enable diagnostic logging   and add
 instrumentation to your app. The logs are sent to Azure
 Storage accounts, Azure Event Hubs, and Log Analytics. For
 more information about audit log types, see   Supported log
 types .
 Logging captures access patterns. It
 records relevant events that provide
 valuable insights into how users interact
 with an application or platform. This
 information is crucial for accountability,
 compliance, and security purposes.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Web Apps and
 its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Cost Optimization
 Workload design checklist
 Estimate the initial cost:   As part of your cost modeling exercise, use the   Azure pricing
 calculator   to evaluate the approximate costs associated with various tiers based on the
 number of instances that you plan to run. Each App Service tier provides different
 compute options.
 Continuously monitor the cost model to track expenditures.
 ＂
Evaluate the discounted options:   Higher tiers include dedicated compute instances. You
 can apply a reservation discount if your workload has a predictable and consistent usage
 pattern. Make sure that you analyze usage data to determine the type of reservation that
 suits your workload. For more information, see   Save costs with App Service reserved
 instances .
 ＂
 Understand usage meters:   Azure charges an hourly rate, prorated to the second, based on
 your App Service plan's pricing tier. Charges apply to each scaled-out instance in your
 plan, based on the time that you allocate the VM instance. Pay attention to underused
 compute resources that might increase your costs as a result of overallocation because of
 suboptimal SKU selection, or poorly configured scale-in configuration.
 Extra App Service features, like custom domain registration and custom certificates, might
 add costs. Other resources, such as virtual networks that isolate your solution or key vaults
 that protect workload secrets, can also integrate with your App Service resources and add
 costs. For more information, see   Understand the full billing model for App Service .
 ＂
 Consider the tradeoffs between density and isolation:   You can use App Service plans to
 host multiple applications on the same compute, which saves costs with shared
 environments. For more information, see   Tradeoffs .
 ＂
 Evaluate the effects of your scaling strategy on cost:   You must properly design, test, and
 configure for scaling out and for scaling in when you implement autoscaling. Establish
 precise maximum and minimum limits on autoscaling.
 Proactively initialize the application for reliable scaling. For example, don't wait until the
 CPU reaches 95% usage. Instead, trigger scaling at around 65% to allow sufficient time for
 new instances to be allocated and initialized during the scaling process. However, this
 strategy might result in unused capacity.
 We recommend that you combine and balance mechanisms for scaling up and scaling out.
 For example, an app can scale up for some time and then scale out as necessary. Explore
 high tiers that provide large capacity and efficient resource usage. Based on usage
 patterns, higher Premium tiers are often more cost effective because they're more capable.
 ＂
 Optimize environment costs:   Consider using the basic tier or free tier to run pre-
 production environments. These tiers are low performance and low cost. If you use the
 basic tier or free tier, use governance to enforce the tier, constrain the number of instances
 and CPUs, restrict scaling, and limit log retention.
 ＂
 Implement design patterns:   This strategy reduces the volume of requests that your
 workload generates. Consider using patterns like the   Backends for Frontends pattern   and
 the   Gateway Aggregation pattern   to minimize the number of requests and reduce costs.
 ＂
Recommendation   Benefit
 (App Service)   Choose free tiers or basic tiers   for
 lower environments. We recommend these tiers
 for experimental use. Remove the tiers when
 you no longer need them.
 The free tiers and basic tiers are budget-friendly
 compared to higher tiers. They provide a cost-effective
 solution for nonproduction environments that don't
 need the full features and performance of premium
 plans.
 (App Service) Take advantage of discounts and
 explore preferred pricing for:
 - Lower environments with   dev/test plans   .
 -   Azure reservations   and   Azure savings plans
 for dedicated compute that you provision in the
 Premium v3 tier and App Service Environment.
 Use reserved instances for stable workloads that
 have predictable usage patterns.
 Dev/test plans provide reduced rates for Azure
 services, which make them cost-effective for
 nonproduction environments.
 Use reserved instances to prepay for compute
 resources and get significant discounts.
 (Web Apps)   Monitor costs   that App Service
 resources incur. Run the cost analysis tool in the
 Azure portal.
 You can identify cost spikes, inefficiencies, or
 unexpected expenses early on. This proactive
 Regularly check data-related costs:   Extended data retention periods or expensive storage
 tiers can result in high storage costs. More expenses can accumulate because of
 bandwidth usage and prolonged retention of logging data.
 Consider implementing caching to minimize data transfer costs. Start with local in-memory
 caching, and then explore distributed caching options to reduce the number of requests to
 the back-end database. Consider the bandwidth traffic costs that are associated with
 cross-region communication if your database is located in a different region.
 ＂
 Optimize deployment costs:   Take advantage of deployment slots to optimize costs. The
 slot runs in the same compute environment as the production instance. Use them
 strategically for scenarios like blue-green deployments that switch between slots. This
 approach minimizes downtime and ensures smooth transitions.
 Use deployment slots with caution. You can introduce problems, such as exceptions or
 memory leaks, that might affect the existing instances and new instances. Make sure that
 you thoroughly test changes. For more information about operational guidance, see
 Operational Excellence .
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Create budgets and alerts   to notify
 stakeholders.
 approach helps you to provide budgetary controls to
 prevent overspending.
 (App Service) Scale in when demand decreases.
 To scale in, define scale rules to   reduce the
 number of instances in Azure Monitor .
 Prevent wastage and reduce unnecessary expenses.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Web Apps.
 Operational Excellence
 Workload design checklist
 Manage releases:   Use deployment slots to manage releases effectively. You can deploy
 your application to a slot, perform testing, and validate its functionality. After verification,
 you can seamlessly move the app to production. This process doesn't incur extra costs
 because the slot runs in the same virtual machine (VM) environment as the production
 instance.
 Use the swap with preview (multiple-phase swap) feature. Swap with preview allows you to
 test the app in your staging slots against your production settings and also warm up the
 app. After doing your tests and warming up all the necessary paths, you can then
 complete the swap. Then the app will receive production traffic without restarting.
 ＂
 Run automated tests:   Before you promote a release of your web app, thoroughly test its
 performance, functionality, and integration with other components. Use   Azure Load
 Testing . It integrates with Apache JMeter, a popular tool for performance testing. Explore
 automated tools for other types of testing, such as Phantom for functional testing.
 ＂
 Automate deployments:   Use continuous integration and continuous deployment
 pipelines with Azure DevOps or GitHub Actions to automate deployments and reduce
 manual effort. For more information, see   Continuous deployment to App Service .
 ＂
Recommendation   Benefit
 (Web Apps)   Monitor the health of your
 instances   and activate instance health
 probes.
 Set up a specific path for handling health
 probe requests.
 You can detect problems promptly and take necessary
 actions to maintain availability and performance.
 (Web Apps)   Enable diagnostics logs   for the
 application and the instance.
 Frequent logging can slow down the
 performance of the system, add to storage
 costs, and introduce risk if you have
 unsecure access to logs. Follow these best
 practices:
 - Log the right level of information.
 Diagnostic logs provide valuable insights into your app's
 behavior. Monitor traffic patterns and identify anomalies.
 Deploy immutable units:   Implement the   Deployment Stamps pattern   to compartmentalize
 App Service into an immutable stamp. App Service supports the use of containers, which
 are inherently immutable. Consider   custom containers   for your App Service web app.
 Each stamp represents a self-contained unit that you can quickly scale out or scale in.
 Units that are based on this stamp are temporary and stateless. Stateless design simplifies
 operations and maintenance. This approach is ideal for mission-critical applications. For
 more information, see   Mission-critical baseline with App Service .
 Use an infrastructure as code (IaC) technology, such as Bicep, to stamp out units with
 repeatability and consistency.
 ＂
 Keep production environments safe:   Create separate App Service plans to run production
 and pre-production environments. Don't make changes directly in the production
 environment to help ensure stability and reliability. Separate instances allow flexibility in
 development and testing before you promote changes to production.
 Use low environments to explore new features and configurations in an isolated manner.
 Keep development and test environments ephemeral.
 ＂
 Manage certificates:   For custom domains, you need to manage TLS certificates.
 Have processes in place to procure, renew, and validate certificates. Offload these
 processes to App Service if possible. If you use your own certificate, you must manage its
 renewal. Choose an approach that best aligns with your security requirements.
 ＂
 ﾉ   Expand table
Recommendation   Benefit
 - Set retention policies.
 - Keep an audit trail of authorized access and
 unauthorized attempts.
 - Treat logs as data and apply data-
 protection controls.
 (Web Apps) Take advantage of   App Service-
 managed certificates   to offload certification
 management to Azure.
 App Service automatically handles processes like
 certificate procurement, certificate verification, certificate
 renewal, and importing certificates from Key Vault.
 Alternatively, upload your certificate to Key Vault and
 authorize the App Service resource provider to access it.
 (App Service)   Validate app changes in the
 staging slot   before you swap it with the
 production slot.
 Avoid downtime and errors.
 Keeping the previously deployed production version in a
 slot allows you to revert to the last-known good state if
 you detect a problem after deployment.
 Allows you to ensure that all instances are warmed up
 before being swapped into production to avoid transient
 cold-start related deployment concerns.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for Web Apps.
 Performance Efficiency
 Workload design checklist
 Identify and monitor performance indicators:   Set targets for the key indicators for the
 application, such as the volume of incoming requests, time that the application takes to
 respond to requests, pending requests, and errors in HTTP responses. Consider key
 indicators as part of the performance baseline for the workload.
 ＂
Capture App Service metrics that form the basis of performance indicators. Collect logs to
 gain insights into resource usage and activities. Use application performance monitoring
 tools, such as Application Insights, to collect and analyze performance data from the
 application. For more information, see   App Service monitoring data reference .
 Include code-level instrumentation, transaction tracing, and performance profiling.
 Assess capacity:   Simulate various user scenarios to determine the optimal capacity that
 you need to handle expected traffic. Use Load Testing to understand how your application
 behaves under different levels of load.
 ＂
 Choose the right tier:   Use dedicated compute for production workloads. Premium v3 tiers
 provide larger SKUs with increased memory and CPU capacity, more instances, and more
 features, such as zone redundancy. For more information, see   Premium v3 pricing tier .
 ＂
 Optimize your scaling strategy:   When possible, use   autoscaling   instead of manually
 adjusting the number of instances as application load changes. With autoscaling, App
 Service adjusts server capacity based on predefined rules or triggers. Make sure you do
 adequate performance testing and set the right rules for the right triggers.
 If you prioritize simplicity during the initial setup, use an autoscaling option that requires
 only setting limits, without needing to define rules.
 Have sufficient resources readily available to help ensure optimal performance. Allocate
 resources appropriately to maintain performance targets, such as response time or
 throughput. Consider overallocation of resources when necessary.
 When you define autoscale rules, account for the time that it takes for your application to
 initialize. Consider this overhead when you make all scaling decisions.
 ＂
 Use caching:   Retrieving information from a resource that doesn't change frequently and is
 expensive to access affects performance. Complex queries, including joins and multiple
 lookups, contribute to runtime. Perform caching to minimize the processing time and
 latency. Cache query results to avoid repeated round trips to the database or back end
 and reduce processing time for subsequent requests.
 For more information about using local and distributed cache in the workload, see
 Caching .
 ＂
 Review the performance antipatterns:   To make sure that the web application performs
 and scales in accordance with your business requirements, avoid the   typical antipatterns .
 The following table describes some antipatterns that App Service corrects.
 ＂
 ﾉ   Expand table
Recommendation   Benefit
 (App Service)   Enable the   Always On   setting   when
 applications share a single App Service plan. App Service
 apps automatically unload when idle to save resources. The
 next request triggers a cold start, which can cause request
 time-outs.
 The application is never unloaded with
 Always On enabled.
 (Web Apps)   Consider using HTTP/2   for applications to
 improve protocol efficiency.
 Choose HTTP/2 over HTTP/1.1 because
 HTTP/2 fully multiplexes connections,
 reuses connections to reduce overhead,
 and compresses headers to minimize data
 transfer.
 You might have to make design tradeoffs if you use the approaches in the pillar checklists.
 Here are some examples of advantages and drawbacks.
 Density and isolation
 Higher density:   Colocate multiple apps within the same App Service plan to minimize
 resources. All apps share resources like CPU and memory, which can save money and
 Antipattern   Description
 Busy Front
 End
 Resource-intensive tasks can increase the response times for user requests and
 cause high latency.
 Move processes that consume significant resources to a separate back end. Use a
 message broker to queue resource-intensive tasks that the back end picks up to
 asynchronously process.
 No Caching   Serve requests from an intermediate cache in front of the back-end database to
 reduce latency.
 Noisy
 Neighbor
 Multitenant systems share resources between tenants. The activity of one tenant can
 have a negative effect on another tenant's use of the system. App Service
 Environment provides a fully isolated and dedicated environment to run App Service
 apps.
 Configuration recommendations
 ﾉ   Expand table
 Tradeoffs
reduce operational complexity. This approach also optimizes resource usage. Apps can
 use idle resources from another app if load patterns change over time.
 Also consider the disadvantages, like resource contention. For example, spikes in usage or
 instability of an app can affect the performance of other apps. Incidents in one app can
 also permeate other apps within the shared environment, which can affect security. For
 critical applications that require high availability and performance, isolated environments
 like   App Service Environment v3   provide dedicated resources but at a higher cost.
 Consider using shared environments for noncritical workloads and isolated environments
 for mission-critical applications.
 Higher isolation:   Isolation helps prevent interference. This strategy applies to security,
 performance, and even segregation of development, testing, and production
 environments.
 App Service Environment provides better control over security and data protection
 because each app can have its own security settings. Your environment can contain
 breaches because isolation limits the blast radius. Resource contention is minimized from
 a performance perspective. Isolation allows for independent scaling based on specific
 demand and individual capacity planning.
 As a disadvantage, this approach is more expensive and requires operational rigor.
 Reliable scaling strategy
 A well-defined scaling strategy helps ensure that your application can handle various loads
 without compromising performance. However, there are tradeoffs on cost. Scaling operations
 take time. When new resources are allocated, the application must be properly initialized
 before it can effectively process requests. You can overprovision resources (or prewarm
 instances) to provide a safety net. Without that extra capacity, during the initialization phase,
 there might be a delay in serving requests, which affects user experience. Autoscaling
 operations might trigger early enough to enable proper resource initialization by the time
 customers use the resources.
 As a disadvantage, overprovisioned resources cost more. You're charged per second for every
 instance, including prewarmed instances. Higher tiers include prewarmed instances. Determine
 whether capabilities with more expensive tiers are worth the investment.
 Building redundancy
 Redundancy provides resiliency but also incurs costs. Service-level objectives (SLOs) for your
 workload determine acceptable performance thresholds. It becomes wasteful if redundancy
exceeds SLO requirements. Evaluate whether excess redundancy improves SLOs or adds
 unnecessary complexity.
 Also consider the disadvantages. For example, multiple-region redundancy provides high
 availability but adds complexity and cost because of data synchronization, failover mechanisms,
 and interregional communication. Determine whether zone redundancy can meet your SLOs.
 Azure provides an extensive set of built-in policies related to App Service and its dependencies.
 Some of the preceding recommendations can be audited through Azure Policy. For example,
 you can check whether:
 Proper network controls are in place. For example, you can incorporate network
 segmentation by placing App Service in Azure Virtual Network through virtual network
 injection to have greater control over network configuration. The application doesn't have
 public endpoints and connects to Azure services through private endpoints.
 Identity controls are in place. For example, the application uses managed identities to
 authenticate itself against other resources. App Service built-in authentication (or Easy
 Auth) verifies incoming requests.
 Features such as remote debugging and basic authentication are disabled to reduce the
 attack surface.
 For comprehensive governance, review the   Azure Policy built-in definitions for App Service   and
 other policies that might affect the security of the compute layer.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Foundational architecture that demonstrates the key recommendations:   App Service baseline
 architecture .
 Azure policies
 Azure Advisor recommendations
 Example architecture
 Next steps
Consider the following articles as resources that demonstrate the recommendations
 highlighted in this article.
 Use the following reference architectures as examples of how to apply these
 recommendations to a workload.
 If you haven't deployed a web app, see   Basic web application .
 For a foundational architecture as your starting point for a production-grade
 deployment, see   Baseline highly available zone-redundant web application .
 Use the following product documentation to build your implementation expertise:
 App Service
 App Service plan
Architecture best practices for Azure Blob
 Storage
 Azure Blob Storage is a Microsoft object storage solution for the cloud. Blob Storage is
 optimized to store massive amounts of unstructured data. Unstructured data is data that
 doesn't adhere to a specific data model or definition, such as text or binary data.
 This article assumes that as an architect, you reviewed your   storage options   and chose Blob
 Storage as the storage service on which to run your workloads. The guidance in this article
 provides architectural recommendations that are mapped to the principles of the   Azure Well-
 Architected Framework pillars .
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 The   Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability .
 Reliability
 Workload design checklist
 Use failure mode analysis : Minimize points of failure by considering internal dependencies
 such as the availability of virtual networks, Azure Key Vault, or Azure Content Delivery
 Network or Azure Front Door endpoints. Failures can occur if credentials required by
 workloads to access Blob Storage go missing from Key Vault, or if workloads use an
 endpoint based on a content delivery network that's removed. In these cases, workloads
 might need to use an alternative endpoint to connect. For general information about
 failure mode analysis, see   Recommendations for performing failure mode analysis .
 ＂
 Define reliability and recovery targets : Review the   Azure service-level agreements
 (SLAs)   . Derive the service-level objective (SLO) for the storage account. For example, the
 SLO might be affected by the redundancy configuration that you chose. Consider the
 effect of a regional outage, the potential for data loss, and the time required to restore
 access after an outage. Also consider the availability of any internal dependencies that you
 identified as part of your failure mode analysis.
 ＂
 Configure data redundancy : For maximum durability, choose a configuration that copies
 data across availability zones or global regions. For maximum availability, choose a
 ＂
Recommendation   Benefit
 Configure your account for
 redundancy.
 For maximum availability and durability,
 configure your account by using   zone-
 redundant storage (ZRS)   or   GZRS .
 If using GZRS redundancy, then you
 can achieve the most optimal Recovery
 Point Objective (RPO) by enabling   geo
 priority replication .
 Redundancy protects your data against unexpected failures.
 The ZRS and GZRS configuration options replicate across
 different availability zones and enable applications to continue
 reading data during an outage. For more information, see
 Durability and availability by outage scenario   and   Durability
 and availability parameters .
 Before initiating a failover or failback,
 evaluate the potential for data loss   by
 checking the value of the   last
 synchronization time   property. This
 This property helps you estimate how much data you might
 lose by initiating an account failover.
 All data and metadata written before the last synchronization
 configuration that allows clients to read data from the secondary region during an outage
 of the primary region.
 Design applications :   Design applications   to switch to reading data from the secondary
 region if the primary region becomes unavailable for any reason. This requires read-access
 geo-redundant storage (RA-GRS) or read-access geo-zone-redundant storage (RA-GZRS)
 configurations. Both configurations provide read-only access to your data in the secondary
 region. Designing applications to handle outages reduces downtime for end users.
 ＂
 Explore features to help you meet your recovery targets : Make blobs restorable so that
 they can be recovered if they're corrupted, edited, or deleted by mistake.
 ＂
 Create a recovery plan : Consider data protection features, backup and restore operations,
 or failover procedures. Prepare for potential   data loss and data inconsistencies   and the
 time and cost of failing over . For more information, see   Recommendations for designing a
 disaster recovery strategy .
 ＂
 Monitor potential availability problems : Subscribe to the   Azure Service Health
 dashboard   to monitor potential availability problems. Use storage metrics in Azure
 Monitor and diagnostic logs to investigate alerts.
 ＂
 Periodically analyze your data estate : Use   Azure Storage Discovery and Azure Copilot   to
 analyze redundancy configurations for ways to optimize.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 recommendation applies only to GRS
 and GZRS configurations.
 time is available on the secondary region, but data and
 metadata written after the last synchronization time might be
 lost because it's not written to the secondary region.
 As a part of your backup and recovery
 strategy, enable the   container soft
 delete ,   blob soft delete ,   versioning , and
 point-in-time restore   options.
 The soft delete option enables a storage account to recover
 deleted containers and blobs.
 The versioning option automatically tracks changes made to
 blobs. This option lets you restore a blob to a previous state.
 The point-in-time restore option protects against accidental
 blob deletion or corruption and lets you restore block blob
 data to an earlier state.
 For more information, see   Data protection overview .
 Configure   vaulted backup for Azure
 Blob   as a part of your backup strategy.
 Vaulted backup enables you to protect the block blob data
 from ransomware, other malicious attacks, or source data loss.
 The data is copied and stored in the Backup vault (an offsite
 copy of data) that can be retained for up to 10 years. If any
 data loss happens on the source account, you can trigger a
 restore to an alternate account and get access to your data.
 Learn more   about the supportability for vaulted backup using
 Azure Backup .
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design of your Blob Storage configuration.
 Start your design strategy based on the   design review checklist for Security . Identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Security
 Workload design checklist
 Review the security baseline for Azure Storage : To get started, first   review the security
 baseline for Storage .
 ＂
 Use network controls to restrict ingress and egress traffic : Disable all public traffic to the
 storage account. Use account network controls to grant the minimal level of access
 ＂
Recommendation   Benefit
 Disable anonymous read access to containers and
 blob .
 When anonymous access is allowed for a
 storage account, a user that has the appropriate
 permissions can modify a container's
 anonymous access setting to enable anonymous
 access to the data in that container.
 Apply an Azure Resource Manager   lock on the storage   Locking an account prevents it from being
 required by users and applications. For more information, see   How to approach network
 security for your storage account .
 Reduce the attack surface : Preventing anonymous access, account key access, or access
 over non-secure (HTTP) connections can reduce the attack surface. You can use   Azure
 Storage Discovery with Azure Copilot   to identify these security threats across all of your
 accounts. Require clients to send and receive data by using the latest version of the
 Transport Layer Security (TLS) protocol.
 ＂
 Authorize access without using passwords or keys : Microsoft Entra ID provides superior
 security and ease of use compared to shared keys and shared access signatures. Grant
 security principals only those permissions that are necessary for them to do their tasks.
 ＂
 Protect sensitive information : Protect sensitive information such as account keys and
 shared access signature tokens. While these forms of authorization are generally not
 recommended, you should make sure to rotate, expire, and store them securely.
 ＂
 Enable the secure transfer required option : Enabling this setting for all your storage
 accounts ensures that all requests made against the storage account must take place over
 secure connections. Any requests made over HTTP fail.
 ＂
 Protect critical objects : Apply   immutability policies   to protect critical objects. Policies
 protect blobs that are stored for legal, compliance, or other business purposes from being
 modified or deleted. Configure holds for set time periods or until restrictions are lifted by
 an administrator.
 ＂
 Detect threats : Enable   Microsoft Defender for Storage   to detect threats. Security alerts are
 triggered when anomalies in activity occur. The alerts notify subscription administrators via
 email with details of suspicious activity and recommendations on how to investigate and
 remediate threats.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 account.   deleted and causing data loss.
 Disable traffic to the public endpoints   of your storage
 account. Create   private endpoints   for clients that run
 in Azure. Enable the public endpoint only if clients and
 services external to Azure require direct access to your
 storage account. Enable firewall rules that   limit access
 to specific virtual networks .
 Start with zero access and then incrementally
 authorize the lowest levels of access required for
 clients and services to minimize the risk of
 creating unnecessary openings for attackers.
 Authorize access by using Azure role-based access
 control (RBAC).
 With RBAC, there are no passwords or keys that
 can be compromised. The security principal
 (user, group, managed identity, or service
 principal) is authenticated by Microsoft Entra ID
 to return an OAuth 2.0 token. The token is used
 to authorize a request against the Blob Storage
 service.
 Disallow shared key authorization . This disables not
 only account key access but also service and account
 shared access signature tokens because they're based
 on account keys.
 Only secured requests that are authorized with
 Microsoft Entra ID are permitted.
 We recommend that you don't use an account key. If
 you must use account keys, then   store them in Key
 Vault , and make sure that you regenerate them
 periodically.
 Key Vault lets you retrieve keys at runtime,
 instead of saving them by using your
 application. Key Vault also makes it easy to
 rotate your keys without interruption to your
 applications. Rotating the account keys
 periodically reduces the risk of exposing your
 data to malicious attacks.
 We recommend that you don't use shared access
 signature tokens. Define   SAS expiration policy   and
 actions to control how such out-of-policy tokens are
 handled by logging their use or explicitly blocking
 them.
 If you must create one, then review this list of   shared
 access signature best practices   before you create and
 distribute it.
 Strong governance policy helps prevent overly
 long-lived or misconfigured tokens that could
 lead to security or compliance risks.
 Configure your storage account   so clients can send
 and receive data by using the minimum version of TLS
 1.2.
 TLS 1.2 is more secure and faster than TLS 1.0
 and 1.1, which don't support modern
 cryptographic algorithms and cipher suites.
 Consider using your own encryption key to protect
 the data in your storage account. For more
 information, see   Customer-managed keys for Azure
 Storage encryption .
 Customer-managed keys provide greater
 flexibility and control. For example, you can
 store encryption keys in Key Vault and
 automatically rotate them.
Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget and business requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Blob Storage
 and its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Cost Optimization
 Workload design checklist
 Identify the meters that are used to calculate your bill : Meters are used to track the
 amount of data stored in the account (data capacity) and the number and type of
 operations that are performed to write and read data. There are also meters associated
 with the use of optional features such as blob index tags, blob inventory, change feed
 support, encryption scopes, and SSH File Transfer Protocol (SFTP) support. For more
 information, see   How you're charged for Blob Storage .
 ＂
 Understand the price of each meter : Make sure to use the appropriate pricing page and
 apply the appropriate settings in that page. For more information, see   Finding the unit
 price for each meter . Consider the number of operations associated with each price. For
 example, the price associated with write and read operations applies to 10,000 operations.
 To determine the price of an individual operation, divide the listed price by 10,000.
 ＂
 Estimate the cost of capacity and operations : You can model the costs associated with
 data storage, ingress, and egress by using the   Azure pricing calculator   . Use fields to
 compare the cost associated with various regions, account types, namespace types, and
 redundancy configurations. For certain scenarios, you can use sample calculations and
 worksheets available in Microsoft documentation. For example, you can   estimate the cost
 of archiving data   or   estimate the cost of using the AzCopy command to transfer blobs .
 ＂
 Choose a billing model for capacity : Evaluate whether using a   commitment-based model
 is more cost-efficient than using a consumption-based model. If you're unsure about how
 much capacity you need, you can start with a consumption-based model, monitor the
 capacity metrics, and then evaluate later.
 ＂
 Choose an account type, a redundancy level, and a default access tier : You must select a
 value for each of these settings when you create a storage account. All the values affect
 ＂
transaction charges and capacity charges. All these settings except for the account type
 can be changed after the account is created.
 Choose the most cost-effective default access tier : Unless a tier is specified with each
 blob upload, blobs infer their access tier from the default access tier setting. A change to
 the default access tier setting of a storage account applies to all blobs in the account for
 which an access tier hasn't been explicitly set. This cost could be significant if you've
 collected a large number of blobs. For more information about how a tier change affects
 each existing blob, see   Changing a blob's access tier .
 ＂
 Upload data directly to the most cost-efficient access tier : For example, if the default
 access tier setting of your account is hot, but you're uploading files for archiving purposes,
 specify a cooler tier as the archive or a cold tier as part of your upload operation. After
 uploading blobs, use lifecycle management policies to move blobs to the most cost-
 efficient tiers based on usage metrics such as the last accessed time. Choosing the most
 optimal tier up front can reduce costs. If you change the tier of a block blob that you
 already uploaded, then you pay the cost of writing to the initial tier when you first upload
 the blob, and then pay the cost of writing to the desired tier.
 ＂
 Have a plan for managing the data lifecycle : Optimize transaction and capacity costs by
 taking advantage of access tiers and lifecycle management. Data used less often should be
 placed in cooler access tiers while data that's accessed often should be placed in warmer
 access tiers.
 ＂
 Decide which features you need : Some features such as versioning and blob soft delete
 incur additional transaction and capacity costs as well as other charges. Make sure to
 review the pricing and billing sections in articles that describe those capabilities when you
 choose which capabilities to add to your account.
 For example, if you enable the blob inventory feature, you're billed for the number of
 objects scanned. If you use blob index tags, you're billed for the number of index tags. If
 you enable SFTP support, you're billed an hourly charge, even if there are no SFTP
 transfers. If you decide against using a feature, confirm that the feature is disabled
 because some features are automatically enabled when you create the account.
 ＂
 Create guardrails : Create   budgets   based on subscriptions and resource groups. Use
 governance policies to restrict resource types, configurations, and locations. Additionally,
 use RBAC to block actions that can lead to overspending.
 ＂
 Monitor costs : Ensure costs stay within budgets, compare costs against forecasts, and see
 where overspending occurs. You can use the   cost analysis   pane in the Azure portal to
 monitor costs. You also can export cost data to a storage account and analyze that data by
 using Excel or Power BI.
 ＂
Recommendation   Benefit
 Pack small files into larger files   before moving them to
 cooler tiers. You can use file formats such as TAR or ZIP.
 Cooler tiers have higher data transfer costs.
 By having fewer large files, you can reduce
 the number of operations required to
 transfer data.
 Use standard-priority rehydration when rehydrating blobs
 from archive storage. Use high-priority rehydration only for
 emergency data restoration situations. For more
 information, see   Rehydrate an archived blob to an online
 tier
 High-priority rehydration from the archive
 tier can lead to higher-than-normal bills.
 Reduce the cost of using resource logs by choosing the
 appropriate log storage location and by managing log-
 retention periods. If you only plan to query logs
 occasionally (for example, querying logs for compliance
 auditing), consider sending resource logs to a storage
 account instead of sending them to an Azure Monitor Logs
 workspace. You can use a serverless query solution such as
 Azure Synapse Analytics to analyze logs. For more
 information, see   Optimize cost for infrequent queries . Use
 lifecycle management policies to delete or archive logs.
 Storing resource logs in a storage account
 for later analysis can be a cheaper option.
 Using lifecycle management policies to
 manage log retention in a storage account
 prevents large numbers of logs files
 building up over time, which can lead to
 unnecessary capacity charges.
 If you enable versioning, use a lifecycle management policy
 to automatically delete old blob versions.
 Every write operation to a blob creates a
 new version. This increases capacity costs.
 Monitor usage : Continuously monitor usage patterns and detect unused or underutilized
 accounts and containers. Use   Storage insights   to identity accounts with no or low use. Use
 Azure Storage Discovery and Azure Copilot   to find cost inefficiencies such as underutilized
 storage that is placed in expensive access tiers. You can also enable blob inventory reports,
 and use tools such as   Azure Databricks   or   Azure Synapse Analytics   and Power BI to analyze
 cost data. Watch out for unexpected increases in capacity, which might indicate that you're
 collecting numerous log files, blob versions, or soft-deleted blobs. Develop a strategy for
 expiring or transitioning objects to more cost-effective access tiers.Have a plan for
 expiring objects or moving objects to more affordable access tiers.
 ＂
 Consider Azure Storage Actions for automated data lifecycle management :   Azure
 Storage Actions   enables automated data lifecycle management across your storage
 accounts with improved regional availability. This allows for consistent automated data
 archiving, deletion, and tier transition policies across regions while maintaining data
 residency compliance.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 You can keep costs in check by removing
 versions that you no longer need.
 If you enable versioning, then place blobs that are
 frequently overwritten into an account that doesn't have
 versioning enabled.
 Every time a blob is overwritten, a new
 version is added which leads to increased
 storage capacity charges. To reduce
 capacity charges, store frequently
 overwritten data in a separate storage
 account with versioning disabled.
 If you enable soft delete, then place blobs that are
 frequently overwritten into an account that doesn't have
 soft delete enabled. Set retention periods. Consider starting
 with a short retention period to better understand how the
 feature affects your bill. The minimum recommended
 retention period is seven days.
 Every time a blob is overwritten, a new
 snapshot is created. The cause of increased
 capacity charges might be difficult to
 access because the creation of these
 snapshots doesn't appear in logs. To
 reduce capacity charges, store frequently
 overwritten data in a separate storage
 account with soft delete disabled. A
 retention period keeps soft-deleted blobs
 from piling up and adding to the cost of
 capacity.
 Enable SFTP support only when it's used to transfer data.   Enabling the SFTP endpoint incurs an
 hourly cost. By thoughtfully disabling SFTP
 support, and then enabling it as needed,
 you can avoid passive charges from
 accruing in your account.
 Disable any encryption scopes that aren't needed to avoid
 unnecessary charges.
 Encryptions scopes incur a per month
 charge.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to your Blob Storage
 configuration.
 Operational Excellence
 Workload design checklist
Recommendation   Benefit
 Use infrastructure as code (IaC) to define the details of your
 storage accounts in   Azure Resource Manager templates (ARM
 templates) ,   Bicep , or   Terraform   .
 You can use your existing DevOps
 processes to deploy new storage
 accounts, and use   Azure Policy   to
 enforce their configuration.
 Use Storage insights to track the health and performance of
 your storage accounts. Storage insights provides a unified
 view of the failures, performance, availability, and capacity for
 all your storage accounts.
 You can track the health and operation
 of each of your accounts. Easily create
 dashboards and reports that
 stakeholders can use to track the health
 of your storage accounts.
 Take advantage of regional automation capabilities with   Azure
 Storage Actions   for unified data lifecycle management that
 Enables automated storage
 management and lifecycle policies
 Create maintenance and emergency recovery plans : Consider data protection features,
 backup and restore operations, and failover procedures. Prepare for potential   data loss
 and data inconsistencies   and the   time and cost of failing over .
 ＂
 Monitor the health of your storage account : Create   Storage insights   dashboards to
 monitor availability, performance, and resilience metrics. Set up alerts to identify and
 address problems in your system before your customers notice them. Use diagnostic
 settings to route resource logs to an Azure Monitor Logs workspace. Then you can query
 logs to investigate alerts more deeply.
 ＂
 Enable blob inventory reports : Enable blob inventory reports to review the retention, legal
 hold, or encryption status of your storage account contents. You can also use blob
 inventory reports to understand the total data size, age, tier distribution, or other
 attributes of your data. Use tools such as   Azure Databricks   or   Azure Synapse Analytics   and
 Power BI to better visualize inventory data and to create reports for stakeholders.
 ＂
 Set up policies that delete blobs or move them to cost-efficient access tiers : Create a
 lifecycle management policy with an initial set of conditions. Policy runs automatically
 delete or set the access tier of blobs based on the conditions you define. Periodically
 analyze container use by using Monitor metrics and blob inventory reports so that you can
 refine conditions to optimize cost efficiency.
 ＂
 Ensure policy consistency across regions . When data is stored globally, have data lifecycle
 management strategies that meet data residency requirements. Take advantage of the
 native automation capabilities that enable consistent storage policies across regions.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 automatically segments data based on access patterns and
 delete expired content according to retention policies while
 meeting data residency requirements.
 across more geographic regions,
 reducing manual operational overhead
 for global organizations.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for your Blob Storage
 configuration.
 Performance Efficiency
 Workload design checklist
 Plan for scale : Understand the scale targets for storage accounts. ＂
 Choose the optimal storage account type : If your workload requires high transaction
 rates, smaller objects, and a consistently low transaction latency, then consider using
 premium block blob storage accounts. A standard general-purpose v2 account is most
 appropriate in most cases.
 ＂
 Reduce travel distance between the client and server : Place data in regions nearest to
 connecting clients (ideally in the same region). Optimize for clients in regions far away by
 using object replication or a content delivery network. Default network configurations
 provide the best performance. Modify network settings only to improve security. In
 general, network settings don't decrease travel distance and don't improve performance.
 ＂
 Choose an efficient naming scheme : Decrease the latency of listing, list, query, and read
 operations by using hash tag prefixes nearest the beginning of the blob partition key
 (account, container, virtual directory, or blob name). This scheme benefits mostly accounts
 that have a flat namespace.
 ＂
 Optimize the performance of data clients :   Choose a data transfer tool   that's most
 appropriate for the data size, transfer frequency, and bandwidth of your workloads. Some
 tools such as   AzCopy   are optimized for performance and require little intervention.
 ＂
Recommendation   Benefit
 Provision storage accounts in the same region where
 dependent resources are placed. For applications that
 aren't hosted on Azure, such as mobile device apps or
 on-premises enterprise services, locate the storage
 account in a region nearer to those clients. For more
 information, see   Azure geographies   .
 If clients from a different region don't require the same
 data, then create a separate account in each region.
 If clients from a different region require only some data,
 consider using an object-replication policy to
 asynchronously copy relevant objects to a storage
 account in the other region.
 Reducing the physical distance between the
 storage account and VMs, services, and on-
 premises clients can improve performance and
 reduce network latency. Reducing the physical
 distance also reduces cost for applications
 hosted in Azure because bandwidth usage
 within a single region is free.
 For broad consumption by web clients (streaming video,
 audio, or static website content), consider using a
 content delivery network through Azure Front Door.
 Content is delivered to clients faster because it
 uses the Microsoft global edge network with
 hundreds of global and local points of
 presence around the world.
 Add a hash character sequence (such as three digits) as
 early as possible in the partition key of a blob. The
 partition key is the account name, container name,
 Using a hash code or seconds value nearest
 the beginning of a partition key reduces the
 time required to list query and read blobs.
 Consider the   factors that influence latency , and fine-tune performance by reviewing the
 performance optimization guidance that's published with each tool.
 Optimize the performance of custom code : Consider using Storage SDKs instead of
 creating your own wrappers for blob REST operations. Azure SDKs are optimized for
 performance and provide mechanisms to fine-tune performance. Before creating an
 application, review the   performance and scalability checklist for Blob Storage . Consider
 using   query acceleration   to filter out unwanted data during the storage request and keep
 clients from needlessly transferring data across the network.
 ＂
 Collect performance data : Monitor your storage account to identify performance
 bottlenecks that occur from throttling. For more information, see   Monitoring your storage
 service with Monitor Storage insights . Use both metrics and logs. Metrics provide numbers
 such as throttling errors. Logs describe activity. If you see throttling metrics, you can use
 logs to identity which clients are receiving throttling errors. For more information, see
 Auditing data plane operations .
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 virtual directory name, and blob name. If you plan to
 use timestamps in names, then consider adding a
 seconds value to the beginning of that stamp. For more
 information, see   Partitioning .
 When uploading blobs or blocks, use a blob or block
 size that's greater than 256 KiB.
 Blob or block sizes above 256 KiB takes
 advantage of performance enhancements in
 the platform made specifically for larger blobs
 and block sizes.
 You might have to make design tradeoffs if you use the approaches in the pillar checklists.
 Here are some examples of advantages and drawbacks.
 Access tiers and cost optimization
 Cooler access tiers:   Moving data to cooler access tiers (cool, cold, or archive) can reduce
 storage costs, especially for infrequently accessed data. Archive tier offers the low storage
 cost but requires rehydration to access data, which takes time and incurs additional costs.
 Consider the disadvantages of cooler tiers, including higher access costs and retrieval
 times. Archive tier can take significant time for standard-priority rehydration. The cost of
 frequent tier changes can exceed storage savings if access patterns are unpredictable. For
 critical data that needs immediate access, hot tier provides fastest access but at higher
 storage costs. Evaluate your access patterns carefully to avoid unnecessary costs from
 frequent tier transitions and early delete penalties.
 Lifecycle management policies:   Automated lifecycle policies can optimize costs by
 moving data to appropriate tiers based on age or access patterns. These policies reduce
 manual operational overhead and ensure consistent cost optimization across your
 storage accounts.
 As a disadvantage, overly aggressive lifecycle policies might move frequently accessed
 data to cooler tiers, resulting in higher access costs and slower performance. Policies that
 are too conservative might keep data in expensive tiers longer than necessary. Monitor
 your access patterns and adjust policies based on actual usage data rather than
 assumptions.
 Data redundancy and regional distribution
 Tradeoffs
A robust redundancy strategy ensures data durability and availability but involves cost and
 complexity tradeoffs. Geo-redundant storage (GRS) and geo-zone-redundant storage (GZRS)
 provide protection against regional outages but cost significantly more than locally redundant
 storage (LRS). Zone-redundant storage (ZRS) offers a middle ground with protection against
 availability zone failures within a region.
 Consider the disadvantages of higher redundancy levels. GRS and GZRS require data
 synchronization across regions, which can introduce slight delays in data consistency. The cost
 can be higher than LRS. For applications that can tolerate some data loss or have alternative
 backup strategies, LRS might provide sufficient protection at lower cost. Evaluate your recovery
 time objectives (RTO) and recovery point objectives (RPO) to determine the appropriate
 redundancy level.
 Azure provides an extensive set of built-in policies related to Blob Storage and its
 dependencies. Some of the preceding recommendations can be audited through Azure
 policies. For example, you can check if:
 Anonymous public read access to containers and blobs isn't enabled.
 Diagnostic settings for Blob Storage are set to stream resource logs to an Azure Monitor
 Logs workspace.
 Only requests from secure connections (HTTPS) are accepted.
 A shared access signature expiration policy is enabled.
 Cross-tenant object replication is disabled.
 Shared key authorization is disabled.
 Network firewall rules are applied to the account.
 For comprehensive governance, review the   Azure Policy built-in definitions for Storage   and
 other policies that might affect the security of the compute layer.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 For more information about Blob Storage, see   Blob Storage documentation .
 Azure policies
 Azure Advisor recommendations
 Next step
Last updated on   11/26/2025

---
## 🔗 Related Context Links

* **Pillars**: [Reliability](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/reliability.md) | [Security](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/security.md) | [Performance Efficiency](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/performance_efficiency.md)
* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
