---
title: "Health modeling for workloads"
date: "03/31/2026"
source_range: "L45667-L46507"
---

# Health modeling for workloads

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L45667-L46507)

Health modeling for workloads
 Article   •   10/23/2024
 Cloud applications generate high volumes of operational data, which makes it
 challenging to pinpoint and resolve problems quickly. A common reason for this
 challenge is the absence of a health baseline that's customized to the workload's
 functionality and the inability to detect drift from that baseline.
 Health modeling is an observability exercise that combines business context with raw
 monitoring data to quantify the overall health of a workload. It helps set a baseline that
 you can monitor the workload against. You should consider data like telemetry from
 infrastructure and application components. Health modeling might also incorporate
 other information that's necessary to achieve the workload's quality targets.
 Performance problems or operational degradation can cause drift from the expected
 operational state. By modeling the health of a workload, you can identify drift and make
 informed operational decisions that consider business impact.
 Health modeling bridges the gap between tribal operational knowledge and actionable
 insights. It helps you manage critical issues effectively. The concept is essential to
 maximize reliability and operational effectiveness.
 This guide offers practical guidance about health modeling, including how to build a
 model that assesses the runtime health of a workload and all of its subsystems.
 Terminology   Definition
 Health
 modeling
 An observability exercise that uses business context to interpret monitoring data
 as health states.
 Health model   A graphical representation of logical entities and their relationships for a given
 scope. Each node has a health state definition to rationalize monitoring data
 across the model.
 Health entity   A logical component that represents an individual unit of a system, a logical
 combination of multiple related entities, or the overall system.
 Health state   A defined and measurable status that provides meaningful operational insights
 about the health of an entity.
 Health signal   Individual data streams that provide insights into the operational behavior of an
 entity.
 ﾉ   Expand table
Terminology   Definition
 Model of
 models
 An aggregated modeling scope in which entities represent distinct health
 models for component systems.
 We recommend that you watch this video to get a high-level understanding of health
 modeling.
 The term   health   refers to the operational status of an entity and its dependencies. That
 entity can be an individual unit of a system, a logical combination of multiple related
 entities, or the overall system.
 We recommend that you represent health in one of three states:
 Healthy : Operates optimally and meets quality expectations
 Degraded : Exhibits less than healthy behavior, which indicates potential problems
 Unhealthy : In a critical state and requires immediate attention
 Health states are derived by combining monitoring data with domain information. Each
 state must be defined and must be measurable. Health states are calculated by using
 health signals , which are individual data streams that provide insights into an entity's
 operational behavior. Signals can include metrics, logs, traces, or other quality
 characteristics. For example, a health signal for a virtual machine (VM) entity might track
 the CPU utilization metric. Other signals for this entity can include memory usage,
 network latency, or error rates.
 As you define health signals, factor in the nonfunctional requirements for the workload.
 In the example of CPU utilization, include the expected thresholds for each health state.
 If utilization exceeds the tolerated threshold in accordance with the workload
 https://learn-video.azurefd.net/vod/player?id=fd8c4e50-9d7f-4df0-97cb-
 d0474b581398&embedUrl=%2Fazure%2Fwell-architected%2Fdesign-guides%2Fhealth-
 modeling&locale=en-us
 What is health, health modeling, and a health
 model?
 > [!NOTE]
 You can represent health with a score instead of states to provide more data
 granularity.
requirements, the system transitions from   Healthy   to   Degraded   or   Unhealthy . These
 state changes trigger the appropriate alerts or actions.
 Health modeling requires entities to have well-defined states that are derived from
 multiple health signals and are contextualized for the workload. For example, the health
 definition for a VM might be:
 Healthy : Key nonfunctional requirements and targets, such as response time,
 resource utilization, and overall system performance, are fully satisfied. For
 example, 95% of requests are processed within 500 milliseconds. The workload
 uses VM resources like CPU, memory, and storage optimally and maintains a
 balance between workload demands and available capacity. User experience is at
 expected levels.
 Degraded : Resources aren't performing optimally but are still operational. For
 example, the storage disk is experiencing throttling problems. Users might
 experience slow responses.
 Unhealthy : Degradation is beyond the tolerated limits. Resources are no longer
 responsive or available, and the system is no longer meeting acceptable
 performance levels. User experience is severely affected.
 The outcome of health modeling is a   model   or a graphical representation of logical
 entities and their relationships for a workload architecture. Each node has a health state
 definition.
 ）   Important
 Health modeling   is an abstract concept that you can implement and apply at
 different scopes if you have a good understanding of the business scenarios.
In the image:
 Entities   are logical components of the workload that represent aspects of the
 system. They can be infrastructure components, like servers, databases, and
 networks. They can also be specific application modules, pods, services, or
 microservices. Or, entities can capture user interactions and system flows within
 the workload.
 Relationships   between entities mirror the dependency chains within the system. For
 example, an application module might call specific infrastructure components that
 form a   relationship .
 Consider a scenario in which an e-commerce workload experiences a spike in failed
 messages on an Azure Service Bus queue, which is causing payments to fail. This
 problem is critical for the organization due to the implied revenue loss. Although an
 application developer might understand the effect of this metric spike on payments, this
 tribal knowledge isn't often shared across the operations team.
 A health model can give operators immediate visibility into the problem and its effects.
 The payment flow depends on Service Bus, which is one of the workload components.
 The visual representation reveals the degraded state of the Service Bus instance and its
 
 > [!NOTE]
 User and system flows summarize nonfunctional requirements across business
 scenarios that involve application and infrastructure components. This
 summary reflects business value for the application.
