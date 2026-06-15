---
title: "System flow: Collect telemetry"
date: "03/16/2026"
source_range: "L47156-L49389"
---

# System flow: Collect telemetry

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L47156-L49389)

 System flow: Collect telemetry
Recommendations for handling
 transient faults
 Article   •   02/28/2025
 This guide describes the recommendations for handling transient faults in your cloud
 applications. All applications that communicate with remote services and resources must
 be sensitive to transient faults. This is especially true for applications that run in the
 cloud, where, because of the nature of the environment and connectivity over the
 internet, this type of fault is likely to be encountered more often. Transient faults include
 the momentary loss of network connectivity to components and services, the temporary
 unavailability of a service, and timeouts that occur when a service is busy. These faults
 are often self-correcting, so, if the action is repeated after a suitable delay, it's likely to
 succeed.
 This article provides general guidance for transient fault handling. For information about
 implementing retries in your application code to handle transient faults, see the   retry
 pattern   and when you're using Azure services, see the   Retry guidance for Azure services .
 Transient faults can occur in any environment, on any platform or operating system, and
 in any kind of application. For solutions that run on local on-premises infrastructure, the
 performance and availability of the application and its components are typically
 maintained via expensive and often underused hardware redundancy, and components
 and resources are located close to each other. This approach makes failure less likely,
 but transient faults can still occur, as can outages caused by unforeseen events like
 external power supply or network issues, or by disaster scenarios.
 Cloud hosting, including private cloud systems, can offer higher overall availability by
 using shared resources, redundancy, automatic failover, and dynamic resource allocation
 across many commodity compute nodes. However, because of the nature of cloud
 environments, transient faults are more likely to occur. There are several reasons for this:
 Many resources in a cloud environment are shared, and access to these resources
 is subject to throttling in order to protect the resources. Some services refuse
 connections when the load rises to a specific level, or when a maximum
 throughput rate is reached, to allow processing of existing requests and to
 maintain performance of the service for all users. Throttling helps to maintain the
 quality of service for neighbors and other tenants that use the shared resource.
 Transient Faults
Cloud environments use large numbers of commodity hardware units. They deliver
 performance by dynamically distributing load across multiple computing units and
 infrastructure components. They deliver reliability by automatically recycling or
 replacing failed units. Because of this dynamic nature, transient faults and
 temporary connection failures might occasionally occur.
 There are often more hardware components, including network infrastructure like
 routers and load balancers, between the application and the resources and services
 that it uses. This additional infrastructure can occasionally introduce additional
 connection latency and transient connection faults.
 Network conditions between the client and the server might be variable, especially
 when communication crosses the internet. Even in on-premises locations, heavy
 traffic loads can slow communication and cause intermittent connection failures.
 Transient faults can have a significant effect on the perceived availability of an
 application, even if it's been thoroughly tested under all foreseeable circumstances. To
 ensure that cloud-hosted applications operate reliably, you need to ensure that they can
 respond to the following challenges:
 The application must be able to detect faults when they occur and determine if the
 faults are likely to be transient, are long-lasting, or are terminal failures. Different
 resources are likely to return different responses when a fault occurs, and these
 responses can also vary depending on the context of the operation. For example,
 the response for an error when the application is reading from storage might differ
 from the response for an error when it's writing to storage. Many resources and
 services have well-documented transient-failure contracts. However, when such
 information isn't available, it can be difficult to discover the nature of the fault and
 whether it's likely to be transient.
 The application must be able to retry the operation if it determines that the fault is
 likely to be transient. It also needs to keep track of the number of times the
 operation is retried.
 The application must use an appropriate strategy for retries. The strategy specifies
 the number of times the application should retry, the delay between each attempt,
 and the actions to take after a failed attempt. The appropriate number of attempts
 and the delay between each one are often difficult to determine. The strategy
 varies depending on the type of resource and on the current operating conditions
 of the resource and the application.
 The following guidelines can help you design suitable transient fault handling
 mechanisms for your applications.
Many services provide an SDK or client library that contains a transient fault
 handling mechanism. The retry policy it uses is typically tailored to the nature and
 requirements of the target service. Alternatively, REST interfaces for services might
 return information that can help you determine whether a retry is appropriate and
 how long to wait before the next retry attempt.
 You should use the built-in retry mechanism when one is available, unless you have
 specific and well-understood requirements that make a different retry behavior
 more appropriate.
 Perform retry operations only when the faults are transient (typically indicated by
 the nature of the error) and when there's at least some likelihood that the
 operation will succeed when retried. There's no point in retrying operations that
 attempt an invalid operation, like a database update to an item that doesn't exist
 or a request to a service or resource that suffered a fatal error.
 In general, implement retries only when you can determine the full effect of doing
 so and when the conditions are well understood and can be validated. Otherwise,
 let the calling code implement retries. Remember that the errors returned from
 resources and services outside your control might evolve over time, and you might
 need to revisit your transient fault detection logic.
 When you create services or components, consider implementing error codes and
 messages that help clients determine whether they should retry failed operations.
 In particular, indicate whether the client should retry the operation (perhaps by
 returning an   isTransient   value) and suggest a suitable delay before the next retry
 attempt. If you build a web service, consider returning custom errors that are
 defined within your service contracts. Even though generic clients might not be
 able to read these errors, they're useful in the creation of custom clients.
 Optimize the retry count and the interval to the type of use case. If you don't retry
 enough times, the application can't complete the operation and will probably fail.
 If you retry too many times, or with too short an interval between tries, the
 Implementing retries
 Determine if there's a built-in retry mechanism
 Determine if the operation is suitable for retrying
 Determine an appropriate retry count and interval
application might hold resources like threads, connections, and memory for long
 periods, which adversely affects the health of the application.
 Adapt values for the time interval and the number of retry attempts to the type of
 operation. For example, if the operation is part of a user interaction, the interval
 should be short and only a few retries should be attempted. By using this
 approach, you can avoid making users wait for a response, which holds open
 connections and can reduce availability for other users. If the operation is part of a
 long running or critical workflow, where canceling and restarting the process is
 expensive or time-consuming, it's appropriate to wait longer between attempts
 and retry more times.
 Keep in mind that determining the appropriate intervals between retries is the
 most difficult part of designing a successful strategy. Typical strategies use the
 following types of retry interval:
 Exponential back-off . The application waits a short time before the first retry
 and then exponentially increases the time between each subsequent retry. For
 example, it might retry the operation after 3 seconds, 12 seconds, 30 seconds,
 and so on. To further improve this strategy, you can add jitter to the exponential
 back-off. Jitter introduces a random delay to each retry attempt, which helps to
 prevent multiple clients from retrying simultaneously and causing a spike in
 load
 Incremental intervals . The application waits a short time before the first retry,
 and then incrementally increases the time between each subsequent retry. For
 example, it might retry the operation after 3 seconds, 7 seconds, 13 seconds,
 and so on.
 Regular intervals . The application waits for the same period of time between
 each attempt. For example, it might retry the operation every 3 seconds.
 Immediate retry . Sometimes a transient fault is brief, possibly caused by an
 event like a network packet collision or a spike in a hardware component. In this
 case, retrying the operation immediately is appropriate because it might
 succeed if the fault is cleared in the time that it takes the application to
 assemble and send the next request. However, there should never be more than
 one immediate retry attempt. You should switch to alternative strategies, like
 exponential back-off or fallback actions, if the immediate retry fails.
 Randomization . Any of the retry strategies listed previously can include a
 randomization to prevent multiple instances of the client sending subsequent
 retry attempts at the same time. For example, one instance might retry the
operation after 3 seconds, 11 seconds, 28 seconds, and so on, while another
 instance might retry the operation after 4 seconds, 12 seconds, 26 seconds, and
 so on. Randomization is a useful technique that can be combined with other
 strategies.
 As a general guideline, use an exponential back-off with jitter strategy for
 background operations, and use immediate or regular interval retry strategies for
 interactive operations. In both cases, you should choose the delay and the retry
 count so that the maximum latency for all retry attempts is within the required
 end-to-end latency requirement.
 Take into account the combination of all factors that contribute to the overall
 maximum timeout for a retried operation. These factors include the time it takes
 for a failed connection to produce a response (typically set by a timeout value in
 the client), the delay between retry attempts, and the maximum number of retries.
 The total of all these times can result in long overall operation times, especially
 when you use an exponential delay strategy where the interval between retries
 grows rapidly after each failure. If a process must meet a specific service-level
 agreement (SLA), the overall operation time, including all timeouts and delays,
 must be within the limits defined in the SLA.
 Don't implement overly aggressive retry strategies. These are strategies that have
 intervals that are too short or retries that are too frequent. They can have an
 adverse effect on the target resource or service. These strategies might prevent the
 resource or service from recovering from its overloaded state, and it will continue
 to block or refuse requests. This scenario results in a vicious circle, where more and
 more requests are sent to the resource or service. Consequently, its ability to
 recover is further reduced.
 Take into account the timeout of the operations when you choose retry intervals in
 order to avoid launching a subsequent attempt immediately (for example, if the
 timeout period is similar to the retry interval). Also, consider whether you need to
 keep the total possible period (the timeout plus the retry intervals) below a specific
 total time. If an operation has an unusually short or long timeout, the timeout
 might influence how long to wait and how often to retry the operation.
 Use the type of the exception and any data it contains, or the error codes and
 messages returned from the service, to optimize the number of retries and the
 interval between them. For example, some exceptions or error codes (like the HTTP
 code 503, Service Unavailable, with a Retry-After header in the response) might
 indicate how long the error might last, or that the service failed and won't respond
 to any subsequent attempt.
Consider using a dead-letter queue approach to make sure that all the information
 from the incoming invocation doesn't get lost after all retry attempts have been
 exhausted.
 In most cases, avoid implementations that include duplicated layers of retry code.
 Avoid designs that include cascading retry mechanisms or that implement retry at
 every stage of an operation that involves a hierarchy of requests, unless you have
 specific requirements that require doing so. In these exceptional circumstances,
 use policies that prevent excessive numbers of retries and delay periods, and make
 sure you understand the consequences. For example, say one component makes a
 request to another, which then accesses the target service. If you implement retry
 with a count of three on both calls, there are nine retry attempts in total against
 the service. Many services and resources implement a built-in retry mechanism.
 You should investigate how you can disable or modify these mechanisms if you
 need to implement retries at a higher level.
 Never implement an endless retry mechanism. Doing so is likely to prevent the
 resource or service from recovering from overload situations and to cause
 throttling and refused connections to continue for a longer time. Use a finite
 number of retries, or implement a pattern like   Circuit Breaker   to allow the service
 to recover.
 Never perform an immediate retry more than once.
 Avoid using a regular retry interval when you access services and resources on
 Azure, especially when you have a high number of retry attempts. The best
 approach in this scenario is an exponential back-off strategy with a circuit-breaking
 capability.
 Prevent multiple instances of the same client, or multiple instances of different
 clients, from sending retries simultaneously. If this scenario is likely to occur,
 introduce randomization into the retry intervals.
 Fully test your retry strategy under as wide a set of circumstances as possible,
 especially when both the application and the target resources or services that it
 uses are under extreme load. To check behavior during testing, you can:
 Avoid anti-patterns
 Test retry strategies and implementation
Include transient faults in your   chaos engineering and fault injection   practices
 by purposely introducing them into your nonproduction and production
 environments. For example, send invalid requests or add code that detects test
 requests and responds with different types of errors.
 Create a mockup of the resource or service that returns a range of errors that
 the real service might return. Cover all the types of errors that your retry
 strategy is designed to detect.
 For custom services that you create and deploy, force transient errors to occur
 by temporarily disabling or overloading the service. (Don't attempt to overload
 any shared resources or shared services in Azure.)
 Use libraries or solutions that intercept and modify network traffic to replicate
 unfavorable scenarios from your automated tests. For example, the tests can
 add extra roundtrip times, drop packets, modify headers, or even change the
 body of the request itself. Doing so enables deterministic testing of a subset of
 the failure conditions, for transient faults and other types of failures.
 When testing a client web application's resiliency to transient faults, use the
 browser's developer tools or your testing framework's ability to   mock   or   block
 network requests.
 Perform high load factor and concurrent tests to ensure that the retry
 mechanism and strategy works correctly under these conditions. These tests
 also help ensure that the retry doesn't have an adverse effect on the operation
 of the client or cause cross-contamination between requests.
 A   retry policy   is a combination of all the elements of your retry strategy. It defines
 the detection mechanism that determines whether a fault is likely to be transient,
 the type of interval to use (like regular, exponential back-off, and randomization),
 the actual interval values, and the number of times to retry.
 Implement retries in many places, even in the simplest application, and in every
 layer of more complex applications. Rather than hard-coding the elements of each
 policy at multiple locations, consider using a central point to store all policies. For
 example, store values like the interval and retry count in application configuration
 files, read them at runtime, and programmatically build the retry policies. Doing so
 makes it easier to manage the settings and to modify and fine-tune the values in
 order to respond to changing requirements and scenarios. However, design the
 Manage retry policy configurations
