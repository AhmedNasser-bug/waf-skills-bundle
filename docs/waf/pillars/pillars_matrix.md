---
title: "Assist in reviews"
date: "11/19/2025"
source_range: "L1557-L2032"
---

# Assist in reviews

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L1557-L2032)

 Assist in reviews
 Review proposed changes
 Next steps
 Architect's checklist
Microsoft Azure Well-Architected
 Framework pillars
 Article   •   01/22/2025
 The Azure Well-Architected Framework pillars drive architectural excellence at the
 fundamental level of a workload.
 Use this matrix to familiarize yourself with the key concepts:
 Pillar   Workload concern   Apply the principles   Strike a
 balance
 Reliability   Resiliency, availability,
 recovery
 Design for business requirements,
 resilience, recovery, and operations,
 while keeping it simple.
 Design principles
 Tradeoffs
 Security   Data protection, threat
 detection, and
 mitigation
 Protect confidentiality, integrity, and
 availability.
 Design principles
 Tradeoffs
 Cost
 Optimization
 Cost modeling,
 budgets, reduce waste
 Optimize on usage and rate utilization
 while keeping a cost-efficient mindset.
 Design principles
 Tradeoffs
 Operational
 Excellence
 Holistic observability,
 DevOps practices
 Streamline operations with standards,
 comprehensive monitoring, and safe
 deployment practices.
 Design principles
 Tradeoffs
 Performance
 Efficiency
 Scalability, load testing   Scale horizontally, test early and often,
 and monitor the health of the solution.
 Design principles
 Tradeoffs
 ﾉ   Expand table
 ）   Important
 The reference architectures available in the   Azure Architecture Center   are designed
 with the design principles in mind. The architecture articles describe a prescriptive
 path for applying the design principles and provide a holistic view on the   Ten
 design principles for Azure applications .
Feedback
 Was this page helpful?
 Assess your workload by using the core pillars to   identify and prioritize opportunities
 for improving the posture of your workloads.
 Start your assessment with the   Azure Well-Architected Review .
 Azure Advisor   uses the   core pillars   as a basis for analyzing your resource
 configuration and usage telemetry and provides appropriate recommendations.
 Azure Advisor score   is a core feature of Azure Advisor that aggregates Advisor
 recommendations into a simple, actionable score. You can categorize the overall
 score into the core pillars of the Well-Architected Framework. Use the score to
 prioritize the actions that yield the biggest improvement.
 Assessment review tool
 
 Integrate with Azure recommendation services
    Yes      No
Reliability quick links
 Apply reliability guidance to your architecture to make your workload resilient to malfunction
 and to ensure that it returns to a fully functioning state after a failure occurs.
 Learn key points
 ｆ   QUICKSTART
 Design principles
 Checklist
 Tradeoffs
 Maturity model
 Reliability patterns
 Azure Well-Architected Review assessment
 ｄ   TRAINING
 Reliability
 ｑ   VIDEO
 Inside Azure datacenter architecture with Mark Russinovich
 Review design principles
 ｐ   CONCEPT
 Design for business requirements
 Design for resilience
 Design for recovery
 Design for operations
 Keep it simple
 Set and measure reliability targets
ｃ   HOW-TO GUIDE
 Identify flows
 Perform failure mode analysis
 Set reliability targets
 Design a monitoring and alerting strategy
 Achieve reliability targets
 ｃ   HOW-TO GUIDE
 Design for redundancy
 Reliably scale
 Design for self-healing and preservation
 Design with simplicity
 Test and conduct drills
 ｃ   HOW-TO GUIDE
 Design a testing strategy
 Design a recovery strategy
 Explore related resources
 ｉ   REFERENCE
 Azure Advisor: Reliability recommendations
 Azure reliability documentation
 Site reliability engineering documentation
Reliability design principles
 09/30/2025
 Outages and malfunctions are serious concerns for all workloads. A reliable workload must
 survive those events and   continue to consistently provide its intended functionality . It must
 be   resilient   so that it can detect, withstand, and recover from failures within an acceptable time
 period. It must also be   available   so that users can access the workload during the promised
 time period at the promised quality level.
 It's not realistic to assume failures won't occur, especially when the workload is built to run on
 distributed systems. Some components might fail while others continue to operate. At some
 point, the user experience might be affected, which compromises business goals.
 Workload architectures should have   reliability assurances in application code, infrastructure,
 and operations . Design choices shouldn't change the intent that's specified by business
 requirements. Such changes should be considered significant tradeoffs.
 The   design principles   are intended to provide guidance for aspects of reliability that you
 should consider throughout the development lifecycle. Start with the recommended
 approaches and   justify the benefits for a set of requirements . After you set your strategy,
 drive actions by using the   Reliability checklist .
 If you don't apply these principles to your design, the workload most likely won't be prepared
 to   anticipate or handle problems in production . The outcome might be service disruptions
 that lead to financial loss. In the case of critical workloads, failing to apply these principles
 could jeopardize safety.
 Get clarity on the workload's scope, user growth, and most importantly promises the team
 has made to external customers and internal stakeholders.
 Design isn't guesswork based on undefined or vague outcomes. Reliability requires a deliberate
 activity that achieves alignment on acceptable user experience, design constraints, and on what
 success looks like and how it's measured.
 Set clear, achievable, and documented goals, negotiated with business stakeholders and
 grounded in a realistic investment and forecasting. These requirements will directly inform your
 architectural choices, from resiliency strategies to observability tooling and scaling plans.
 Design for business requirements
 ﾉ   Expand table