effect on the payment flow. Operators can understand the importance of the issue and
 focus their remediation efforts on that specific component.
 Health modeling was important in the preceding scenario in the following ways:
 It improved the time to detect (TTD) and time to mitigate (TTM) by enabling faster
 problem isolation, which led to quicker detection of problems and potential fixes.
 Operators received alerts based on health states, which reduced unnecessary
 noise. Operators received notifications that provided specific context about the
 business impact on payments.
 Dependency chains helped operators fully understand the extent of operational
 issues. This knowledge accelerated impact assessments and led to prioritized
 responses. Operators also easily identified cascading or correlated issues.
 Operators conducted post-incident activities with accuracy because the health
 model provided insights into the root causes of anomalies and the specific health
 signals that were involved.
 It made the monitoring data meaningful for all team members. It bridged the gap
 between tribal knowledge and shared insights.
 The organization used the health model as a baseline for future investments in AI-
 driven operations to derive intelligent insights.
 Health models provide a distinct data schema optimized for observability use cases. This
 schema takes health modeling from an abstract concept to a measurable solution. By
 modeling your specific requirements, objectives, and architectural context, you can tailor
 health data to your unique scenario.
 Health is a relative data concept. Each model represents health data that's unique and
 prioritized for its contextual scope, even if it uses the same set of entities. What
 constitutes   healthy   in a specific scenario might differ significantly in other contexts.
 Health model schema
 
For example, consider Azure resources of the same type within your workload.
 VM A runs a CPU-sensitive application.
 VM B handles a memory-intensive service.
 The health definitions for these machines are different. CPU utilization metrics likely
 influence VM A's health status, and VM B might prioritize memory-related metrics.
 The first step to build a health model is a logical design exercise, which typically involves
 the activities that are described in the following sections.
 Begin this logical design exercise by evaluating the following components of your
 workload design.
 Infrastructure components like compute clusters and databases
 Application components that run on compute and their relevant components
 Logical or physical dependencies between components
 User and system flows
 For example, the health model for an e-commerce application should represent the
 current state of critical processes like user sign-in, checkout, and payments.
 ）   Important
 A health model shouldn't treat all failures the same. It should clearly distinguish
 between expected or transient but recoverable failures and a true disaster state.
 Build a health model
 
 Evaluate your workload design
Evaluate the   relative importance and overall impact   of each flow on your organization.
 Consider factors like user experience, security, and operational efficiency. For example,
 in most scenarios, the failure of a payment process is likely more significant than the
 failure of a reporting process.
 Identify escalation paths for handling problems related to each flow. For more
 information, see   Optimize workload design using flows .
 Look for relevant   reliability metrics   across the application design.
 Consider defining service-level indicators (SLIs) and service-level objectives (SLOs) for
 the entire application and its individual business processes. These SLIs and SLOs should
 align with the specific health signals considered for your health model. By doing so, you
 create a comprehensive definition of health that accurately reflects the achievement of
 an acceptable service level for the application.
 To build a comprehensive health model, correlate various types of monitoring data,
 including metrics, logs, and traces. By doing so, you ensure that the concept of health
 accurately reflects the runtime state of a specific entity or the entire workload.
 Contextualize using business requirements
 > [!NOTE]
 You realize the value of health modeling only when you incorporate your business
 scenarios and context. Then you can rationalize the business impact from
 operational issues.
 Map to reliability metrics
 ）   Important
 SLIs and SLOs are critical health signals. They create a meaningful definition of
 health that reflects the level of service that you want along with other quality
 attributes. You can also define service health objectives (SHOs) to capture the
 health that you want to attain over an aggregated time range.
 Identify health signals
 Use platform metrics and logs
In the context of health modeling, it's essential to gather platform-level metrics and logs
 from underlying Azure resources. These metrics include CPU percentage, network in and
 network out, and disk operations per second. You can use this data in your health model
 to detect and predict potential problems while maintaining a reliable environment.
 Furthermore, this approach helps you differentiate between transient faults, or
 temporary disruptions, and nontransient faults, or persistent problems.
 Application logs are an important source of diagnostics data for your health model.
 Here are some best practices for application logging:
 Use semantic or structured logging . Structured logs facilitate automated
 consumption and analysis of log data at scale.
 Consider storing Azure resource metrics and diagnostics data in an Azure Monitor
 Logs workspace instead of a storage account. By using this method, you can create
 health signals by using   Kusto queries   for efficient evaluation.
 Log data in the production environment . Capture comprehensive data while the
 application operates in the production environment. Sufficient information is
 essential for health assessment and to diagnose any detected production
 problems.
 Log events at service boundaries . Include a correlation ID that traverses service
 boundaries. If a transaction involves multiple services and one of them fails, the
 correlation ID helps you track requests throughout your application and pinpoint
 the cause of failure.
 Use asynchronous logging . Avoid synchronous logging operations that might
 block application code. Asynchronous logging ensures availability by preventing
 request backlogs during log writes.
 Separate application logging from auditing . Maintain audit logs separately from
 diagnostic logs. Although audit records serve compliance or regulatory
 > [!NOTE]
 As a best practice, you should configure all application resources to direct
 diagnostic logs and metrics to the chosen log aggregation technology. Build
 guardrails by using   Azure Policy   to ensure consistent diagnostic settings across the
 application and enforce the chosen configuration for each Azure service.
 Add application logs