system to store the values rather than rereading a configuration file every time,
 and use suitable defaults if the values can't be obtained from configuration.
 Store the values that are used to build the retry policies at runtime in the
 application's configuration system so that you can change them without needing
 to restart the application.
 Take advantage of built-in or default retry strategies that are available in the client
 APIs that you use, but only when they're appropriate for your scenario. These
 strategies are typically generic. In some scenarios, they might be all you need, but
 in other scenarios they don't offer the full range of options to suit your specific
 requirements. To determine the most appropriate values, you need to perform
 testing to understand how the settings affect your application.
 As part of your retry strategy, include exception handling and other
 instrumentation that logs retry attempts. An occasional transient failure and retry
 are expected and don't indicate a problem. Regular and increasing numbers of
 retries, however, are often an indicator of a problem that might cause a failure or
 that degrades application performance and availability.
 Log transient faults as warning entries rather than as error entries so that
 monitoring systems don't detect them as application errors that might trigger false
 alerts.
 Consider storing a value in your log entries that indicates whether retries are
 caused by throttling in the service or by other types of faults, like connection
 failures, so that you can differentiate them during analysis of the data. An increase
 in the number of throttling errors is often an indicator of a design flaw in the
 application or the need to switch to a premium service that offers dedicated
 hardware.
 Consider measuring and logging the overall elapsed times for operations that
 include a retry mechanism. This metric is a good indicator of the overall effect of
 transient faults on user response times, process latency, and the efficiency of
 application use cases. Also log the number of retries that occur so you can
 understand the factors that contribute to the response time.
 Consider implementing a telemetry and monitoring system that can raise alerts
 when the number and rate of failures, the average number of retries, or the overall
 times elapsed before operations succeed is increasing.
 Log and track transient and nontransient faults
Consider how to handle operations that continue to fail at every attempt.
 Situations like this are inevitable.
 Although a retry strategy defines the maximum number of times that an
 operation should be retried, it doesn't prevent the application from repeating
 the operation again with the same number of retries. For example, if an order
 processing service fails with a fatal error that puts it out of action permanently,
 the retry strategy might detect a connection timeout and consider it to be a
 transient fault. The code retries the operation a specified number of times and
 then gives up. However, when another customer places an order, the operation
 is attempted again, even though it will fail every time.
 To prevent continual retries for operations that continually fail, you should
 consider implementing the   Circuit Breaker pattern . When you use this pattern, if
 the number of failures within a specified time window exceeds a threshold,
 requests return to the caller immediately as errors, and there's no attempt to
 access the failed resource or service.
 The application can periodically test the service, on an intermittent basis and
 with long intervals between requests, to detect when it becomes available. An
 appropriate interval depends on factors like the criticality of the operation and
 the nature of the service. It might be anything between a few minutes and
 several hours. When the test succeeds, the application can resume normal
 operations and pass requests to the newly recovered service.
 In the meantime, you might be able to fall back to another instance of the
 service (maybe in a different datacenter or application), use a similar service that
 offers compatible (maybe simpler) functionality, or perform some alternative
 operations based on the hope that the service will be available soon. For
 example, it might be appropriate to store requests for the service in a queue or
 data store and retry them later. Or you might be able to redirect the user to an
 alternative instance of the application, degrade the performance of the
 application but still offer acceptable functionality, or just return a message to
 the user to indicate that the application isn't currently available.
 When you're deciding on the values for the number of retries and the retry
 intervals for a policy, consider whether the operation on the service or resource is
 part of a long-running or multistep operation. It might be difficult or expensive to
 Manage operations that continually fail
 Optimize retry implementation
compensate all the other operational steps that have already succeeded when one
 fails. In this case, a very long interval and a large number of retries might be
 acceptable as long as that strategy doesn't block other operations by holding or
 locking scarce resources.
 Consider whether retrying the same operation could cause inconsistencies in data.
 If some parts of a multistep process are repeated and the operations aren't
 idempotent, inconsistencies might occur. For example, if an operation that
 increments a value is repeated, it produces an invalid result. Repeating an
 operation that sends a message to a queue might cause an inconsistency in the
 message consumer if the consumer can't detect duplicate messages. To prevent
 these scenarios, design each step as an idempotent operation. For more
 information, see   Idempotency patterns .
 Consider the scope of operations that are retried. For example, it might be easier
 to implement retry code at a level that encompasses several operations and retry
 them all if one fails. However, doing so might result in idempotency issues or
 unnecessary rollback operations.
 If you choose a retry scope that encompasses several operations, take into account
 the total latency of all of them when you determine retry intervals, when you
 monitor the elapsed times of the operation, and before you raise alerts for failures.
 Consider how your retry strategy might affect neighbors and other tenants in a
 shared application and when you use shared resources and services. Aggressive
 retry policies can cause an increasing number of transient faults to occur for these
 other users and for applications that share the resources and services. Likewise,
 your application might be affected by the retry policies implemented by other
 users of the resources and services. For business-critical applications, you might
 want to use premium services that aren't shared. Doing so gives you more control
 over the load and consequent throttling of these resources and services, which can
 help to justify the extra cost.
 > [!NOTE]
 See   Issues and considerations   in the Retry pattern article for further guidance on
 tradeoffs and risks.
 Azure facilitation
Most Azure services and client SDKs provide a retry mechanism. However, these
 mechanisms differ because each service has different characteristics and requirements,
 and each retry mechanism is tuned to the specific service. This section summarizes the
 retry mechanism features for some commonly used Azure services.
 Service   Retry capabilities   Policy
 configuration
 Scope   Telemetry
 features
 Microsoft
 Entra ID
 Native in the
 Microsoft
 Authentication
 Library (MSAL)
 Embedded into
 the MSAL library
 Internal   None
 Azure Cosmos
 DB
 Native in the
 service
 Not
 configurable
 Global   TraceSource
 Azure Data
 Lake Storage
 Native in the client   Not
 configurable
 Individual operations   None
 Azure Event
 Hubs
 Native in the client   Programmatic   Client   None
 Azure IoT Hub   Native in the client
 SDK
 Programmatic   Client   None
 Azure Cache
 for Redis
 Native in the client   Programmatic   Client   TextWriter
 Azure
 Cognitive
 Search
 Native in the client   Programmatic   Client   ETW or
 custom
 Azure Service
 Bus
 Native in the client   Programmatic   NamespaceManager,
 MessagingFactory, and
 client
 ETW
 Azure Service
 Fabric
 Native in the client   Programmatic   Client   None
 Azure SQL
 Database with
 ADO.NET
 Polly   Declarative and
 programmatic
 Single statements or
 blocks of code
 Custom
 SQL Database
 with Entity
 Framework
 Native in the client   Programmatic   Global per AppDomain   None
 ﾉ   Expand table
Service   Retry capabilities   Policy
 configuration
 Scope   Telemetry
 features
 SQL Database
 with Entity
 Framework
 Core
 Native in the client   Programmatic   Global per AppDomain   None
 Azure Storage   Native in the client   Programmatic   Client and individual
 operations
 TraceSource
 See   Reliable web app pattern for .NET   for an example that uses many of the patterns
 discussed in this article. There's also a   reference implementation   on GitHub.
 Circuit Breaker pattern
 Retry pattern
 Throttling pattern
 Compensating Transaction pattern
 A blog post on idempotency patterns
 Connection Resiliency
 Inject mock services
 Dead-letter queue pattern
 Refer to the complete set of recommendations.
 > [!NOTE]
 For most of the Azure built-in retry mechanisms, there's currently no way to apply a
 different retry policy for different types of errors or exceptions. You should
 configure a policy that provides the optimum average performance and availability.
 One way to fine-tune your policy is to analyze log files to determine the type of
 transient faults that are occurring.
 Example
 Related links
 Reliability checklist
 Reliability checklist
Feedback
 Was this page helpful?      Yes      No
Develop a disaster recovery plan for multi-
 region deployments
 10/01/2025
 As a cloud solution architect, you play a key part in ensuring that recovery from wide-scope
 failures is intentionally planned, designed, and documented as a disaster recovery (DR) plan. In
 case of failure, the quality of that plan influences whether the event is a temporary setback or
 becomes a reputational and financial crisis.
 The plan should be based on strategies guided by business priorities and governed by
 measurable objectives. This article guides you through the process of developing a practical DR
 plan, starting with the foundational practices of restoring services to mindset shift that defends
 business continuity under pressure.
 Before you start developing your plan, familiarize yourself with a common vocabulary. Establish
 these terms as shared language to enable clear communication and coordinated decision-
 making when activating the DR plan.
 Term   Definition
 Active-active (hot
 standby)
 Two or more environments fully operational and serving live traffic simultaneously
 across multiple regions. If one environment fails, others continue handling the load
 with zero or near-zero disruption.
 Active-passive
 (cold standby)
 Environment that isn't running and requires provisioning and data restoration when
 activated. Lowest cost, longest recovery time.
 Active-passive
 (warm standby)
 Partially provisioned environment running minimal services that can scale up quickly
 during failures.
 Business
 continuity
 Strategies for ensuring critical operations continue during and after disruptions,
 encompassing DR, personnel, communication, and processes.
 Disaster recovery
 (DR) plan
 Detailed, executable procedures for recovering specific systems, including step-by-
 step actions, roles, responsibilities, failover sequences, and communication
 workflows.
 Disaster recovery
 (DR) strategy
 High-level approach defining goals, principles, and recovery posture for responding
 to catastrophic failures across workloads.
 Terminology
 ﾉ   Expand table
Term   Definition
 DR activation   Formal decision to initiate disaster recovery procedures, typically requiring executive
 authorization.
 Failback   Process of returning workloads to the original primary environment after incident
 resolution.
 Failover   Process of shifting workloads from primary to standby environment during a
 disaster.
 Recovery point
 objective (RPO)
 Amount of time it can take to restore essential functionalities and access to data
 before incurring major losses. RPO determines how often you should back up
 essential data.
 Recovery time
 objective (RTO)
 Amount of time that it takes to restore essential access, data, and functionalities
 after a technology-related disaster.
 Disaster recovery (DR) is a strategic and methodical approach to restoring systems or critical
 parts of them, after a major failure event.
 In cloud environments, temporary failures are normal. These brief disruptions, often referred to
 as   blips , might result in unavailability of isolated components, unexpected drop in
 performance. They're typically resolved through platform resiliency features and built-in self-
 healing mechanisms without human intervention.
 Disasters , however, are a different class of event. They're broad in scope, affect multiple
 systems or services simultaneously, and can bring the system to a halt. These events require
 external intervention and specialized roles, guided by a well-defined DR plan that can be
 activated when the system's built-in self-healing resilience isn't enough. Some examples
 include:
 Complete regional outages
 Loss of control plane access or service management capabilities
 Corrupted production environments due to malicious activity or critical misconfiguration
 Severe infrastructure failures affecting multiple tiers of the system
 Natural disasters or geopolitical events causing extended service unavailability
 Unattended blips can escalate into full-scale disasters. While advanced monitoring and health
 modeling can help detect and mitigate these issues early, that topic is beyond the scope of this
 What is disaster recovery?
article. For more information, see   Health modeling .
 Ultimate goal of DR is business continuity within defined quantitative metrics. Think of the plan
 as a coordinated effort that requires predefined procedures, clear communication protocols,
 and executive-level decision-making.
 Not all workloads (or parts of it) need a heroic recovery plan. Recovery should reflect its
 criticality.
 Over-engineering low-impact services wastes resources; under-preparing high-impact ones
 risks serious consequences. The key is right-sizing your recovery strategy based on business
 impact. Use the following classification tiers as a starting point to assess criticality and align
 your disaster recovery investments appropriately.
 A common way to quantify tiers is through Service Level Objectives (SLOs), often expressed as
 'five nines' (99.999%), 'four nines' (99.99%), and so on. These percentiles broadly represent the
 level of availability expected for a given workload.
 Most important metrics in DR strategy are Recovery Time Objective (RTO) and Recovery Point
 Objective (RPO), both quantified as time units. RTO defines how quickly a system must be
 restored after a disruption, it's about downtime tolerance. RPO defines how much data loss is
 acceptable, it reflects how frequently data must be backed up.
 This article assumes that your SLOs and recovery metrics have already been defined and
 won'tcover how to calculate them. If you need guidance on establishing meaningful SLOs, refer
 to   Reliability metrics .
 Select your criticality tier
 ）   Important
 Criticality is a business decision and it's your responsibility to help guide that decision. It
 depends on what your workload does, who relies on it, and what happens if it goes down.
 Azure doesn't decide what's mission critical,   you do . If an outage would hit your revenue,
 damage customer trust, or put you out of compliance, then that's a critical system. Own
 that decision, and design with it in mind.