Approach   Benefit
 Focus on gathering information needed to
 define the   scope and depth of the
 solution . Clarify constraints that influence
 business goals. Start with high-level
 questions, like:
 - What level of resiliency, recovery,
 observability, and simplicity is required?
 - Are there defined constraints related to
 cost, compliance, geography, or latency?
 Based on that information, document
 what's good enough and simple to achieve.
 Understanding goals and boundaries will prevent
 guesswork. Otherwise, you might be stuck in an iterative
 design loop, resulting in wasted efforts and unnecessary
 costs.
 Guide decision-making by translating
 business goals into   shared understanding
 of architectural trade-offs within real
 constraints . Present options that impact:
 - Financial cost
 - Engineering complexity
 - Security considerations
 - Operational overhead
 This will help stakeholders understand the cost, complexity,
 and operational implications of their asks, and guiding
 them toward realistic, aligned outcomes.
 Prioritize defining reliability outcomes for
 each critical user flow   over generic
 measurements, such as uptime.
 Identify the user-facing capabilities and
 flows through the system, and for each one,
 assess its business value, usage patterns,
 and resilience requirements. Drive
 consensus at the flow level to ensure
 design decisions stay aligned business
 goals.
 This conversation helps shift stakeholders away from
 untenable statements, like ' the site must always be up ' to
 practical, achievable expectations tied to real functionality
 and outcomes. These outcomes help establish what gets
 solved with technology and what can be addressed with
 additional business continuity plans.
 Anchor design choices around time
 horizons .
 Define the usage expectations with realistic
 forecasting. For example, what's the
 expected user load at launch? Is user
 growth expected to be linear, exponential,
 or uncertain.
 This information will help you design an architecture that
 will address near term reliability needs while avoiding
 design decisions that will require significant rework to
 handle future horizons. This approach impacts on how to
 think about elasticity, event-driven workflows, and allows
 you to make strategic choices around what technical debt
 to either incur or avoid.
 ﾉ   Expand table
Approach   Benefit
 Factor in dependencies   that might limit the
 autonomy of the design, like organizational
 constraints.
 Be aware of centralized infrastructure,
 security mandates, network routing policies,
 or platform decisions that directly impact
 what you can promise in terms of resiliency,
 availability, and recovery.
 Understanding your dependency on services outside of
 your control helps you design with realistic expectations
 for reliability. It ensures your RTO/RPO targets and SLOs
 are achievable and clearly communicated, avoiding
 overpromises and reducing surprises.
 The workload must continue to operate with full or reduced functionality.
 You should expect that component malfunctions, platform outages, performance degradations,
 limited resource availability, and other faults will occur. Build resiliency in the system so that it's
 fault-tolerant and can degrade gracefully .
 Approach   Benefit
 Distinguish components that are
 on the critical path   from those that
 can function in a degraded state.
 Not all components of the workload need to be equally reliable.
 Determining criticality helps you design according to the   criticality
 of each component . You   won't overengineer resiliency for
 components   that could slightly deteriorate the user experience, as
 opposed to components that can cause end-to-end problems if
 they fail.
 The design can be efficient in allocating resources to critical
 components. You can also implement fault isolation strategies so
 that if a noncritical component fails or enters a degraded state, it
 can be isolated to prevent cascading failures.
 Identify potential failure points in
 the system , especially for the critical
 components, and determine the
 effect on user flows.
 You can   analyze the failure cases, blast radius, and intensity of
 fault : full or partial outage. This analysis influences the design of
 error handling capabilities at the component level.
 Build self-preservation capabilities
 by using design patterns correctly
 The system will be able to   prevent a problem from affecting
 downstream components . The system will be able to mitigate
 transient and permanent failures, performance bottlenecks, and
 Design for resilience
 ﾉ   Expand table
 ﾉ   Expand table