requirements, keeping them distinct prevents dropped transactions.
 Implement distributed tracing by   correlating telemetry   across critical system flows.
 Correlated telemetry provides insights into end-to-end transactions and is essential for
 effective root cause analysis (RCA) when failures occur.
 Implement and run health probes outside of the application to explicitly check the
 health and responsiveness of your application. Use probe responses as signals within
 your health model.
 You can implement health probes by measuring the response time from the application
 as a whole or from its individual components. Probes can run processes to measure
 latency and check availability or to extract information from the application. For more
 information, see   Health Endpoint Monitoring pattern .
 Most load balancers support running health probes that ping application endpoints at
 configured intervals. Alternatively, you can use an external watchdog service. A
 watchdog service aggregates health checks from across multiple components in the
 workload. Watchdogs can also host code that does immediate remediation for known
 health conditions.
 Structural monitoring involves equipping the application with semantic logs and metrics.
 The application directly collects these metrics, which include current memory
 consumption, request latency, and other relevant application-level data.
 Strengthen your monitoring processes by using functional monitoring. This approach
 focuses on measuring platform services and their effect on the overall user experience.
 Unlike structural monitoring, functional monitoring doesn't require detailed knowledge
 of the system. It tests the externally visible behavior of the application. This approach is
 useful for assessing SLOs and SLIs.
 Represent the identified application design as entities and relationships. Map health
 signals to specific components to quantify health states at an entity level. Consider the
 Implement distributed tracing
 Use health probes
 Adopt structural and functional monitoring techniques
 Model the design
criticality of components to determine how health states should propagate through the
 model. For example, reporting components might not be as critical as other
 components, which results in different effects on overall workload health.
 Use the evaluated health states to trigger alerts and automated action. Health should be
 integrated within existing operational runbooks as a core observability data tenet.
 Typically, there's a one-to-one mapping between monitoring data and alert rules, which
 can lead to undesirable outcomes, like alert storms and ambient alert noise. For
 example, in a compute cluster, high volumes of VM-level alerts based on CPU utilization
 and error count can overwhelm operators during failures and cause delays in resolution.
 Similarly, when there's a high number of configured alerts, ambient alert noise often
 results in alerts that are overlooked or ignored.
 A health model introduces separation between monitoring data and alert rules. A health
 definition aggregates many signals into a single health state, which decreases the
 number of alerts so that operators can focus solely on high-value alerts that are critical
 for the organization. Consider the e-commerce scenario. You can set up an alert to send
 notifications about changes in the process payments flow health instead of changes in
 underlying resources like the Service Bus queue.
 Create visual representations, such as tables or graphs, to effectively convey the current
 state and history of the health model. Ensure that the visualization aligns with the
 business context and provides actionable insights.
 When you visualize your health model, consider adopting a   traffic light   approach to
 make health states immediately insightful across dependency chains.
 Set actionable alerts
 > [!NOTE]
 The ability to alert across all layers of the health model provides flexibility for the
 different workload personas. Application owners and product managers can be
 alerted to health state changes in key business scenarios or in the entire workload.
 Operators can be alerted based on the health of infrastructure or application
 components.
 Visualize the model
Assign green for healthy, amber for degraded, and red for unhealthy. By quickly
 identifying the color-coded states, you can efficiently locate the root cause of any
 application degradation.
 After you build a health model, consider the following use cases to drive detection and
 interpretation of failures or operational problems.
 Health modeling can provide information that's specific to job functions or to roles
 within the same context of the workload. For example, a DevOps role might need
 operational health information. A security officer might be more concerned about
 intrusion signals and security exposure. A database administrator is likely only interested
 in a subset of the application model through the database resources.
 Tailor health insights for different stakeholders. Consider creating separate models from
 overlapping data sets.
 > [!NOTE]
 We recommend that you consider accessibility requirements for people who have a
 vision disability when you create a dashboard for your health model. For
 diagramming best practices, see   Architecture design diagrams .
 Adopt your health model
 Applicability to various roles
 Continuous validation