The mission-critical tier includes entire workloads or specific components where downtime isn't
 an option and cost saving is secondary to continuity. These systems are fundamental to the
 organization, directly driving revenue, safeguarding customer trust, or impacting lives.
 Common examples include financial platforms, healthcare systems, and security infrastructure.
 This tier demands SLOs above 99.99%, with RTO measured in seconds and RPO approaching
 zero. To meet these requirements, an active-active, multi-region deployment is typically
 necessary, enabling instant recovery with no interruption to users.
 When mission-critical systems fail, the consequences are immediate and significant: lost
 revenue, reputational damage, or regulatory exposure.
 Business-critical systems are essential to day-to-day operations and customer experience, but
 unlike mission-critical systems, they can tolerate brief periods of disruption, as long as recovery
 is fast and data loss is minimal. These systems are often driven by revenue incentive, such as e-
 commerce platforms, customer-facing applications, and partner portals.
 They typically require SLOs around 99.95%, with RTO and RPO measured in minutes. A mix of
 active-active or warm standby deployments is often used to balance resiliency with cost.
 While short outages may be survivable, extended downtime in this tier directly affects revenue,
 user satisfaction, and brand credibility. Predictability and speed of recovery is critical.
 
 Tier 0: Mission Critical
 Tier 1: Business Critical
Business-operational systems support internal teams and processes. While not directly
 customer-facing, they're essential for productivity and operational continuity. Typical examples
 include reporting platforms, internal dashboards, and administrative tools.
 These systems generally target SLOs around 99.9%, with RTO and RPO measured in hours. An
 active-passive with warm/cold deployment strategy is common, where secondary
 environments remain inactive until needed, optimizing for cost over recovery speed.
 Outages in this tier may not immediately impact customers, but longer disruptions can slow
 down the business. Timely recovery is important, even if it's not immediate.
 Administrative systems are non-critical workloads that support background operations or serve
 low-urgency use cases. These typically include archival platforms, sandbox environments,
 training portals, or batch-processing tools where availability isn't time-sensitive.
 With SLOs below 99.9%, these systems tolerate longer recovery windows, with RTO ranging
 from hours to days and RPO measured in hours. The most cost-effective approach here's
 typically backup and restore, minimizing ongoing infrastructure costs while still preserving
 recoverability.
 While delays in this tier are generally acceptable, data integrity must still be protected. These
 systems may not stop the business if they go down, but losing them entirely could still create
 compliance risks or knowledge gaps over time.
 Before you start your DR strategy, classify your workloads based on actual business impact and
 recovery requirements.
 Start by listing every user flow in your workload. Document what it does, who relies on it, and
 what happens if it goes down. Different flows within the same workload may require different
 disaster recovery strategies based on their individual business impact and criticality.
 Work with your business stakeholders to get their sign off on these classifications. Confirm RTO
 and RPO targets based on real business consequences, not just technical opinions. Their
 commitment sets the foundation and your DR strategy builds on that. Without alignment on
 business risk, a technical response lacks direction.
 Tier 2: Business Operational
 Tier 3: Administrative
 Classify your workload
Review these classifications regularly. As business needs evolve, update your DR plan
 accordingly.
 Here are some key friction points that you should be cautious about, otherwise DR planning
 can turn into a costly exercise without the right outcomes.
 Mismatch between expectations and budget . Set expectations properly so that
 stakeholders don't expect hot standby performance on a cold standby budget. The gap
 between RTO/RPO promises and budgets can lead to risk and disappointment.
 Shared service dependencies can break your chain . Your DR plan is only as effective as
 its weakest component. If your workloads depend on shared or third-party resources,
 which lack proper failover strategies, it can create vulnerabilities during a disaster.
 DR activation criteria must be crystal clear . Everyone listed in the accountability list must
 be clear on the criteria. Without this, there might be hesitation to initiate recovery, which
 can cause unnecessary delays.
 Failback is just as important as failover . While many focus on treating failover as a
 cutover, sometimes failback is a viable option. However, returning operations to the
 primary site often involves more complexity. Make sure to plan and test failback
 procedures. A good guideline is to automate failover while managing failback through a
 controlled process.
 The cost of disaster recovery scales with the criticality of the workload.
 Tier 0 (Mission Critical)   comes with the highest cost, and that's expected. Active-active
 deployments and redundant infrastructure significantly increase your spend in exchange
 for near-zero downtime. When it comes to cost optimization, your best options are
 standard practices like reserved instances or Azure Hybrid Benefit where applicable.
 Strive for simplicity in your design. Over-engineering beyond well-defined requirements is
 where hidden costs quietly build up. Keep in mind, foundational practices like
 infrastructure as code, automated deployments, and testing introduce upfront
 engineering effort. While that effort might compete with delivering new features,
 compromising investment in strong operations is just not an option.
 Watch out for these friction points
 Optimize your recovery costs
Tier 1 (Business Critical)   offers a balance, typically using warm standby environments that
 reduce cost.
 Lower baseline capacity in the warm standby by deploying compute resources in the
 secondary region at partial scale and enabling auto-scaling to ramp up only when
 needed. This approach avoids paying for full capacity 24/7.
 Using manually triggered failover process with an orchestrated runbook to reduce
 complexity and ongoing operational costs compared to fully automated failover. Regular
 failover testing helps identify inefficiencies,
 Tier 2 (Business Operational)   focuses on optimizing costs by using cold standby setups
 and pay-as-you-go options like spot instances and consumption pricing. Automate
 provisioning of PaaS compute in the secondary region only when needed to avoid paying
 for idle resources. Define clear disaster criteria and failover processes to prevent
 unnecessary failovers. Regular testing ensures recovery targets are met and highlights
 areas to trim costs.
 Tier 3 (Administrative)   prioritizes cost savings by relying on backup and archival storage
 with longer recovery windows. Use replicated Azure Backup vaults in a secondary region
 to protect persistent data without running standby infrastructure. Regularly test restore
 processes to ensure reliability while keeping expenses to a minimum.
 Whatever your tier might be, use the right tooling to review costs. Microsoft Cost Management
 and Azure Advisor provide tools to monitor, forecast, and optimize spending across all tiers.
 Tag resources and set budget thresholds to make accountability and chargeback models easier
 to track. For information on Microsoft-recommended tags, see   Tagging mission-critical
 workloads .
 A strong Disaster Recovery (DR) plan turns strategy into decisive action. Activation begins with
 a combination of automated alerts and human oversight. Observability tools flag potential
 issues such as performance slowdowns and trigger alerts for the operations team to
 investigate. They review dashboards for anomalies and assess the situation. If the issue appears
 broader or more severe, it's escalated and additional teams may be involved. After there's
 enough evidence, the DR lead formally declares a disaster, initiating a structured failover
 process to maintain system continuity.
 To make this possible, every DR plan should include three essential components: a clear
 runbook, a well-defined communication plan, and a structured escalation path.
 Document your DR plan
A communication plan ensures that the right information reaches the right people at the right
 time during a disruption. It supports coordination, reduces confusion, and keeps stakeholders
 informed throughout the recovery process. Your plan should cover these aspects:
 Activation criteria and approvals . Establish what qualifies as a DR event. Identify who has
 authority to trigger the DR process. Document escalation paths and decision checkpoints.
 Roles and responsibilities . Define who's responsible for communicating, and to whom.
 Key stakeholders . Identify key internal and external audiences, such as, employees,
 leadership, partners, and customers.
 Communication channels . Establish primary and backup methods like email, SMS, and
 others. Also establish frequency of updates to those channels.
 Notifications and templates . Outline when to send updates and prepare pre-approved
 messaging templates for email, status page, and incident channels.
 Escalation and continuity . Ensure there's a structured way to escalate issues if someone is
 unavailable or things change quickly. Communication plans must address both internal
 and external stakeholders with appropriate detail and frequency and using separate
 channels. Internal communication provides regular updates to executive leadership and
 business users, focusing on business impact, timelines, and resource needs. External
 communication coordinates with customers, partners, and regulatory bodies, and include
 current status and realistic timeframes for restoration.
 A strong runbook replaces abstract strategies with structure and allows the team to respond
 under pressure. Make it clear, make it practical, and make sure it works. Start with a simple
 outline and build gradually. Collaborate with business, security, and operations to ensure full
 coverage.
 Document failover and failback procedures . Write step-by-step technical instructions for
 initiating failover. Reference tools and scripts to execute with links or references. Establish
 criteria for initiating failback and coordinated cutover steps.
 Develop a step-by-step process for failover execution:
 DR communication plan
 DR runbook
 ﾉ   Expand table
Action   Owner   Criteria
 1. Detect incident   Monitoring/Operations   The incident is triggered by alerts or user reports.
 2. Assess severity   Incident Manager   Use the Incident Classification Table to determine
 severity level.
 3. Declare outage (if
 needed)
 Senior Ops/BCDR Lead   Declare outage for High and Critical severity
 incidents only.
 4. Notify
 stakeholders
 Communications Lead   Follow the established Communication Plan for
 notifications.
 5. Initiate runbook
 execution
 Operations Team   Initiate execution of the DR runbook, including
 automated runbooks and manual steps.
 6. Prepare secondary
 infrastructure
 Operations Team   Deploy and/or scale-up and validate
 infrastructure configuration in secondary.
 7. Ensure data
 integrity
 Operations Team   Restore data from backups, if needed, and
 validate data integrity and adherence to RPO.
 8. Recover
 applications
 Ops/QA Team   Deploy, if needed, and activate applications in
 secondary. Validate correct operation and all
 dependencies
 9. Traffic cutover   Operations Team   Transition user to secondary environment. Update
 DNS records if necessary
 10. Close incident
 and document
 Incident Manager   Conduct post-mortem and update incident
 records.
 Similarly, create a failback decision and execution process (primary region available):
 Action   Owner   Criteria/decision point
 1. Monitor primary
 region health
 Operations/Cloud Team   Verify that the primary region passes all health
 checks and is fully operational.
 Use automated monitoring tools and manual
 validation to confirm readiness.
 2. Assess business
 impact
 Application
 Owner/Business
 Continuity
 Confirm business readiness for failback,
 including low-traffic windows and required
 approvals.
 Coordinate with stakeholders to ensure timing
 aligns with business needs.
 ﾉ   Expand table
Action   Owner   Criteria/decision point
 3. Review data
 synchronization
 Database/Infra Team   Ensure that data in the secondary region is
 synchronized with the primary and meets
 RPO/RTO requirements.
 Use replication status dashboards to verify data
 consistency.
 4. Communicate
 failback plan
 Incident Manager   Notify stakeholders of the planned failback,
 including timeline and potential impact.
 Use email, Teams, or incident management
 tools for communication.
 5. Prepare primary
 region
 Infra/Cloud Team   Validate that infrastructure, security, and
 application components are ready in the
 primary region.
 Run pre-failback checklists to ensure complete
 readiness.
 6. Initiate failback   Operations/Cloud Team   Proceed only with approved change request
 and when all criteria are met.
 Begin redirecting traffic and workloads to the
 primary region.
 7. Monitor failback
 progress
 Operations/Cloud Team   Monitor for errors, latency, or data loss during
 the transition process.
 Use dashboards and alerting systems to track
 progress.
 8. Validate application
 functionality
 Application Owner/QA   Confirm that applications and services are fully
 functional in the primary region.
 Run smoke tests and regression tests to
 validate functionality.
 9. Finalize and close
 incident
 Incident Manager   Ensure all systems are stable, stakeholders are
 informed, and documentation is updated.
 Complete post-mortem analysis and capture
 lessons learned.
 Establish health validation and readiness checks . Define how you verify service
 functionality post-failover. Include application-level, infrastructure, and data integrity
 checks.
 Plan post-recovery and review . Outline actions to clean up temporary environments.
 Document data reconciliation if applicable. Schedule root cause analysis and DR debrief.
 > [!TIP]