Approach   Benefit
 and modularizing the design to
 isolate faults.
 other problems that might affect reliability.
 You'll also be able to   minimize the blast radius .
 Add the capability to scale out the
 critical components   (application
 and infrastructure) by considering
 the capacity constraints of services
 in the supported regions.
 The workload will be able to   handle variable capacity spikes and
 fluctuations . This capability is crucial when there's an unexpected
 load on the system, like a surge in valid usage. If the workload is
 designed to scale out over multiple regions it can even overcome
 potential temporary resource capacity constraints or other issues
 impacting in a single region.
 Build redundancy in layers and
 resiliency on various application
 tiers.
 Aim for redundancy in physical
 utilities and immediate data
 replication. Also aim for redundancy
 in the functional layer that covers
 services, operations, and personnel.
 Redundancy helps   minimize single points of failure . For example,
 if there's a component, zonal, or regional outage, redundant
 deployment (in active-active or active-passive) allows you to meet
 uptime targets.
 Adding intermediaries prevents direct dependency between
 components and improves buffering. Both of these benefits
 harden the resiliency of the system.
 Overprovision to immediately
 mitigate individual failure   of
 redundant instances and to buffer
 against runaway resource
 consumption.
 Higher investment in overprovisioning   increases resiliency .
 The system will continue to operate at full utility during an active
 failure even before scaling operations can start to   remediate the
 failure . Likewise, you can reduce the risk of unexpected runaway
 resource consumption claiming your planned buffer, gaining
 critical triage time, before system faults or aggressive scaling
 occurs.
 The workload must be able to anticipate and recover from most failures, of all magnitudes,
 with minimal disruption to the user experience and business objectives.
 Even highly resilient systems need   disaster preparedness approaches , in both architecture
 design and workload operations. On the data layer, you should have strategies that can repair
 workload state in case of corruption.
 Design for recovery
 ﾉ   Expand table
 ﾉ   Expand table
Approach   Benefit
 Have structured, tested, and
 documented recovery plans   that are
 aligned with the negotiated recovery
 targets. Plans must cover all
 components in addition to the system
 as a whole.
 A well-defined process leads to a   quick recovery   that can
 prevent negative impact on the finances and reputation of your
 business. Conducting regular recovery drills tests the process of
 recovering system components, data, and failover and failback
 steps to   avoid confusion when time and data integrity are key
 measures of success.
 Ensure that you can   repair data   of all
 stateful components within your
 recovery targets.
 Backups are essential to getting the   system back to a working
 state   by using a trusted recovery point, like the last-known
 good state.
 Immutable and transactionally consistent backups ensure that
 data can't be altered, and that the restored data isn't corrupted.
 Implement   automated self-healing
 capabilities   in the design.
 This automation   reduces risks from external factors , like
 human intervention, and shortens the break-fix cycle.
 Replace stateless components with
 immutable ephemeral units .
 Building ephemeral units that you can spin up and destroy on
 demand provides   repeatability and consistency . Use side-by-
 side deployment models to make the transition to the new
 units incremental, minimizing disruptions.
 Shift left in operations to anticipate failure conditions.
 Test failures early and often   in the development lifecycle, and determine the impact of
 performance on reliability. For the sake of root cause analysis and postmortems, you need to
 have shared visibility, across teams, of dependency status and ongoing failures.   Insights,
 diagnostics, and alerts from observable systems are fundamental   to effective incident
 management and continuous improvement.
 Approach   Benefit
 Build observable systems   that
 can correlate telemetry.
 Monitoring and diagnostics are crucial operations. If something fails,
 you need to know that it failed,   when it failed , and   why it failed .
 Observability at the component level is fundamental, but aggregated
 observability of components and correlated user flows provides a
 Design for operations
 ﾉ   Expand table
 ﾉ   Expand table
Approach   Benefit
 holistic view of health status. This data is required to enable site-
 reliability engineers to prioritize their efforts for remediation.
 Predict potential malfunctions
 and anomalous behavior.   Make
 active reliability failures visible
 by using prioritized and
 actionable alerts.
 Invest in reliable processes and
 infrastructure that leads to
 quicker triage.
 Site reliability engineers can be notified immediately so that they can
 mitigate ongoing live site incidents   and proactively mitigate potential
 failures identified by predictive alerts before they become live
 incidents.
 Simulate failures   and run tests
 in production and pre-
 production environments.
 It's beneficial to experience failures in production so you can set
 realistic expectations for recovery . This allows you to make design
 choices that gracefully respond to failures. Also, it enables you to test
 the thresholds you set for business metrics.
 Build components with
 automation in mind , and
 automate as much as you can.
 Automation   minimizes the potential for human error , bringing
 consistency   to testing, deployment, and operations.
 Factor in   routine operations
 and their impact   on the
 stability of the system.
 The workload might be subject to ongoing operations, like application
 revisions, security and compliance audits, component upgrades, and
 backup processes. Scrutinizing those changes ensures the   stability of
 the system .
 Continuously   learn from
 incidents in production .
 Based on the incidents, you can determine the impact and oversights
 in design and operations that might go unnoticed in preproduction.
 Ultimately, you'll be able to   drive improvements   based on real-life
 incidents.
 Avoid overengineering the architecture design, application code, and operations.
 It's often what you remove rather than what you add that leads to the most reliable solutions.
 Simplicity reduces the surface area for control , minimizing inefficiencies and potential
 misconfigurations or unexpected interactions. On the other hand, oversimplification can
 introduce single points of failure. Maintain a balanced approach.
 Keep it simple
 ﾉ   Expand table
 ﾉ   Expand table