Use your health model to optimize testing and validation processes, such as load testing
 and chaos testing. You can validate the runtime operational state during testing and
 assess your model's effectiveness in scale and failure scenarios by incorporating health
 models into your engineering lifecycle.
 Although health modeling is commonly associated with quantifying health states for
 individual applications, its applicability extends beyond that scope.
 At an individual workload level, health models provide a foundation for application
 observability and operational insights. Each application can have its own health model
 that captures what each health state means within its context.
 You can combine multiple health models into a high-level construct by building a   model
 of models . For example, you can build the observability footprint of a business unit or an
 entire cloud estate by using health models as components within a larger model. Health
 models represent workloads within the estate as nodes within the top-level graph. Use
 the relationships in this model to capture inter-application dependencies, including data
 flows, service interactions, and shared infrastructure.
 Consider a retail company that has various applications for e-commerce, payments, and
 order processing. You can define each of these applications as an independent health
 model to quantify what health means for that workload. You can then use a parent
 model to map all of these component health models as entities and capture inter-
 application operational impact through dependency chains. For example, if the e-
 commerce application becomes unhealthy, it has a cascading effect on the payment
 application.
 Health modeling provides a quantified operational baseline that's tuned to a specific
 business context. AI for IT operations (AIOps) is a popular way to enhance operational
 efficiency. Health data is a foundational input for machine learning models to analyze
 health trends. For example, machine learning models can:
 Extract more insights from state changes and recommend actions.
 Analyze health trends over time to drive issue prediction and model refinement.
 Organizational health
 Health trends and AI for IT operations
 Maintain your health model
Feedback
 Was this page helpful?
 Maintaining a heath model is a continuous engineering activity that aligns with your
 application's development and operations. As your application evolves, make sure that
 your health model evolves in parallel.
 Also, treat health models like workload artifacts that should be integrated into your
 development lifecycle. Adopt infrastructure as code (IaC) for consistent, version-
 controlled management of your health model. Use automation so that the model stays
 up to date as you add or remove infrastructure and application components from the
 workload.
 Health data gradually diminishes in value over time. To optimize operational efficiency
 and minimize costs, avoid retaining health data beyond 30 days. If necessary, you can
 archive data to satisfy audit requirements or in scenarios that involve long-term pattern
 analysis in AI for IT operations.
 For implementing health probes in ASP.NET, see   Health checks in ASP.NET Core .
 For information on monitoring metrics, see   Azure Monitor Metrics overview .
 For information on using Application Insights, see   Application Insights .
 For design considerations and recommendations that pertain to mission-critical
 workloads, see   Health modeling and observability for mission-critical workloads on
 Azure .
 For a hands-on experience, see   Design a health model for your mission critical
 workload .
 > [!NOTE]
 When you archive health data, make sure you couple it with the configuration state
 of the model. Interpreting state changes can be challenging without this context.
 Related links
 Next step
 Recommendations for designing a reliable monitoring and alerting strategy
   Yes      No
How to build a monitoring system for
 Azure workloads
 Monitoring is the mindful practice of collecting and analyzing telemetry to understand system
 health and behavior. Its purpose is to make the state of a system observable through
 measurement, connecting technical signals to operational outcomes. Proper monitoring allows
 teams to detect anomalies, investigate failures, and make informed decisions.
 As a cloud solution architect, treat monitoring as a core architectural capability, and design it
 alongside the functional stack rather than later. Think of it as its own system, with a dedicated
 stack and data flows, that observes functional stack: infrastructure, application health, and build
 and release processes. As the workload grows, also evolve monitoring practices from simple
 metrics to cross-service correlation and structured analysis.
 Typically, a monitoring flow follows a linear progression and can be divided into four logical
 phases, each building on the insights of the previous one.
 This guide explores the process of building those phases and provides best practices. It doesn't
 cover specialized monitoring use cases like security. The guidance builds on the key strategies
 outlined in   OE:07 Architecture strategies for designing a monitoring system , which you should
 review first.
 Term   Definition
 Activity ID   A unique identifier assigned to each request and propagated across services,
 threads, queues, and dependencies to enable correlation of related telemetry
 
 Terminology
 ﾉ   Expand table
Term   Definition
 data.
 Activity logs   Platform logs that track subscription-level operations such as resource
 creation, updates, and deletions.
 Aggregation   The process of combining and consolidating telemetry data from multiple
 sources to create meaningful insights and reduce storage footprint.
 APM (Application
 Performance
 Management)
 Tools that automatically capture telemetry from applications, including
 request rates, failure rates, dependency duration, and distributed traces.
 Cold analysis   Analysis that works with large volumes of historical telemetry data and
 usually runs on a scheduled or ad-hoc basis. This is useful for identifying
 trends over a long period.
 Distributed tracing   A technique for tracking requests across multiple services or machines in
 distributed systems, using unique activity IDs propagated across
 components.
 Hot analysis   Analysis that processes telemetry immediately after it is generated. This path
 is used when rapid detection and response are critical.
 Instrumentation   The process of embedding code or tools in your source to generate
 operational signals called telemetry.
 Logs   Timestamped records of discrete events that capture what happened in a
 system at specific points in time.
 Metrics   Numerical measurements of a system or resource at a specific point in time,
 often accompanied by one or more tags or dimensions. When captured
 continuously over time, they reveal trends, patterns, and anomalies.
 Monitoring   The mindful practice of collecting and analyzing telemetry to understand
 system health and behavior. Makes the state of a system observable through
 measurement, connecting technical signals to operational outcomes.
 Resource logs   Platform logs that capture resource-specific events, such as storage access
 logs or firewall events.
 Sampling   A technique to reduce telemetry volume and costs by collecting only a
 representative subset of data while maintaining sufficient insight for analysis.
 Telemetry   Operational signals generated from systems, referring to logs, traces, and
 metrics that provide insight into system behavior and performance.
 Traces   Records that track request paths across components, showing how a request
 flows through distributed systems.
 Warm analysis   Analysis that occurs after telemetry is collected and lightly aggregated. It
 usually involves correlating multiple telemetry sources to understand why