During disaster recovery, speed and clarity are everything. An escalation plan ensures that
 when things aren't going according to plan, the right people are alerted quickly.
 Escalation triggers.   Define exactly when to escalate, whether it's a missed recovery
 milestone, a critical system failure, or an unresponsive vendor.
 Chain of command.   In the identified list of roles and contacts, lay out in what order to
 contact. That is, how to escalate issues through primary, secondary, and backup
 personnel. Also include response time expectations. For example, call the DR manager
 within 15 minutes on phone or emergency communications platform.
 Incident severity levels.   Categorize incidents by impact so that minor issues don't clog
 the system, and major ones get immediate attention from leadership.
 Here's an example template:
 Severity
 level
 Description   Examples   Outage declaration
 trigger
 Stakeholders
 notified
 Low   Minor service
 degradation
 Brief latency spike   No formal declaration   Operations Team
 Medium   Partial service
 degradation
 Single service
 errors
 Incident logged,
 under observation
 Ops, Business Leads
 High   Major outage,
 widespread impact
 Multi-service failure   Formal outage
 declaration
 All stakeholders,
 Customers
 Critical   Total loss, business-
 critical
 Complete regional
 Azure failure
 Immediate
 declaration, C-level
 All stakeholders,
 Exec Team
 Treat your DR runbook like production code: version it and make it accessible. Use version
 control tools like Git or a versioned wiki to track updates and ensure accuracy over time.
 Just as important, make sure the runbook is always reachable, even during an outage.
 Store it in multiple formats, including offline or printable versions, so teams can access it
 when it matters most.
 DR escalation plan
 ﾉ   Expand table
 Test regularly and improve the plan
Disaster recovery is an operational discipline. A DR plan that's never tested stays theoretical
 and unproven.
 Rehearse the runbook at a regular cadence to simulate scenarios and clarify team roles.
 Schedule full or partial failover drills to validate actual recovery steps and timings. A
 planned failover simulates a regional outage to practice smooth system transitions. Tools
 like Azure Chaos Studio are used to test unplanned failures and see how systems
 respond.
 After every test, check data to confirm nothing was lost or corrupted. Capture any gaps or
 issues discovered, then update your architecture and runbooks promptly.
 Backup and restore strategies must be part of all recovery strategies.
 Use this as a foundation for all the tiers. Each step should include a clear objective and a way to
 validate its effectiveness.
 Actions   Configuration   Validation
 Configure backup
 policies and
 retention
 - Configure backup schedules and retention
 periods for infrastructure and databases aligned
 with RPO requirements
 - Use   Azure Backup   for VMs, Azure Files, and
 Blob Storage
 - Store backups in Geo-Redundant Backup Vault
 in secondary region
 - Test backup policy
 execution
 - Verify backup completion
 and integrity
 - Validate retention policy
 enforcement
 Implement cost-
 effective storage
 tiers
 - Use Archive or Cool storage tiers for
 infrequently accessed data
 - Apply backup tiering policies to transition older
 backups to lower-cost options
 * Configure compression and deduplication to
 minimize storage costs
 - Review storage cost
 optimization reports
 - Verify tiering policy
 execution
 - Test data retrieval from
 different storage tiers
 Document restore
 procedures
 - Maintain runbooks with detailed recovery steps
 - Define target environments for restoration
 - Include contact lists for approvals and
 escalations
 - Test restore procedure
 documentation accuracy
 - Verify contact information
 currency
 Recovery strategy for backup and restore
 Suggested actions
 ﾉ   Expand table
Actions   Configuration   Validation
 - Test escalation paths and
 approval workflows
 Monitor backup
 costs and
 compliance
 - Set budget thresholds for backup-related
 resources
 - Apply backup-specific tags to enable proper
 tracking
 - Configure retention policies to meet regulatory
 compliance requirements
 - Review backup cost reports
 monthly
 - Verify budget threshold
 effectiveness
 - Audit compliance with
 retention policies
 Maintain and audit
 backup systems
 * Perform quarterly audits of backup
 requirements
 - Retire obsolete systems and adjust policies
 - Review and update RPO/RTO requirements
 based on business and technology changes
 * Verify audit findings are
 addressed
 - Confirm retired systems are
 properly decommissioned
 - Validate RPO/RTO
 requirement changes are
 feasible
 Active-passive cold standby deployments keep the secondary region's compute resources
 stopped until needed. This approach is ideal for Tier 2 or Tier 3 workloads, where RTOs can
 tolerate longer delays but recovery must still be reliable and repeatable.
 The primary region handles all production traffic while the secondary region maintains
 infrastructure readiness with minimal running resources, requiring manual activation during
 disaster scenarios.
 Build on   recovery strategies for backup and restore   and cover these points. Extend it as
 necessary.
 Actions   Configuration   Validation
 Set up primary and
 secondary regions
 - Deploy full-scale workload in primary
 region
 - Duplicate network topology, policies, and
 configurations from primary
 - Ensure RBAC, security baselines,
 monitoring agents, and policies are
 consistent
 - Verify secondary region
 infrastructure readiness
 - Test policy consistency
 across regions
 - Validate network
 connectivity and routing
 Recovery strategy for active-passive (cold standby)
 Suggested actions
 ﾉ   Expand table
Actions   Configuration   Validation
 - Deploy infrastructure as code with
 compute resources stopped
 Set up cross-region data
 replication
 - Enable built-in replication for Azure SQL
 Database, PostgreSQL, MySQL, Cosmos DB
 - Enable GZRS or RA-GZRS for paired-
 region storage replication
 - Configure object replication for Blob
 Storage in non-paired regions
 - Set up multi-region read/write with
 configurable consistency levels for   Azure
 Cosmos DB
 - Configure replication lag monitoring and
 data consistency validation processes
 - Test data synchronization
 lag against RPO targets
 - Verify replication health
 and latency metrics
 - Validate data consistency
 between regions
 - Validate data integrity
 during failover scenarios
 Secure DR environment
 and maintain compliance
 - Replicate data residency requirements in
 all regions
 - Maintain identity and access parity
 between regions
 - Test for audit trail continuity during and
 after failover
 - Audit security
 configurations across regions
 - Test identity failover
 scenarios
 - Verify compliance during
 DR events
 - Validate audit log
 continuity
 Automate provisioning
 and prepare operations
 - Define IaC templates for automated
 resource provisioning environment as
 needed
 - Include service configurations, scaling
 parameters, and dependencies
 - Pre-define scale targets to meet full load
 when activated
 - For IaC: Bicep, Terraform, ARM templates
 - Deployment automation: CI/CD pipelines
 for both regions
 - Runbooks: Automated and manual steps
 for invoking DR procedures
 - Test automated
 provisioning procedures
 - Verify compute startup
 times meet RTO targets
 - Validate service
 dependency activation
 sequences
 - Test IaC deployment
 consistency across regions
 - Validate runbook execution
 and timing
 Monitor readiness and
 health
 - Set alerts on replication health and
 latency metrics
 - Monitor secondary region infrastructure
 status
 - Track activation readiness across all
 components
 - Implement health checks for replication
 status
 - Configure alerts for auto-scale events and
 traffic routing
 - Test monitoring and
 alerting systems
 - Verify infrastructure health
 checks
 - Validate readiness
 indicators accuracy
 - Validate observability
 coverage
Actions   Configuration   Validation
 - Ensure observability tools cover both
 regions
 Configure load balancer
 with manual failover
 -   Azure Front Door   or   Traffic Manager   with
 priority-based routing
 - Route all production traffic to primary
 region under normal conditions
 - Manually trigger traffic redirection upon
 failover
 - Test traffic failover
 scenarios
 - Verify routing priority
 configurations
 - Validate DNS propagation
 and cutover times
 Define manual failover
 runbook and criteria
 - Establish clear failover triggers and
 activation criteria
 - Document manual activation steps
 including compute startup and DNS
 updates
 - Include rollback procedures for failed or
 temporary activations
 - Test failover runbook
 execution
 - Verify manual activation
 procedures
 - Validate rollback processes
 and timing
 Test restore processes
 regularly
 - Schedule periodic restore drills to validate
 backup integrity
 - Include restoration to staging
 environments
 - Log time taken and compare against RTO
 targets
 - Execute quarterly restore
 drills
 - Verify data consistency
 post-restore
 - Document performance
 against RTO targets
 Active-passive warm standby deployments balance cost and resilience by maintaining a
 minimally provisioned secondary environment that can scale quickly during failure events. This
 approach reduces downtime while avoiding the full cost of always-on redundancy across
 regions.
 The primary region handles all production traffic under normal conditions, while the secondary
 region runs with minimal resources and scales up only when activated for disaster recovery.
 Build on   recovery strategies for active-passive (cold standby)   and cover these points. Extend it
 as necessary.
 Recovery strategy for active-passive (warm
 standby)
 Suggested actions
 ﾉ   Expand table
Actions   Configuration   Validation
 Configure secondary
 region at partial scale
 - Deploy minimal viable compute
 footprint in secondary region
 - Verify secondary region
 infrastructure readiness
 Enable auto-scaling in
 secondary region
 - Configure auto-scale rules to increase
 compute resources post-failover
 - Set appropriate scaling thresholds and
 limits
 - Define startup sequences for dependent
 services
 - Test scaling behavior during
 failover drills
 - Verify resource availability
 during scale-up
 Configure automated
 failover procedures
 - Enable auto-failover where supported
 - Document manual failover procedures
 for other services
 - Create orchestrated failover runbooks
 with step-by-step processes
 - Test automated failover
 mechanisms
 - Validate manual failover
 procedures
 - Verify runbook execution
 timing and accuracy
 Configure load balancer
 with auto failover
 -   Azure Front Door   or   Traffic Manager
 with automatic failover enabled
 - Configure health checks for automatic
 traffic redirection
 - Test traffic failover scenarios
 - Verify routing priority
 configurations
 Active-active deployments maximize service availability by running multiple workload instances
 across regions, with each instance actively handling production traffic. This design eliminates
 downtime and enables instant failover but it also demands precise planning to manage
 consistency, routing, and cost across distributed systems.
 Choose one of two deployment approaches:
 Active-active (at capacity) : Mirrored deployment stamps in two or more regions, where
 each region handles a share of the production load and can scale up to absorb full load
 during regional failure.
 Active-active (overprovisioned) : Mirrored deployment stamps in two or more regions,
 Each region is at full scale at all times to independently handle 100% of traffic.
 Recovery strategy for active-active deployments
 > [!NOTE]
 In active-active scenarios, when a failure occurs, user experience may remain unaffected as
 the load shifts to the remaining instances. However, disaster recovery efforts are still
 necessary to restore the failed instance.
Build on the   recovery strategies for active-passive (warm standby) . Extend it as necessary.
 Actions   Configuration   Validation
 Configure secondary
 region at full capacity
 - Deploy secondary region at full-scale
 capacity, at par with primary
 - Validate secondary region is
 able to   instantly   support full
 load when primary fails
 Configure load balancer to
 distribute traffic across
 active instances
 -   Azure Front Door   or   Traffic Manager
 with latency-based or weighted
 routing
 - Health probes configured per
 endpoint
 - Automatic rerouting of traffic upon
 failure detection
 - Test failover scenarios across
 regions
 - Verify health probe accuracy
 and response times
 - Validate traffic routing during
 simulated outages
 Configure load distribution
 behavior
 - Document load threshold each
 region handles during normal
 operation
 - Expected performance and scale-up
 behavior if peer region fails
 - Define system behavior under single-
 region failure, partial service
 disruption, network partitioning
 - Test regional failure scenarios
 under load
 - Verify performance
 degradation limits
 - Test network partition handling
 RE:09 Architecture strategies for designing a disaster recovery strategy
 RE:05 Architecture strategies for designing for redundancy
 Suggested actions
 ﾉ   Expand table
 Next steps
Recommendations for developing
 background jobs
 Article   •   02/28/2025
 This guide describes the recommendations for developing background jobs.
 Background jobs run automatically without the need for user interaction. Many
 applications require background jobs that run independent of the UI.
 Some examples of background jobs include batch jobs, intensive processing tasks, and
 long-running processes, such as workflows. The application starts the job and processes
 interactive requests from users. For example, if an application needs to generate
 thumbnails of images that users upload, a background job can be performed to
 generate the thumbnail and save it to storage. The user doesn't have to wait for the
 process to complete. As another example, a customer places an order, which initiates a
 background workflow that processes the order. The customer continues to browse the
 web app while the background job runs. After the background job finishes, it updates
 the stored order data and sends an email to the customer to confirm the order.
 Background jobs help minimize the load on the application UI, which improves
 availability and reduces interactive response time.
 To choose which task to designate as a background job, consider whether the task runs
 without user interaction and whether the UI needs to wait for the task to complete.
 Tasks that require the user or the UI to wait while they run are typically not appropriate
 background jobs.
 Some examples of background jobs are:
 CPU-intensive jobs, such as mathematical calculations or structural model analysis.
 I/O-intensive jobs, such as running a series of storage transactions or indexing
 files.
 Batch jobs, such as nightly data updates or scheduled processing.
 Long-running workflows, such as order fulfillment or provisioning services and
 systems.
 Evaluate the need for background jobs