Approach   Benefit
 Add components to your architecture only if
 they help you achieve target business values.
 Keep the critical path lean .
 Designing for business requirements can lead to a
 straightforward solution that's   easy to implement and
 manage . Avoid having too many critical components,
 because each one is a significant point of failure.
 Establish standards   in code implementation,
 deployment, and processes, and document
 them. Identify opportunities to enforce those
 standards by using automated validations.
 Standards provide   consistency and minimize human
 errors . Approaches like standard naming conventions
 and code style guides can help you maintain quality
 and make assets easy to identify during
 troubleshooting.
 Evaluate whether theoretical approaches
 translate to   pragmatic design   that applies to
 your use cases.
 Application code that's too granular can lead to
 unnecessary interdependence, extra operations, and
 difficult maintenance .
 Develop just enough code .   You'll be able to prevent problems that are the result of
 inefficient implementations , like unexpected resource
 consumption, user or dataflow failures, and code bugs.
 Conversely, reliability problems should lead to code
 reviews to ensure that code is resilient enough to
 handle the problems.
 Take advantage of platform-provided
 features   and prebuilt assets that can help you
 effectively meet business targets.
 This approach   minimizes development time . It also
 enables you to   rely on tried and tested practices   that
 have been used with similar workloads.
 Next steps
 Reliability checklist
Design review checklist for Reliability
 This checklist presents a set of recommendations for you to use to evaluate the reliability,
 resiliency, and failure recovery strategies in your architecture design. To ensure reliability,
 identify the best infrastructure and application design for your workload. Make these decisions
 based on your business requirements that are mapped to availability and recoverability target
 metrics.
 To implement a reliable design, thoroughly consider decision points in your design and be
 aware of how those decisions affect your workload. This checklist and the accompanying
 guides provide resources to help you make those decisions. Make workload reliability a central
 consideration throughout the workload design, development, and operation lifecycle.
 Approach your design with a focus on reliability to help ensure that you design a workload
 that's resilient, manageable, and repeatable. If you don't include reliability practices and
 consider the tradeoffs, your design is potentially at risk. Carefully consider all the points
 covered in the checklist to instill confidence in your system's success.
 Code   Recommendation
 ☐   RE:01   Focus your workload design on simplicity and efficiency.   Use a practical approach to avoid
 unnecessary complexity while meeting your business goals and requirements.
 ☐   RE:02   Identify and rate user and system flows.   Use a criticality scale based on your business
 requirements to prioritize the flows.
 ☐   RE:03   Use failure mode analysis (FMA) to identify potential failures in your workload.   Identify
 dependencies and failure points, and develop mitigation strategies for those failures.
 ☐   RE:04   Define reliability and recovery targets   for your workload. Use the targets to inform your
 design and as the foundation of your health model.
 ☐   RE:05   Add redundancy at different levels, especially for critical flows , to help meet your reliability
 targets. Consider redundant infrastructure components such as compute and network, and
 multiple instances of your solution.
 ☐   RE:06   Implement a timely and reliable scaling strategy at the application, data, and infrastructure
 levels . Base the scaling strategy on actual or predicted usage patterns and minimize manual
 intervention.
 ☐   RE:07   Strengthen the resiliency of your workload by implementing self-preservation and self-
 healing measures . Use built-in features and well-established cloud patterns to help your
 Checklist
 ﾉ   Expand table
Code   Recommendation
 workload remain functional during and recover from incidents.
 ☐   RE:08   Test for resiliency and availability scenarios by applying the principles of chaos
 engineering . Ensure that your graceful degradation implementation and scaling strategies
 are effective by performing active malfunction and simulated load testing.
 ☐   RE:09   Implement structured, tested, and documented disaster recovery (DR) plans   that align with
 the recovery targets. Plans must cover all components and the system as a whole.
 ☐   RE:10   Measure and model the solution's health signals . Continuously capture uptime and other
 reliability data from across the workload and also from individual components and key flows.
 We recommend that you review the Reliability tradeoffs to explore other concepts.
 Last updated on   11/19/2025

---
## 🔗 Related Context Links

* **Framework Index**: [WAF README](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)
* **Agent Prompts**: [WAF Agent Prompts](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/prompts.md)