Term   Definition
 something happened.
 Instrumentation   is the process of embedding code or tools in your source to generate
 operational signals called   telemetry . This refers to logs, traces, and metrics.   Logs   are
 timestamped records of discrete events, while   traces   record request paths across components.
 Metrics   are numerical measurements of a system or resource at a specific point in time, often
 accompanied by one or more tags or dimensions. Unlike logs or traces, a single metric on its
 own provides limited insight; metrics help you monitor health and when captured continuously
 over time to reveal trends, patterns, and anomalies.
 Start by deciding   what to track from the system . Think about the layers of the system and what
 information can help decision making during analysis:
 Application logic . Capture the flow of incoming requests like, their start times, durations,
 and status codes. Pay attention to the information emitted in exceptions and failures.
 These are often useful in uncovering patterns and root causes. Also, track meaningful
 business events. For example, in an eCommerce workload, orders placed, payments
 processed, or messages handled.
 External dependencies . Track communication with external dependencies like calls to
 databases, web services, and infrastructure components. Include their duration, status,
 retries, and errors.
 There are also platform and runtime components that generate telemetry. Because you aren't
 accountable for their source, you can only enable collection of that data. This includes
 components like frameworks, operating system, Azure resources.
 When adding instrumentation, follow these simple principles: Maintain consistency, provide
 sufficient context, and structure information for ease of analysis in later phases.
 Choose technology that's language-agnostic and can integrate with multiple
 monitoring platforms . OpenTelemetry is a vendor-neutral option that's adopted by a lot
 of applications.
 Record all relevant context consistently . Include information about source component,
 environment, deployment, activity ID, user info, and dependency data. For example,
 timestamps should be recorded at the moment a log entry is created and formatted in a
 Phase 1 - Instrumentation
 Best practices for instrumentation
consistent, standardized way. All telemetry data should use Coordinated Universal Time
 (UTC) to ensure events can be accurately correlated across services, regions, and systems.
 Use structured telemetry , which is recorded in both human- and machine-readable
 formats (JSON, MessagePack, Protobuf).
 Make log verbosity configurable   because verbose logging can incur significant costs.
 Also, it can lead to noise making querying and filtering challenging. One strategy could
 be to set log levels according to the environment. Increase verbosity in lower
 environments, and pull back on verbosity in production. Another strategy is to align
 verbosity with the criticality of the component.
 Categorize by operational concern   to make filtering and analysis more efficient. For
 example, indicate purpose in telemetry data whether it's for audit, security, debugging, or
 performance.
 Enable correlation . Distributed tracing is particularly valuable in systems where requests
 traverse multiple services or machines. Assign a unique activity ID to each request and
 propagate it across services, threads, queues, dependencies. Correlation must rely on
 identifiers and context, not timestamps alone.
 Consider an ecommerce application. When a customer places an order, a business transaction
 begins. The API processes the payment, the database records the order, and a confirmation
 email is sent. When the system works as expected, everything completes within the expected
 timeframe. But suppose something breaks.
 Without instrumentation, you might only see: "Checkout failed." There's no context, no clear
 cause, while the user experience quietly deteriorates. Troubleshooting becomes guesswork. Is
 the database down? Did the email service time out? Is the payment provider experiencing
 issues?
 Example: Instrumentation
With proper instrumentation, the request is tracked end-to-end across every component. Logs
 reveal that the payment API returned a 500 error. A distributed trace shows latency spiking
 specifically within the payment service. Metrics confirm that the checkout failure rate has
 climbed from 1% to 8% in 10 minutes. That makes diagnosis systematic and data-driven rather
 than speculative.
 While instrumentation is about what operational signals should be tracked, this phase is about
 where to route the telemetry data   and manage it responsibly.
 It's common to use data collection services or monitoring agents that pull data and write the
 information directly to common storage.
 Or, the agents can act as a passive receiver that wait for the data to be sent from the
 application.
 
 Phase 2 - Telemetry data collection and storage
Telemetry usually comes from these sources:
 Application-level telemetry . After the application is instrumented by using SDKs or
 standards like OpenTelemetry, telemetry data can be pulled automatically using
 Application Performance Management (APM) tool, such as   Azure Application Insights . It
 will automatically capture custom business metrics like   OrderPlaced   and
 NewUserProfileCreated , and diagnostics data like application exceptions, dependency
 duration, and distributed traces. Then, that data is ingested into Azure Monitor Logs for
 analysis. Application Insights gives you the ability to control data retention periods,
 configure sampling, and manage certain privacy settings.
 Application host telemetry . Application hosts emit several categories of telemetry. These
 signals help monitor the behavior of the application platform, like request rate, request
 queue length, response time, dependency call count, and HTTP status code distribution.
 Application Insights is well-integrated with most Azure application hosting services like
 Azure Functions, App Service, and Virtual Machines.
 Platform logs . There's telemetry generated from the other infrastructure that the
 application runs on. In Azure, that's mainly   activity logs   and   resource logs . Activity logs
 track subscription-level operations (resource creation, updates, deletes). Resource logs
 that capture resource-specific events, like storage access logs, firewall events.
 Enable Diagnostic settings for each resource and route logs to a storage solution.
 Platform log collection requires explicit configuration. For example, Azure Monitor Agent.
 When installed on the VMs, it pulls local logs and delivers them to Azure Monitor,
 Microsoft Sentinel, and Microsoft Defender for Cloud.
 
 Telemetry data storage decision