Sensitive-data processing that transfers the task to a more secure location for
 processing. For example, you might not want to process sensitive data within a
 web app. Instead, you might use a pattern such as the   Gatekeeper pattern   to
 transfer the data to an isolated background process that has access to protected
 storage.
 Initiate background jobs with:
 Event-driven triggers : An event, typically a user action or a step in a workflow,
 triggers the task.
 Schedule-driven triggers : A schedule that's based on a timer invokes the task. The
 job can be scheduled on a recurring basis or for a single run.
 An action triggers an event-driven invocation that starts the background task. Examples
 of event-driven triggers include:
 The UI or a different job places a message in a queue, as described in the   Web-
 Queue-Worker architectural style . The message contains data about a previously
 performed action, such as a customer that placed an order. The background job
 monitors this queue and detects the arrival of a new message. It reads the
 message and uses the message's data as the input for the background job. This
 pattern is called   asynchronous message-based communication .
 The UI or a different job saves or updates a value that's in storage. The background
 job monitors the storage and detects changes. It reads the data and uses it as the
 input for the background job.
 The UI or a different job makes a request to an endpoint, such as an HTTPS URI or
 an API that's exposed as a web service. As part of the request, the UI or job
 transfers the data that the background task requires. The endpoint or web service
 invokes the background task, which uses the data as its input.
 Other examples of tasks that are suited to event-driven invocation include image
 processing, workflows, sending information to remote services, sending email messages,
 and provisioning new users in multitenant applications.
 Choose the right triggers
 Event-driven triggers
 Schedule-driven triggers
A timer triggers a schedule-driven invocation that starts the background task. Examples
 of schedule-driven triggers include:
 A timer that runs locally within the application or as part of the application's
 operating system regularly invokes a background task.
 A timer that runs in a different application, such as Azure Logic Apps, regularly
 sends a request to an API or web service. The API or web service invokes the
 background task.
 A separate process or application starts a timer that invokes the background task
 after a time delay or at a specific time.
 Other examples of tasks that are suited to schedule-driven invocation include batch-
 processing routines (such as updating related products lists for customers based on
 their recent behavior), routine data-processing tasks (such as updating indexes or
 generating accumulated results), data analysis for daily reports, data retention cleanup,
 and data consistency checks.
 If you use a schedule-driven task that must run as a single instance, review the following
 considerations:
 If the compute instance that runs the scheduler, such as a virtual machine (VM)
 that uses Windows scheduled tasks, is scaled, then you are running multiple
 instances of the scheduler. Multiple instances of the scheduler can start multiple
 instances of the task. For more information, see   What does idempotent mean in
 software systems?
 If tasks run longer than the period between the scheduler events, the scheduler
 might start another instance of the task while the previous task runs.
 Background jobs run asynchronously in a separate process, or even in a separate
 location, from the UI or the process that invoked the background job. Ideally,
 background jobs are   fire and forget   operations. Their runtime progress doesn't have an
 effect on the UI or the calling process, which means that the calling process doesn't wait
 for the tasks to complete. The UI and the calling process can't detect when the task
 ends.
 If you require a background task to communicate with the calling task to indicate
 progress or completion, you must implement a mechanism. Some examples are to:
 Return data to the workload
Write a status indicator value to storage that's accessible to the UI or the caller
 task, which can monitor or check this value. Other data that the background task
 returns to the caller can be placed in the same storage.
 Establish a reply queue that the UI or caller monitors. The background task can
 send messages to the queue that indicate the status. Data that the background
 task returns to the caller can be placed in the messages. For Azure Service Bus, use
 the   ReplyTo   and   CorrelationId   properties to implement this capability.
 Expose an API or endpoint from the background task that the UI or caller can
 access to obtain status information. The response can include the data that the
 background task returns to the caller.
 Configure the background task to call back to the UI or caller via an API to indicate
 the status at predefined points or on completion. You can use events raised locally
 or a publish-and-subscribe mechanism. The request or the event payload can
 include the data that the background task returns to the caller.
 If you include background jobs in an existing compute instance, consider how these
 changes affect the quality attributes of the compute instance and the background job.
 Consider these factors to decide whether to colocate the tasks with the existing
 compute instance or separate them into a different compute instance:
 Availability : Background tasks might not need the same level of availability as
 other parts of the application, in particular the UI and parts that directly involve
 user interaction. Background tasks might have a higher tolerance for latency,
 retried connection failures, and other factors that affect availability because the
 operations can be queued. However, there must be sufficient capacity to prevent
 backed up requests that can block queues and affect the entire application.
 Scalability : Background tasks likely have different scalability requirements
 compared to the UI and the interactive parts of the application. You might need to
 scale the UI to meet peaks in demand. Outstanding background tasks can run
 during less busy times and with fewer compute instances.
 Resiliency : If a compute instance that hosts only background tasks fails, it might
 not fatally affect the entire application. The requests for these tasks can be queued
 or postponed until the task is available. If the compute instance or tasks can restart
 within an appropriate interval, it might not affect the application users.
 Partition background jobs
Security : Background tasks might have different security requirements or
 restrictions compared to the UI or other parts of the application. Use a separate
 compute instance to specify a different security environment for the tasks. To
 maximize security and separation, you can also use patterns such as Gatekeeper to
 isolate the background compute instances from the UI.
 Performance : Choose the type of compute instance for background tasks that
 specifically matches the task's performance requirements. You might use a less
 expensive compute option if the tasks don't require the same processing
 capabilities as the UI. Or you might use a larger instance if the tasks require more
 capacity and resources.
 Manageability : Background tasks might have a different development and
 deployment rhythm compared to the main application code or the UI. To simplify
 updates and versioning, deploy background tasks to a separate compute instance.
 Cost : If you add compute instances to run background tasks, hosting costs
 increase. Carefully consider the tradeoff between more capacity and extra costs.
 For more information, see   Leader Election pattern   and   Competing Consumers pattern .
 If you have multiple instances of a background job, they might compete for access to
 resources and services, such as databases and storage. This concurrent access can result
 in resource contention, which might cause service availability conflicts and harm the
 integrity of the data that's in storage. Resolve resource contention by using a
 pessimistic-locking approach. This approach prevents competing instances of a task
 from concurrently accessing a service or corrupting data.
 Another approach to resolve conflicts is to define background tasks as a singleton, so
 that only one instance runs. However, this approach eliminates the reliability and
 performance benefits that a multiple-instance configuration provides. This disadvantage
 is especially true if the UI supplies enough work to keep more than one background task
 busy.
 Ensure that the background task can automatically restart and that it has sufficient
 capacity to handle peaks in demand. Allocate a compute instance with sufficient
 resources, implement a queueing mechanism that stores requests to run when demand
 decreases, or use a combination of these techniques.
 Prevent resource conflict
 Orchestrate multiple tasks
Background tasks can be complex and require multiple tasks to run. In these scenarios,
 it's common to divide the task into smaller discrete steps or subtasks that multiple
 consumers can run. Multistep jobs are more efficient and more flexible because
 individual steps are often reusable in multiple jobs. It's also easy to add, remove, or
 modify the order of the steps.
 It can be a challenge to coordinate multiple tasks and steps, but there are three
 common patterns to guide your solution:
 Decompose a task into multiple reusable steps . An application might be required
 to perform various tasks of different complexity on the information that it
 processes. A straightforward but inflexible approach to implementing such an
 application is to perform this processing as a monolithic module. But this approach
 is likely to reduce the opportunities for refactoring the code, optimizing it, or
 reusing it if the application requires parts of the same processing elsewhere. For
 more information, see the   Pipes and Filters pattern .
 Manage the orchestration of the steps for a task . An application might perform
 tasks that comprise many steps, some of which might invoke remote services or
 access remote resources. Sometimes the individual steps are independent of each
 other, but they're orchestrated by the application logic that implements the task.
 For more information, see   Scheduler Agent Supervisor pattern .
 Manage the recovery for task steps that fail . If one or more of the steps fail, an
 application might need to undo the work that a series of steps performs, which
 together defines an eventually consistent operation. For more information, see
 Compensating Transaction pattern .
 Create resilient background tasks to provide reliable services for the application. When
 you plan and design background tasks, consider the following points:
 Background tasks need to gracefully handle restarts without corrupting data or
 introducing inconsistency into the application. For long-running or multistep tasks,
 consider using   checkpoints . Use checkpoints to save the state of jobs in persistent
 storage or as messages in a queue. For example, you can store state information in
 a message that's in a queue and incrementally update this state information with
 the task progress. The task can be processed from the last known checkpoint
 instead of restarting from the beginning.
 Make jobs resilient
For Service Bus queues, use message sessions for this purpose. With message
 sessions, save and retrieve the application processing state by using the   SetState
 and   GetState   methods. For more information about designing reliable multistep
 processes and workflows, see   Scheduler Agent Supervisor pattern .
 When you use queues to communicate with background tasks, the queues can act
 as a buffer to store requests that are sent to the tasks while the application is
 under higher than usual load. The tasks can catch up with the UI during less busy
 periods, and restarts don't block the UI. For more information, see   Queue-Based
 Load Leveling pattern . If some tasks are more important than others, consider
 implementing the   Priority Queue pattern   to ensure that these tasks run first.
 Configure background tasks that are initiated by messages or that process messages to
 handle inconsistencies, such as messages that arrive out of order, messages that
 repeatedly cause an error ( poison messages ), and messages that are delivered more than
 once. Consider the following recommendations:
 Sometimes you need messages to be processed in a specific order, like messages
 that change data based on the existing data value, for example adding a value to
 an existing value. Messages don't always arrive in the order that they were sent.
 Also, different instances of a background task might process messages in a
 different order due to varying loads on each instance.
 For messages that must be processed in a specific order, include a sequence
 number, key, or another indicator that background tasks can use to process
 messages in the correct order. For Service Bus, use message sessions to guarantee
 the correct order of delivery. It's more efficient to design the process so that the
 message order isn't important. For more information, see   message sequencing and
 timestamps .
 Typically, a background task peeks at messages in the queue, which temporarily
 hides them from other message consumers. After the task successfully processes
 the message, it deletes the message. If a background task fails when it processes a
 message, that message reappears in the queue after the peek timeout expires. A
 different instance of the task processes the message, or the next processing cycle
 of the original instance processes the message.
 If the message consistently causes an error in the consumer, it blocks the task, the
 queue, and eventually the application itself when the queue becomes full. It's vital
 to detect and remove poison messages from the queue. If you use Service Bus,
 Messages
automatically or manually move poison messages to an associated   dead letter
 queue .
 Queues are   at-least-once   delivery mechanisms, but they might deliver the same
 message more than once. If a background task fails after it processes a message
 but before it deletes it from the queue, the message is available for processing
 again.
 Background tasks should be idempotent, which means that when the task
 processes the same message more than once, it doesn't cause an error or
 inconsistency in the application's data. Some operations are naturally idempotent,
 for example if a stored value is set to a specific new value. However, some
 operations cause inconsistencies, for example if a value is added to an existing
 stored value without verifying that the stored value is still the same as when the
 message was originally sent. Configure Service Bus queues to automatically
 remove duplicated messages. For more information, see   Idempotent message
 processing .
 Some messaging systems, such as Azure Storage queues and Service Bus queues,
 support a dequeue count property that indicates how many times a message from
 the queue is read. This data is useful for handling repeated messages and poison
 messages. For more information, see   Asynchronous messaging primer   and
 Idempotency patterns   .
 Background tasks must offer sufficient performance to ensure that they don't block the
 application or delay operation when the system is under load. Typically, performance
 improves when you scale the compute instances that host the background tasks. When
 you plan and design background tasks, consider the following points related to
 scalability and performance:
 Azure Virtual Machines and the Web Apps feature of Azure App Service can host
 deployments. They support automatic scaling, both scaling out and scaling in. The
 automatic scaling is determined by the demand and load or a predefined schedule.
 Use automatic scaling to help ensure that the application has sufficient
 performance capabilities while minimizing runtime costs.
 Some background tasks have a different performance capability compared to
 other parts of an application, for example the UI or components, such as the data
 access layer. In that scenario, host the background tasks together in a separate
 compute service so the UI and background tasks can scale independently to
 Make jobs scalable
manage the load. If multiple background tasks have significantly different
 performance capabilities, divide them and scale each type independently. This
 technique might increase runtime costs.
 To prevent the loss of performance under load, you might also need to scale
 storage queues and other resources so a single point of the processing chain
 doesn't cause a bottleneck. Consider other limitations, such as the maximum
 throughput of storage and other services that the application and the background
 tasks rely on.
 Design background tasks for scaling. For example, background tasks must
 dynamically detect the number of utilized storage queues to monitor messages or
 send messages to the appropriate queue.
 By default, a WebJob scales with its associated Web Apps instance. However, if you
 want a WebJob to run as only a single instance, you can create a Settings.job file
 that contains the JSON data   { "is_singleton": true }   . This method forces Azure
 to only run one instance of the WebJob, even if there are multiple instances of the
 associated web app. This technique is useful for scheduled jobs that must run as
 only a single instance.
 Background jobs can create challenges for data synchronization and process
 coordination, especially if the background tasks depend on each other or on other
 data sources. For example, background jobs might handle data consistency
 problems, race conditions, deadlocks, or timeouts.
 Background jobs might affect the user experience if the results of the background
 tasks are presented to the user. For example, background jobs might require the
 user to wait for a notification, refresh the page, or manually check the status of the
 task. These behaviors can increase the complexity of the user interaction and
 negatively affect the user experience.
 Tradeoff : Background jobs introduce more components and dependencies to
 the system, which can increase the complexity and maintenance costs of the
 solution. For example, background jobs might require a separate queue service,
 worker service, monitoring service, and retry mechanism.
 The following sections describe the Azure services that you can use to host, run,
 configure, and manage background jobs.
 Azure facilitation
There are several Azure platform services that can host background tasks:
 Web Apps and WebJobs : Use the WebJobs feature of App Service to run custom
 jobs that are based on different scripts or programs that you can run in a web app.
 Azure Functions : Use function apps for background jobs that don't run for a long
 time. You can also use function apps if you host your workload on an underutilized
 App Service plan.
 Azure Logic Apps : Use logic apps for background jobs that require orchestration
 across multiple services and systems.
 Virtual Machines : If you have a Windows service or want to use Windows Task
 Scheduler, host your background tasks in a dedicated VM.
 Azure Batch : Batch is a platform service that you can use to schedule compute-
 intensive work to run on a managed collection of VMs. It can automatically scale
 compute resources.
 Azure Kubernetes Service (AKS) : AKS provides a managed hosting environment for
 Kubernetes on Azure.
 Azure Container Apps : With Container Apps, you can build serverless microservices
 that are based on containers.
 The following sections provide considerations for each of these options to help you
 choose the best option for you.
 You can use the WebJobs feature to run custom jobs as background jobs in a web app.
 A WebJob runs as a continuous process in the context of your web app. A WebJob can
 also run in response to a trigger event from Logic Apps or external factors, such as
 changes to storage blobs or message queues. WebJobs can be started and stopped on
 demand, and shut down gracefully. If a continuously running WebJob fails, it's
 automatically restarted. You can configure retry and error actions.
 When you configure a WebJob:
 If you want the job to respond to an event-driven trigger, configure it to   Run
 continuously . The script or program is stored in the folder that's named
 site/wwwroot/app_data/jobs/continuous.
 Host environments
 Web Apps and WebJobs
If you want the job to respond to a schedule-driven trigger, configure it to   Run on
 a schedule . The script or program is stored in the folder named
 site/wwwroot/app_data/jobs/triggered.
 If you choose the   Run on demand   option when you configure a job, it runs the
 same code as the   Run on a schedule   option when you start the job.
 A WebJob runs in the sandbox of the web app. It has access to environment variables
 and it can share information, such as connection strings, with the web app. The WebJob
 has access to the unique identifier of the machine that runs the WebJob. The connection
 string named   AzureWebJobsStorage   provides access to Storage queues, blobs, and tables
 for application data. It also provides access to Service Bus for messaging and
 communication. The connection string named   AzureWebJobsDashboard   provides access to
 the WebJob action log files.
 WebJobs have the following characteristics:
 Security : The deployment credentials of the web app provide protection for
 WebJobs.
 Supported file types : Define WebJobs by using command scripts (.cmd), batch files
 (.bat), PowerShell scripts (.ps1), Bash shell scripts (.sh), PHP scripts (.php), Python
 scripts (.py), JavaScript code (.js), and executable programs (.exe and .jar).
 Deployment : You can deploy scripts and executables by using the   Azure portal ,
 Visual Studio , or the   WebJobs SDK , or you can copy them directly to the following
 locations:
 For triggered deployment: site/wwwroot/app_data/jobs/triggered/<job name>
 For continuous deployment: site/wwwroot/app_data/jobs/continuous/<job
 name>
 Log files :   Console.Out   is treated, or marked, as   INFO   .   Console.Error   is treated as
 ERROR   . Use the portal to access monitoring and diagnostics information. Download
 log files directly from the website. Log files are saved in the following locations:
 For triggered deployment: Vfs/data/jobs/triggered/<job name>
 For continuous deployment: Vfs/data/jobs/continuous/<job name>
 Configuration : Configure WebJobs by using the portal, the REST API, and
 PowerShell. Use a configuration file named settings.job, which is in the same root
 directory as the WebJob script, to provide configuration information for a WebJob.
 For example:
{ "stopping_wait_time": 60 }
 { "is_singleton": true }
 By default, WebJobs scale with the web app. To configure WebJobs to run on a
 single instance, set the   is_singleton   configuration property to   true   . Single
 instance WebJobs are useful for tasks that you don't want to scale or run as
 simultaneous multiple instances, such as reindexing or data analysis.
 To minimize the effect of WebJobs on the performance of the web app, create an
 empty web app instance in a new App Service plan to host long-running or
 resource-intensive WebJobs.
 Azure Functions is serverless and is most suitable for event-driven triggers that run for a
 short period. You can also use Azure Functions to run scheduled jobs via timer triggers if
 you configure a function to run at specified times.
 Use Azure Durable Functions for orchestrating complex workflows and long-running
 processes. Durable Functions allow you to define stateful workflows in a serverless
 environment, which can be particularly useful for background jobs that require
 coordination and state management.
 If you expect the background task to run for a short duration in response to an event,
 consider running the task in the consumption plan. You can configure the runtime to a
 maximum time. A function that runs for longer costs more. CPU-intensive jobs that
 consume more memory can be more expensive. If you use additional triggers for
 services as part of your task, they're billed separately.
 The premium plan is suitable if you have several tasks that are short but they run
 continuously. This plan is more expensive because it needs more memory and CPU. As a
 benefit, you can use other features, such as virtual network integration.
 The dedicated plan is suitable for background jobs if your workload already runs on the
 dedicated plan. If you have underutilized VMs, you can run the dedicated plan on the
 same VM and share compute costs.
 Web Apps and WebJobs considerations
 Azure Functions
 Azure Functions considerations
For more information, see:
 Azure Functions hosting options
 Timer trigger for Azure Functions
 Azure Logic Apps provide a powerful platform for automating workflows and integrating
 various services. They are particularly well-suited for hosting background jobs that
 require orchestration across multiple services and systems.
 Azure Logic Apps has a visual designer for creating workflows, a vast library of
 connectors for integrating various services, event-driven triggers, stateful workflows for
 complex coordination, and built-in error handling and retries to ensure resilience and
 recovery from transient failures.
 Logic Apps works best in scenarios that don't require low latency for a response, such as
 asynchronous or semi long-running API calls. If low latency is required, for example in a
 call that blocks a user interface, use a different technology like Azure Functions or a web
 API deployed to Azure App Service.
 Azure Logic Apps follow a pay-as-you-go pricing model, where you are charged based
 on the number of actions executed and the connectors used. Optimize costs by
 designing efficient workflows and minimizing the number of actions and connectors
 used in your Logic Apps.
 Logic Apps automatically scale based on the number of incoming requests and the
 complexity of the workflows. However, be aware of the throttling limits and quotas for
 Logic Apps, especially if your background jobs involve high-frequency triggers or large
 volumes of data.
 For more information, see:
 Logic App Connectors
 Limits and configuration reference for Azure Logic Apps
 You can implement background tasks so that they're not deployed to Web Apps. For
 example, you can implement tasks by using Windows services, third-party utilities, or
 executable programs. You can also use programs that are written for a runtime
 Azure Logic Apps
 Azure Logic Apps considerations
 Virtual Machines
environment that's different than the environment that hosts the application. For
 example, you might use a Unix or Linux program that you want to run from a Windows
 or .NET application. Choose from several operating systems for an Azure VM, and run
 your service or executable on that VM.
 For more information, see:
 Choose an Azure compute service
 Sizes for VMs in Azure
 Virtual Machines Marketplace
 To initiate the background task in a separate VM, you can:
 Send a request to an endpoint that the task exposes to run the task on demand
 directly from your application. The request transfers data that the task requires.
 The endpoint invokes the task.
 Use a scheduler or timer from your chosen operating system to configure the task
 to run on a schedule. For example, on Windows, you can use Windows Task
 Scheduler to run scripts and tasks. If you have SQL Server installed on the VM, use
 SQL Server Agent to run scripts and tasks.
 Use Logic Apps to initiate the task by adding a message to a queue that the task
 monitors or by sending a request to an API that the task exposes.
 For more information about how you can initiate background tasks, see the previous
 Triggers   section.
 Consider the following points when you deploy background tasks in an Azure VM:
 Host background tasks in a separate Azure VM to provide flexibility and precise
 control over initiation, deployment, scheduling, and resource allocation. However,
 runtime costs increase if you deploy a VM solely for background tasks.
 There's no facility to monitor the tasks in the portal and no automated restart
 capability for failed tasks. But you can use the   Azure Resource Manager cmdlets
 to monitor the status of the VM and manage it. There are no facilities to control
 processes and threads in compute nodes. Typically, if you use a VM, you have to
 implement a mechanism that collects data from instrumentation in the task, and
 also from the operating system in the VM. You can use the   System Center
 Management Pack for Azure   for this purpose.
 Virtual Machines considerations
Consider creating monitoring probes that are exposed through HTTP endpoints.
 You can configure the code for these probes to perform health checks and collect
 operational information and statistics. You can also use the probes to collate error
 information and return it to a management application.
 For more information, see:
 Health Endpoint Monitoring pattern
 Virtual Machines
 Virtual Machines FAQ
 Consider   Batch   if you need to run large, parallel high-performance computing (HPC)
 workloads across tens, hundreds, or thousands of VMs.
 Use Batch to prepare the VMs, assign tasks to the VMs, run the tasks, monitor the
 progress, and automatically scale out the VMs in response to the workload. Batch also
 provides job scheduling and supports Linux and Windows VMs.
 Batch is suitable for intrinsically parallel workloads. You can use Batch to perform parallel
 calculations with a reduce step at the end, or run   Message Passing Interface (MPI)
 applications   for parallel tasks that require message passing between nodes.
 A Batch job runs on a pool of nodes, or VMs. You can allocate a pool only when needed
 and then delete it after the job finishes. This approach maximizes utilization because
 nodes aren't idle, but the job must wait for you to allocate nodes. Alternatively, you can
 create a pool in advance. This approach minimizes the time that it takes for a job to start
 but can result in nodes that sit idle.
 For more information, see:
 Nodes and pools in Batch
 What is Batch?
 Jobs and tasks in Batch
 HPC on Azure
 Batch service workflow and resources
 Azure Batch
 Batch considerations
 Azure Kubernetes Service
Use AKS to manage your hosted Kubernetes environment so you can easily deploy and
 manage containerized applications.
 Containers are useful for running background jobs. Some of the benefits include:
 Containers support high-density hosting. You can isolate a background task in a
 container, while placing multiple containers in each VM.
 Use the container orchestrator to perform internal load balancing, configure the
 internal network, and perform other configuration tasks.
 You can start and stop containers as needed.
 With Azure Container Registry, you can register your containers inside Azure
 boundaries to provide security, privacy, and proximity benefits.
 AKS requires an understanding of how to use a container orchestrator.
 For more information, see:
 Overview of containers in Azure
 Introduction to container registries in Azure
 With Container Apps, you can build serverless microservices that are based on
 containers. Container Apps:
 Is optimized for running general purpose containers, especially applications that
 span many microservices that are deployed in containers.
 Is powered by Kubernetes and open-source technologies, like   Dapr   ,   Kubernetes
 Event-driven Autoscaling (KEDA)   , and   Envoy   .
 Supports Kubernetes-style apps and microservices with features like   service
 discovery   and   traffic splitting .
 Enables event-driven application architectures by supporting scaling that's based
 on traffic and pulling from event sources like   queues , including scale to zero.
 Supports long-running processes and can run   background tasks .
 AKS considerations
 Azure Container Apps
Feedback
 Was this page helpful?
 Container Apps doesn't provide direct access to the underlying Kubernetes APIs. If you
 require access to the Kubernetes APIs and control plane, use   AKS . If you want to build
 Kubernetes-style applications and you don't require direct access to the native
 Kubernetes APIs and cluster management, use Container Apps for a fully managed
 experience. Container Apps is best suited for building container microservices.
 For more information, see:
 Container Apps overview
 Quickstart: Deploy your first container app
 Compensating Transaction pattern
 Competing Consumers pattern
 Leader Election pattern
 Pipes and Filters pattern
 Priority Queue pattern
 Queue-Based Load Leveling pattern
 Scheduler Agent Supervisor pattern
 Refer to the complete set of recommendations.
 Container Apps considerations
 Related links
 Reliability checklist
 Reliability checklist
    Yes      No