Data storage should be chosen based on how you plan to use it. For instance, there might be a
 need for quick analysis of some telemetry data so that the results can be sent directly to the
 visualization and alerting subsystem (hot analysis). And so, storage for the hot tier should be
 able to do real-time processing. Alternatively, data that's subjected to warm or cold analysis is
 held in storage while it awaits processing.
 Create a matrix that clearly highlights the use case, requirements, and technology choices.
 Here's an example:
 Use Case   Recommended storage
 Interactive querying and troubleshooting   Azure Log Analytics
 Real-time analytics   Azure Databricks
 Long-term archival   Azure Blob Storage
 SIEM or security integration   Event Hub
 Aggregation and analysis for exploring trends and advanced analytics   Azure Data Explorer
 In some cases, you might send the same telemetry to multiple destinations for different
 purposes.
 A single application can generate massive volumes of telemetry from multiple web and worker
 roles, database shards, and supporting Azure services. Sending all of this data to a single
 central store can quickly overwhelm available I/O bandwidth and create a bottleneck. The
 monitoring system must scale with the system making sure critical data isn't lost. A practical
 way to achieve this is by introducing queuing.
 ﾉ   Expand table
 Telemetry performance and reliability considerations
In this architecture, a monitoring agent publishes telemetry data to a queue. A separate,
 asynchronous process, such as a storage writing service, consumes messages from the queue
 and writes them to shared storage.
 Using a message queue is recommended because it provides   at-least-once   delivery semantics,
 helping ensure that telemetry data is not lost after it is submitted. The storage writing service
 can run as an independent worker role, allowing ingestion and storage to scale independently
 and preventing the monitoring pipeline from becoming a system bottleneck.
 Not all telemetry needs to live forever. Be clear on how long you want to retain based on the
 use of the data. For example, raw debugging data may only require short-term retention,
 whereas performance metrics, historical trends, or auditing records may need long-term
 storage.
 Tradeoff : Telemetry data can grow significantly even within a short period of time. Set
 clear retention policies so that you keep the data that truly matters while letting go of what
 doesn't. Like spot trends, anticipate capacity issues within the right time window. At the
 same time, you avoid paying for storage you don't really need.
 In addition to retention policies that archive older data to lower-cost storage, there are other
 techniques to optimize costs. Where appropriate, down-sample it to reduce storage usage
 while preserving sufficient resolution for analysis. Aggregate related events to reduce storage
 footprint and process data faster.
 
 Telemetry data lifecycle management
 Telemetry data security
While telemetry isn't workload functional data, it's still critical from an operational perspective.
 From a security point: protect data against accidental deletion; control access with role-based
 access control (RBAC). Consider the use of:
 Enable soft delete to allow recovery within a defined period. Most Azure storage services
 offer soft delete. Refer to product documentation for details on the service you've chosen
 for your workload.
 Apply   resource locks   to prevent unintended changes or deletions to important resources.
 Sensitive data must be encrypted and scrubbed of personally identifiable information. If
 your workload needs to store telemetry for regulatory purposes, follow the governance
 policies according to those compliance requirements.
 Once telemetry is collected and stored, the next step is to turn raw data (logs, metrics, and
 traces) into insight. The outcome of this phase is to understand   what does the data mean and
 how to ensure the right people can act on them?
 Analyzing telemetry begins by structuring data around defined KPIs and performance metrics.
 Start by asking these questions:
 Are users experiencing failures?
 Is performance degrading?
 Are dependencies slowing down?
 Is capacity reaching limits?
 Are business KPIs trending negatively?
 To reach conclusive results, this phase involves complex queries and reporting checking against
 target metrics.
 To prepare data for analysis, a common step is to   aggregate data from multiple sources . For
 example, for distributed tracing, aggregation involves combining events with the same activity
 or transaction ID. Data preparation is another task during aggregation. Here, duplicates are
 removed, and irrelevant data is filtered out.
 Correlation is the process of   linking telemetry data from multiple system layers   to understand
 what is happening across the entire application environment. While individual logs, metrics, or
 traces provide snapshots of activity, correlation connects these pieces together to reveal cause-
 and-effect relationships.
 Phase 3 - Correlation, aggregation, analysis
 Correlation
Correlation is also important for diagnosing failures. An exception in a lower-level component
 (such as a database or infrastructure service) can propagate upward and cause application-
 level errors.
 To support effective correlation, telemetry data must include sufficient context, such as: activity
 IDs or correlation IDs, Timestamps in universal format, and service or component identifiers.
 Make sure that information is included during instrumentation.
 Not all telemetry data is analyzed with the same urgency. Evaluate which flows need hot, warm,
 and cold analysis paths, which determine how quickly data must be processed and how it is
 stored.
 Hot analysis (real-time)
 Hot analysis processes telemetry immediately after it is generated. This path is used when
 rapid detection and response are critical. Because these scenarios are time-sensitive, data
 must be available instantly. The storage technology must support fast indexing and
 querying. Sometimes analysis runs close to where the data is produced to reduce latency.
 Typical use cases include alerting systems, especially for security monitoring where detect
 and response must be done as soon as possible.
 Warm analysis (near-real-time investigation)
 Warm analysis occurs after telemetry is collected and lightly aggregated. It usually
 involves correlating multiple telemetry sources to understand why something happened.
 This analysis requires aggregation of multiple events, correlation, and statistical analysis
 across a group of events.
 It's common to use warm analysis for performance analysis and operational
 troubleshooting.
 Cold analysis (historical long-term data)
 Cold analysis works with large volumes of historical telemetry data and usually runs on a
 scheduled or ad-hoc basis. This is useful for identifying trends over a long period.
 Analysis can also generate alerts to notify you when action is needed. Here are some best
 practices:
 Supporting hot, warm, and cold analysis
 Best practices for alerts
Define thresholds based on historical data.
 Include sufficient context and filter out false alarms.
 Integrate with automated workflows like your support ticketing. systems, auto-
 remediation, scaling actions.
 Assign ownership to the responsible team.
 Set prioritization indicators like severity, which separate critical issues from informational
 notifications.
 Let's continue with the eCommerce example. By using hot analysis, it was detecting that the
 checkout failure rate increased from 1% to 8% within 10 minutes, the team began investigating
 by correlating telemetry across multiple sources.
 They first queried the application logs and filtered them to the relevant time window,
 confirming an increase in request timeout exceptions. By grouping the results by dependency,
 they identified that the spike in failures occurred in requests that relied on the database. Then,
 queried the database request telemetry and confirmed that query latency had doubled, using
 correlation IDs to verify that the failing requests were directly affected by the increased latency.
 Based on the collected metrics, they examined platform metrics during the same period and
 observed that the database server CPU utilization hit and remained at 90% for the time period,
 confirming that infrastructure-level database resource exhaustion was driving the request
 timeouts.
 Warm analysis revealed that the cause was the dependency on the database, which was under
 heavy load, because:
 Application logs showed errors with timeout exceptions
 Database latency doubled during that time
 Example: Correlation, aggregation, analysis
 
Platform logs showed that CPU on database server is at 90%
 By retaining analysis data over time, teams performed cold historical analysis to uncover
 trends. For example, consistent increase in database load or gradually rising response times
 can indicate a change in architecture or optimization. For example, scaling the database or
 optimizing queries may be necessary.
 With analysis in place, the next step is to take action.   How do we make the insights visible?
 Visualization converts complex telemetry into actionable insights using dashboards, charts, and
 reports.
 Align with your   health model   that show components should be labeled as Healthy,
 Degraded, or Unhealthy according your service level objectives (SLOs).
 Prioritize the display of actionable data . Avoid cluttering dashboards with non-critical
 details. Focus on information or trends that support decisions. For example, environment,
 service, region
 Support interactive exploration . Allow filtering by time range, service, or deployment.
 Enable ad-hoc queries to investigate anomalies.
 Tailor dashboards for intended audience. For example,
 Audience   View
 Developers   Real-time logs, traces, error trends
 Operators   KPIs, resource utilization, alerts
 Business stakeholders   High-level metrics, revenue-impact KPIs
 Tailor dashboards for intended use. For example,
 Phase 4 - Visualization
 Best practices for visualization
 ﾉ   Expand table
 ﾉ   Expand table
Use   View
 Operational reports   Resource usage, trends, exceptions, efficiency
 Security reports   Audit user actions, track anomalies for compliance
 Business reports   KPI trends, revenue per user, transactions over time
 Let's return to the eCommerce application. A developer oriented dashboard visualizes:
 Latency trends over the past 24 hours
 Failure rates by endpoint
 Database CPU usage
 Orders processed per minute
 From this dashboard, a developer can narrow in investigations about failure spikes when
 database CPU exceeds 85%. Meanwhile when latency exceeds 2 seconds for the checkout user
 flow, developer sees request ID, database load, and recent errors. At this point, with sufficient
 testing an automated workflow is triggered that scales database tier.
 The following antipatterns commonly undermine what monitoring can do for workloads.
 Antipattern   Guidance
 Logging too little, or too much
 - Missing contextual information required for
 troubleshooting.
 - Excessive verbosity creating noise, high ingestion costs, and
 slow queries.
 Strive for high signal, low noise:
 - Define logging standards at design time.
 - Log structured data with consistent
 fields.
 - Include contextual fields such as:
 Correlation ID, User/tenant ID (when
 allowed), Operation name, Environment.
 - Use log levels properly (Debug, Info,
 Warning, Error).
 - Implement sampling for high-volume
 components.
 - Periodically review log usefulness and
 cost.
 Missing correlation across services   Enable end-to-end traceability:
 - Generate at the entry point if not
 Example: Visualization
 Monitoring antipatterns and how to avoid them
 ﾉ   Expand table