Design a data partitioning strategy
 This guide describes the recommendations for designing a data partitioning strategy for the
 database and data storage technology that you deploy. This strategy helps you improve the
 reliability of your data estate.
 Before you start designing your data partitioning strategy, familiarize yourself with these key
 terms.
 Term   Definition
 Bounded context   A distinct business area or domain that defines clear boundaries for data and
 functionality, often the basis for functional partitioning decisions.
 Cross-partition
 operation
 A query or transaction that accesses data across multiple partitions. These operations
 typically have higher latency and complexity than single-partition operations.
 Eventual
 consistency
 A consistency model where data updates propagate across partitions over time. The
 system guarantees that all replicas eventually converge to the same state.
 Functional
 partitioning
 A strategy that aggregates and stores data according to how each bounded context
 or business domain uses it.
 Horizontal
 partitioning
 A strategy that divides data into multiple stores that have identical schemas. Each
 partition, also known as a   shard , contains a subset of rows based on partition key
 values.
 Hot partition   A partition that experiences disproportionately high access rates or load compared
 to other partitions. Can cause performance bottlenecks and availability problems.
 Partitioning   The process of physically dividing data into separate data stores. In this context, it
 differs from SQL Server table partitioning.
 Rebalancing   The process of redistributing data across partitions to maintain even load
 distribution, optimize performance, and prevent hot partitions.
 Replica   A copy of a partition maintained in a separate location or server. Provides
 redundancy for availability and can improve read performance through load
 distribution.
 Shard   A horizontal partition that contains a subset of data rows from a larger dataset. Each
 shard has the same schema but different data.
 Shard key   The data attribute or combination of attributes that determines which shard contains
 a particular data item. Critical for achieving even data distribution. Also known as a
 Terminology
 ﾉ   Expand table
Term   Definition
 partition key .
 Vertical
 partitioning
 A strategy that divides data by columns or fields rather than rows. Different subsets
 of fields are stored in separate partitions based on access patterns.
 In many large-scale solutions,   partitions   are used to divide data so that it can be managed and
 accessed separately. Partitioning data improves scalability, reduces contention, and optimizes
 performance. Implement data partitioning to divide data by usage pattern. For example, you
 can archive older data in inexpensive data storage. Choose your partitioning strategy carefully
 to maximize the benefits and minimize adverse effects.
 You can partition data to:
 Improve scalability.   When you scale up a single database system, the database eventually
 reaches a physical hardware limit. If you divide data across multiple partitions, with each
 partition hosted on a separate server, you can scale out the system almost indefinitely.
 Improve performance.   In each partition, data access operations are performed over a
 smaller volume of data compared to data that isn't partitioned. Partition data to make
 your system more efficient. Operations that affect more than one partition can run in
 parallel.
 Improve security.   In some cases, you can separate sensitive and nonsensitive data into
 different partitions, and apply different security controls to the sensitive data.
 Provide operational flexibility.   You can partition data to fine-tune operations, maximize
 administrative efficiency, and minimize cost. For example, you can define strategies for
 management, monitoring, backup and restore, and other administrative tasks based on
 the importance of the data in each partition.
 Match the data store to the pattern of use.   You can deploy each partition on a different
 type of data store based on the cost and the built-in features that the data store offers.
 For example, you can store large binary data in blob storage, and store structured data in
 a document database. For more information, see   Understand data store models .
 Improve availability.   To avoid a single point of failure, you can separate data across
 multiple servers. If one instance fails, only the data in that partition is unavailable.
 Operations continue in other partitions. This consideration is less relevant for managed
 platform as a service (PaaS) data stores because they have built-in redundancy.
 Benefits of data partitioning
There are three typical strategies for partitioning data:
 Horizontal partitioning   (often called   sharding ). In this strategy, each partition is a
 separate data store, but all partitions have the same schema. Each partition is known as a
 shard   and holds a subset of the data, such as a set of customer orders.
 Vertical partitioning.   In this strategy, each partition holds a subset of the fields for items
 in the data store. The fields are divided according to their pattern of use. For example,
 frequently accessed fields might be placed in one vertical partition and less frequently
 accessed fields in another.
 Functional partitioning.   In this strategy, data is aggregated according to how each
 bounded context in the system uses the data. For example, an e-commerce system might
 store invoice data in one partition and product inventory data in another.
 Consider combining these strategies when you design a partitioning scheme. For example, you
 might divide data into shards and then use vertical partitioning to further subdivide the data in
 each shard.
 The following image shows an example of horizontal partitioning, or sharding. This example
 divides product inventory data into shards that are based on the product key. Each shard holds
 the data for a contiguous range of shard keys (A-G and H-Z), organized alphabetically. When
 you perform sharding, it spreads the load over more computers, which reduces contention and
 improves performance.
 The most important factor is the sharding key that you choose. It can be difficult to change the
 key after the system is in operation. The key must ensure that data is partitioned to spread the
 Select the right partitioning strategy
 Horizontal partitioning (sharding)
 
workload as evenly as possible across the shards.
 The shards don't have to be the same size. It's more important to balance the number of
 requests. Some shards might be large, but each item in the shard has a low number of access
 operations. Other shards might be smaller, but each item in the shard is accessed more
 frequently. It's also important to ensure that a single shard doesn't exceed the scale limits, in
 terms of capacity and processing resources, of the data store.
 Avoid creating   hot   partitions that can affect performance and availability. For example, if you
 use the first letter of a customer's name, it can create an unbalanced distribution because some
 letters are more common than others. Instead, use a customer identifier hash to distribute data
 evenly across partitions.
 Choose a sharding key that minimizes the future need to split large shards, combine small
 shards into larger partitions, or change the schema. These operations are time-consuming and
 might require you to take one or more shards offline.
 If shards are replicated, you can keep some of the replicas online while others are split,
 merged, or reconfigured. However, the system might limit the operations that can be
 performed during the reconfiguration. For example, the data in the replicas might be marked
 as read-only to prevent data inconsistences.
 For more information, see   Sharding pattern .
 The most common use for vertical partitioning is to reduce the I/O and performance costs that
 are associated with fetching frequently accessed items. The following image shows an example
 of vertical partitioning. In this example, different properties of an item are stored in different
 partitions. One partition holds data that's accessed more frequently, including product name,
 description, and price. Another partition holds inventory data, including the stock count and
 the last ordered date.
 Vertical partitioning
In this example, the application regularly queries the product name, description, and price
 when it displays the product details to customers. The stock count and last ordered date are in
 a separate partition because these two items are commonly used together.
 See the following advantages of vertical partitioning:
 You can separate relatively slow-moving data (product name, description, and price) from
 more dynamic data (stock level and last ordered date). Slow-moving data is a good
 candidate for an application to cache in memory.
 You can store sensitive data in a separate partition with added security controls.
 Vertical partitioning can reduce the amount of concurrent access that's needed.
 Vertical partitioning operates at the entity level within a data store, partially normalizing an
 entity to break it down from a   wide   item to a set of   narrow   items. It's ideally suited for column-
 oriented data stores, such as HBase and Cassandra. If the data in a collection of columns is
 unlikely to change, consider using column stores in SQL Server.
 When a bounded context can be identified for each distinct business area in an application,
 functional partitioning can improve isolation and data access performance. Another common
 use for functional partitioning is to separate read-write data from read-only data. The following
 image shows an overview of functional partitioning that has inventory data separated from
 customer data.
 
 Functional partitioning
This partitioning strategy can help reduce data access contention across different parts of a
 system.
 It's vital to consider the size and workload for each partition. Balance them so that data is
 distributed to achieve maximum scalability. However, you must also partition the data so that it
 doesn't exceed the scaling limits of a single partition store.
 Follow these steps when you design partitions for scalability:
 1.   Analyze the application to understand the data access patterns, such as the size of the
 result set that each query returns, frequency of access, inherent latency, and server-side
 compute processing requirements. In many cases, a few major entities demand most of
 the processing resources.
 2.   Use this analysis to determine the current and future scalability targets, such as the data
 size and workload. Then distribute the data across the partitions to meet the scalability
 target. For horizontal partitioning, choose the right shard key to ensure even distribution.
 For more information, see   Sharding pattern .
 3.   Ensure that each partition has enough resources to handle the scalability requirements in
 terms of the data size and throughput. Depending on the data store, there might be a
 limit for each partition on the amount of storage space, processing power, or network
 bandwidth. If the requirements are likely to exceed these limits, you might need to refine
 
 Design partitions for scalability
your partitioning strategy or split data out further. You might need to combine two or
 more strategies.
 4.   Monitor the system to verify that data is distributed as expected and that the partitions
 can handle the load. Actual usage doesn't always match what an analysis predicts. You
 might have to rebalance the partitions or redesign some parts of the system to yield the
 required balance.
 Some cloud environments allocate resources based on infrastructure boundaries. Ensure that
 the limits of your selected boundary provide enough room for anticipated growth in data
 volume, data storage, processing power, and bandwidth.
 For example, if you use Azure Table Storage, there's a limit to the volume of requests that a
 single partition can handle in a particular period of time. For more information, see   Scalability
 and performance targets for standard storage accounts . A busy shard might require more
 resources than a single partition can handle. You might need to repartition the shard to spread
 the load. If the total size or throughput of these tables exceeds the capacity of a storage
 account, you might need to create more storage accounts and spread the tables across these
 accounts.
 You can boost query performance by using small datasets and running parallel queries. Each
 partition should contain a small proportion of the entire dataset. This reduction in volume can
 improve the performance of queries. However, partitioning isn't an alternative to appropriate
 database design and configuration. Ensure that you implement the necessary indexes.
 Follow these steps when you design partitions for query performance:
 1.   Examine the application requirements and performance.
 Use business requirements to determine the critical queries that must always
 perform quickly.
 Monitor the system to identify queries that perform slowly.
 Determine the queries that perform most frequently. Even if a single query has a
 minimal cost, cumulative resource consumption can be significant.
 2.   Partition the data that's causing slow performance.
 Limit the size of each partition so that the query response time is within target.
 If you use horizontal partitioning, design the shard key so that the application can
 easily select the appropriate partition. This specification prevents the query from
 Design partitions for query performance
scanning every partition.
 Consider the location of a partition. Try to keep data in partitions that are
 geographically close to the applications and users that access it.
 3.   If an entity has throughput and query performance requirements, use functional
 partitioning that's based on that entity. If this allocation still doesn't satisfy the
 requirements, you can add horizontal partitioning. A single partitioning strategy is usually
 adequate, but in some cases, it's more efficient to combine both strategies.
 4.   Run queries in parallel across partitions to improve performance.
 Partition data to improve the availability of applications. Partitioning ensures that the entire
 dataset doesn't have a single point of failure, and you can independently manage individual
 subsets of the dataset.
 Consider the following factors that affect availability:
 Determine the criticality of the data.   Identify the critical business data, such as transactions,
 and the less critical operational data, such as log files.
 Store critical data in highly available partitions, and create an appropriate backup plan.
 Establish separate management and monitoring procedures for different datasets.
 Place data that has the same level of criticality in the same partition so that it can be
 backed up at the same frequency. For example, you might need to back up partitions that
 hold transaction data more often than partitions that hold logging or trace information.
 Manage individual partitions.   Design partitions to support independent management and
 maintenance. This practice provides several advantages, for example:
 If a partition fails, it can be recovered independently without applications that access data
 in other partitions.
 Partitioning data by geographic area allows scheduled maintenance tasks to occur at off-
 peak hours for each location. Ensure that partitions aren't so large that they prevent
 planned maintenance from finishing during this period.
 Replicate critical data across partitions.   This strategy improves availability and performance
 but can also introduce consistency issues. It takes time to synchronize changes with every
 replica. During synchronization, different partitions contain different data values.
 Design partitions for availability
Partitioning adds complexity to the design and development of your system. Partition data as a
 fundamental part of your system design even if the system initially only contains a single
 partition. If you address partitioning as an afterthought, it's challenging because you already
 have a live system to maintain. You might:
 Have to modify data access logic.
 Have to migrate large quantities of existing data to distribute it across partitions.
 Run into challenges because users expect to continue using the system during the
 migration.
 In some cases, partitioning isn't important because the initial dataset is small and a single
 server can easily handle it. Some workloads can go without partitions, but many commercial
 systems need to expand as the number of users increase.
 Some small data stores also benefit from partitioning. For example, hundreds of concurrent
 clients might access a small data store. If you partition the data in this situation, it can help to
 reduce contention and improve throughput.
 Consider the following points when you design a data partitioning scheme:
 Minimize cross-partition data access operations.   Try to keep data for the most common
 database operations together in a partition to minimize cross-partition data access operations.
 It can be more time-consuming to query across partitions rather than querying within a single
 partition. But optimizing partitions for one set of queries might adversely affect other sets of
 queries. If you must query across partitions, minimize query time by running parallel queries
 and aggregating the results within the application. In some cases, you can't use this approach,
 for example if the result from one query is used in the next query.
 Replicate static reference data.   If queries use relatively static reference data, such as postal
 code tables or product lists, consider replicating this data in all the partitions to reduce
 separate lookup operations in different partitions. This approach can also reduce the likelihood
 of the reference data becoming a   hot   dataset with heavy traffic from across the entire system.
 There are extra costs associated with synchronizing changes to the reference data.
 Minimize cross-partition joins.   Where possible, minimize requirements for referential integrity
 across vertical and functional partitions. In these schemes, the application is responsible for
 maintaining referential integrity across partitions. Queries that join data across multiple
 partitions are inefficient because the application typically performs consecutive queries that are
 based on a key and then a foreign key. Instead, consider replicating or de-normalizing the
 Optimize application code to use partitions