Antipattern   Guidance
 Correlation IDs are not propagated across services. Logs,
 metrics, and traces are analyzed in isolation.
 included in the request, propagate the
 provided one if included.
 - Adopt distributed tracing standards.
 - Ensure logs, metrics, and traces share
 common identifiers.
 - Correlate telemetry types during
 analysis.
 Ignoring business context
 Monitoring is treated as purely technical and disconnected
 from business objectives. Only technical metrics (CPU,
 memory, latency) are emitted and analyzed.
 Align monitoring to business value:
 - Define business KPIs alongside technical
 SLIs.
 - Instrument business events.
 - Build dashboards that show business
 KPIs with supporting technical indicators.
 - Align alerts severity with customer
 impact.
 Unconfigured or mismanaged telemetry
 Logging is enabled without proper diagnostic configuration.
 All telemetry is stored in one place without purpose or
 categorization.
 Design telemetry architecture
 intentionally:
 - Define telemetry categories
 (Operational, Security, Audit, Business).
 - Route data to appropriate stores based
 on usage.
 - Configure retention and indexing
 policies.
 - Regularly audit diagnostic settings.
 Poor data governance
 Logs are considered harmless technical artifacts rather than
 regulated data. Raw telemetry is kept indefinitely. Sensitive
 data appears in logs. Retention and compliance are ignored.
 Treat monitoring data as production data:
 - Define retention policies per data type.
 - Mask or avoid logging sensitive data
 (PII, secrets).
 - Enforce encryption in transit and at rest.
 - Automate lifecycle management aligned
 with compliance requirements.
 Ignoring monitoring costs
 No planning for telemetry growth, ingestion volume, or
 storage expansion.
 Plan for observability cost in your cost
 model:
 - Estimate telemetry volume during
 design.
 - Model ingestion and retention costs.
 - Apply sampling, aggregation, and tiered
 storage.
 - Regularly review cost versus value.
 Inconsistent and fragmented telemetry
 Different teams emit logs in different schemas and naming
 conventions. Multiple disconnected tools are used.
 Standardize observability practices:
 - Establish naming conventions and
 common schemas.
 - Define tagging taxonomy.
 - Provide shared logging libraries or SDKs.
Antipattern   Guidance
 - Implement centralized governance and
 periodic reviews.
 Poorly designed dashboards
 Dashboards are cluttered, overly complex, or not aligned
 with KPIs or system health model.
 Design dashboards for decisions:
 - Define audience (Executive, Ops,
 Engineering).
 - Align to health model (Availability,
 Latency, Errors, Saturation).
 - Focus on clarity and actionable insights.
 - Remove decorative or redundant
 metrics.
 Alert fatigue
 Too many alerts, no severity differentiation, no ownership,
 and alerts lack context.
 Make alerts actionable:
 - Classify alerts (Critical, Warning,
 Informational).
 - Define ownership per alert.
 - Include contextual metadata in alerts.
 - Use dynamic thresholds where
 appropriate.
 - Regularly prune unnecessary alerts.
 No trend analysis or forecasting
 Monitoring focuses only on real-time failures with no long-
 term insight.
 Enable proactive monitoring:
 - Implement weekly/monthly trend
 dashboards.
 - Analyze error rates, latency, and capacity
 growth.
 - Forecast scaling needs and cost growth.
 - Include observability insights in
 architecture reviews.
 Core Monitoring Platform:
 Azure Monitor   is the central platform for collecting, analyzing, and acting on telemetry
 data from cloud and on-premises environments. It provides unified metrics, logs, and
 application monitoring.
 Azure Monitor Metrics   collects time-series data from monitored resources and
 supports real-time analysis and alerting.
 Azure Monitor Logs   provides Log Analytics with KQL for analyzing log data and
 creating custom insights.
 Azure Monitor Alerts   enables intelligent alerting with action groups, notification
 routing, and automated responses.
 Azure facilitation
Application Performance Monitoring:
 Application Insights   provides APM capabilities with end-to-end tracing, dependency
 mapping, and user behavior analytics.
 Visualization and Analysis:
 Azure Workbooks   enables custom dashboard creation with interactive analytics and rich
 visualizations for drill-down scenarios.
 Azure Dashboards   provides centralized views of Azure resources and monitoring data
 with role-based access controls.
 Log Analytics   is the analytics engine for querying and correlating multi-tier logs with
 advanced trending capabilities.
 Azure VM Insights   provides specialized monitoring for virtual machine workloads with
 performance maps and dependency tracking.
 Azure Container Insights   offers container-specific monitoring with cluster health, node
 performance, and pod-level insights.
 Network Watcher   provides network-specific monitoring, diagnostics, and analytics for
 Azure networking resources.
 Recommendations for designing and creating an observability framework
 Create an effective incident management plan to manage disruptions
 Performance efficiency design principles
 Recommendations for designing a reliable monitoring and alerting strategy
 Last updated on   03/31/2026

---
## 🔗 Related Context Links

* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
* **WAF README**: [WAF README](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)