relevant data. If cross-partition joins are necessary, run parallel queries over the partitions and
 join the data within the application.
 Embrace eventual consistency.   Evaluate whether strong consistency is a requirement. A
 common approach in distributed systems is to implement eventual consistency. The data in
 each partition is updated separately, and the application logic ensures that the updates finish
 successfully. The application logic also handles the inconsistencies that arise from querying
 data while an eventually consistent operation runs.
 Consider how queries locate the correct partition.   If a query must scan all partitions to locate
 the required data, it significantly affects performance, even when multiple parallel queries run.
 With vertical and functional partitioning, queries can specify the partition. On the other hand,
 horizontal partitioning can make locating an item difficult because every shard has the same
 schema. A typical solution is to maintain a map that's used to look up the shard location of
 items. Implement this map in the sharding logic of the application. It can also be maintained by
 the data store if the data store supports transparent sharding.
 Rebalance shards periodically.   With horizontal partitioning, rebalancing shards can help evenly
 distribute the data by size and workload. Rebalance shards to minimize hotspots, maximize
 query performance, and work around physical storage limitations. This task is complex and
 often requires a custom tool or process.
 Replicate partitions.   Replicate each partition to provide added protection against failure. If a
 single replica fails, queries are directed to a working copy.
 Extend scalability to a different level.   If you reach the physical limits of a partitioning strategy,
 you might need to extend the scalability to a different level. For example, if partitioning is at
 the database level, you might need to locate or replicate partitions in multiple databases. If
 partitioning is already at the database level, and there are physical limitations, you might need
 to locate or replicate partitions in multiple hosting accounts.
 Avoid transactions that access data in multiple partitions.   Some data stores implement
 transactional consistency and integrity for operations that modify data but only when the data
 is located in a single partition. If you need transactional support across multiple partitions,
 implement it as part of your application logic because most partitioning systems don't provide
 native support.
 All data stores require some operational management and monitoring activity. These tasks
 include loading data, backing up and restoring data, reorganizing data, and ensuring that the
 system performs correctly and efficiently.
 Consider the following factors that affect operational management:
Implement appropriate management and operational tasks when the data is
 partitioned.   These tasks might include backup and restore, archiving data, monitoring the
 system, and other administrative tasks. For example, it can be challenging to maintain
 logical consistency during backup and restore operations.
 Load data into multiple partitions, and add new data that comes from other sources.
 Some tools and utilities might not support sharded data operations, such as loading data
 into the correct partition.
 Archive and delete data regularly.   To prevent the excessive growth of partitions, archive
 and delete data every month. You might need to transform the data to match a different
 archive schema.
 Locate data integrity problems.   Consider running a periodic process to locate data
 integrity problems, such as data in one partition that references missing information in
 another. The process can either automatically attempt to fix these issues or generate a
 report for manual review.
 As a system matures, you might have to adjust the partitioning scheme. For example, individual
 partitions might start receiving a disproportionate volume of traffic and become hot, leading to
 excessive contention. Or you might have underestimated the volume of data in some
 partitions, which causes the partitions to approach capacity limits.
 Some data stores, such as Azure Cosmos DB, can automatically rebalance partitions. In other
 cases, you can rebalance partitions in two stages:
 1.   Determine a new partitioning strategy.
 Which partitions need to be split or combined?
 What's the new partition key?
 2.   Migrate data from the old partitioning scheme to the new set of partitions.
 You might need to make partitions unavailable while you relocate data, which is called   offline
 migration . Depending on the data store, you might migrate data between partitions while
 they're in use. This technique is called   online migration .
 Offline migration reduces the chance of contention occurring. To perform offline migration:
 Rebalance partitions
 Offline migration
1.   Mark the partition as offline. You can mark a partition as read-only so that applications
 can still read the data while you move it.
 2.   Split-merge and move the data to the new partitions.
 3.   Verify the data.
 4.   Bring the new partitions online.
 5.   Remove the old partition.
 Online migration is more complex but less disruptive compared to offline migration. The
 process is similar to offline migration, but you don't mark the original partition as offline.
 Depending on the granularity of the migration process, for example item by item versus shard
 by shard, the data access code in the client applications might have to read and write data
 that's in two locations, the original partition and the new partition.
 The following sections describe recommendations for partitioning data that's stored in Azure
 services.
 A single SQL database has a limit to the volume of data that it can contain. Throughput is
 constrained by architectural factors and the number of concurrent connections that it supports.
 Elastic pools   support horizontal scaling for a SQL database. Use elastic pools to partition your
 data into shards that are spread across multiple SQL databases. You can also add or remove
 shards as the volume of data grows and shrinks. Elastic pools can also help reduce contention
 by distributing the load across databases.
 Each shard is implemented as a SQL database. A shard can hold more than one dataset. Each
 dataset is called a   shardlet . Each database has metadata that describes the shardlets that it
 contains. A shardlet can be a single data item or a group of items that share the same shardlet
 key. For example, in a multitenant application, the shardlet key can be the tenant ID, and all
 data for a tenant can be in the same shardlet.
 Applications are responsible for associating a dataset with a shardlet key. A separate SQL
 database acts as a global shard map manager. This database has a list of all the shards and
 shardlets in the system. The application connects to the shard map manager database to
 Online migration
 Azure facilitation
 Partition in Azure SQL Database
obtain a copy of the shard map. It caches the shard map locally and uses the map to route data
 requests to the appropriate shard. This functionality is hidden behind a series of APIs that are
 contained in the   client library of the Elastic Database feature of SQL Database , which is
 available for Java and .NET.
 For more information about elastic pools, see   Scaling out with SQL Database .
 To reduce latency and improve availability, you can replicate the global shard map manager
 database. With the premium pricing tiers, you can configure active geo-replication to
 continuously copy data to databases in different regions.
 Alternatively, use   SQL Data Sync for SQL Database   or   Azure Data Factory   to replicate the shard
 map manager database across regions. This form of replication runs periodically and is more
 suitable if the shard map changes infrequently and doesn't require the premium tier.
 Elastic Database provides two schemes for mapping data to shardlets and storing them in
 shards:
 A   list shard map   associates a single key with a shardlet. For example, in a multitenant
 system, the data for each tenant can be associated with a unique key and stored in its
 own shardlet. To guarantee isolation, each shardlet can be held within its own shard.
Download a   Visio file   of this diagram.
 A   range shard map   associates a set of contiguous key values with a shardlet. For
 example, you can group the data for a set of tenants, each with their own key, within the
 same shardlet. This scheme is less expensive than a list shard map because tenants share
 data storage, but it provides less isolation.
 Shardlet key: 1
 Shardlet key: 2
 Global shard-map
 manager database
 Shard A   Shard B
 Shardlet holding data
 for tenant 2
 List shard map.
 Each shardlet contains
 data for a single key
 Shardlet holding data
 for tenant 1
 Databases implementing
 separate shards
 
Download a   Visio file   of this diagram
 A single shard can contain the data for several shardlets. For example, you can use list shardlets
 to store data for different non-contiguous tenants in the same shard. You can also mix range
 shardlets and list shardlets in the same shard, but then they are addressed via different maps.
 The following diagram shows this approach:
 Range shard map.
 Each shardlet holds data for
 a contiguous set of keys.
 Shard A
 Shardlet holding data for
 tenants 1, 2, and 3
 Shardlet holding data for
 tenants 10 and 11
 Shard B
 Shardlet range: 1-3
 Shardlet range: 10, 11
 
Download a   Visio file   of this diagram.
 With elastic pools, you can add and remove shards as the volume of data grows and shrinks.
 Client applications can create and delete shards dynamically and transparently update the
 shard map manager. However, removing a shard is a destructive operation that also requires
 deleting all the data in that shard.
 If an application needs to split a shard into two separate shards or combine shards, use the
 split-merge tool . This tool runs as an Azure web service and migrates data safely between
 shards.
 The partitioning scheme can significantly affect the performance of your system. It can also
 affect the rate at which shards have to be added or removed, or that data must be
 repartitioned across shards. Consider the following points:
 Group data that's used together in the same shard, and avoid operations that access data
 from multiple shards. A shard is a SQL database in its own right, and cross-database joins
 must be performed on the client side when operations access multiple shards.
 Range shard map.
 Each shardlet holds data for
 a contiguous set of keys.
 Shard A
 Shardlet holding data for
 tenants 1, 2, and 3
 Shardlet holding data for
 tenants 10 and 11
 Shard B
 Shardlet range: 1-3
 Shardlet range: 10, 11
 
Although SQL Database doesn't support cross-database joins, you can use Elastic
 Database tools to perform   multi-shard queries . A multi-shard query sends individual
 queries to each database and merges the results.
 Design a system that doesn't have dependencies between shards. Referential integrity
 constraints, triggers, and stored procedures in one database can't reference objects in
 another.
 Consider replicating data across shards if you have reference data that's frequently used
 by queries. This approach can eliminate the need to join data across databases. Ideally,
 such data should be static or slow-moving to minimize the replication effort and reduce
 the chance of it becoming stale.
 Use the same schema for shardlets that belong to the same shard map. This guidance
 isn't enforced by SQL Database, but data management and querying is complex if each
 shardlet has a different schema. Instead, create separate shard maps for each schema.
 You can store data that belongs to different shardlets in the same shard.
 Store data in the same shard or implement eventual consistency if your business logic
 needs to perform transactions. Transactional operations are only supported for data that's
 in a shard, and not across shards. Transactions can span shardlets if they're part of the
 same shard.
 Place shards close to the users that access the data in those shards. This strategy helps
 reduce latency.
 Avoid having a combination of highly active and relatively inactive shards. Try to spread
 the load evenly across shards. You might have to hash the sharding keys. If you're geo-
 locating shards, ensure that the hashed keys map to shardlets held in shards that are
 stored close to the users that access that data.
 With Blob Storage, you can store large binary objects. Use block blobs in scenarios that require
 you to quickly upload or download large volumes of data. Use page blobs for applications that
 require random, rather than serial, access to parts of the data.
 Each block blob or page blob is held in a container in an Azure storage account. Use containers
 to group related blobs that have the same security requirements. This grouping is logical rather
 than physical. Inside a container, each blob has a unique name.
 The partition key for a blob is the account name, the container name, and the blob name. The
 partition key is used to partition data into ranges. These ranges are load balanced across the
 Partition in Azure Blob Storage
system. Blobs can be distributed across many servers to scale out access to them. A single blob
 can only be served by a single server.
 If your naming scheme uses timestamps or numerical identifiers, it can lead to excessive traffic
 to one partition. It prevents the system from effectively load balancing. For instance, if you
 have daily operations that use a blob object with a timestamp, such as   yyyy-mm-dd , all the
 traffic for that operation goes to a single partition server. Instead, prefix the name with a three-
 digit hash. For more information, see   Partition naming convention .
 The actions of writing a single block or page are atomic, but operations that span blocks,
 pages, or blobs aren't. If you need to ensure consistency when write operations are performed
 across blocks, pages, and blobs, take out a write lock by using a blob lease.
 Data partitioning introduces some challenges and complexities that you need to consider.
 Data synchronization between the partitions might become a challenge. Ensure that
 updates or changes to one partition are propagated to the other partitions in a timely
 and consistent manner.
 Failover and disaster recovery processes become complex when you need to coordinate
 the backup and restore of multiple partitions. Data integrity issues can arise if some
 partitions or their backups are corrupted or unavailable.
 Data partitioning can affect performance and reliability if you need to query across
 partitions, and when you rebalance the partitions if the data grows unevenly.
 Building scalable cloud databases
 Data Factory
 Index Table pattern
 Materialized View pattern
 Moving data between scaled-out cloud databases
 Multi-shard querying using elastic database tools
 Partition naming
 Review your data options
 Scalability and performance targets for standard storage accounts
 Scaling out with SQL Database
 Sharding pattern
 Understand data store models
 Considerations
 Related links
Use elastic pools to manage and scale multiple databases in SQL Database
 What is SQL Data Sync for Azure?
 Last updated on   03/16/2026

---
## 🔗 Related Context Links

* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
* **WAF README**: [WAF README](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)
