---
title: "Security tradeoffs"
date: "03/19/2026"
source_range: "L5752-L6665"
---

# Security tradeoffs

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L5752-L6665)

 Next steps
 Security tradeoffs
Security tradeoffs
 Article   •   10/10/2024
 Security provides confidentiality, integrity, and availability assurances of a workload's
 system and its users' data. Security controls are required for the workload and for the
 software development and operational components of the system. When teams design
 and operate a workload, they can almost never compromise on security controls.
 During the design phase of a workload, it's important to consider how decisions based
 on the   Security design principles   and the recommendations in the   Design review
 checklist for Security   might influence the goals and optimizations of other pillars.
 Certain security decisions might benefit some pillars but constitute tradeoffs for others.
 This article describes example tradeoffs that a workload team might encounter when
 establishing security assurances.
 Tradeoff: Increased complexity.   The Reliability pillar prioritizes simplicity and
 recommends that points of failure are minimized.
 Some security controls can increase the risk of misconfiguration, which can lead to
 service disruption. Examples of security controls that can introduce
 misconfiguration include network traffic rules, identity providers, virus scanning
 exclusions, and role-based or attribute-based access control assignments.
 Increased segmentation usually results in a more complex environment in terms of
 resource and network topology and operator access. This complexity can lead to
 more points of failure in processes and in workload execution.
 Workload security tooling is often incorporated into many layers of a workload's
 architecture, operations, and runtime requirements. These tools might affect
 resiliency, availability, and capacity planning. Failure to account for limitations in
 the tooling can lead to a reliability event, like SNAT port exhaustion on an egress
 firewall.
 Tradeoff: Increased critical dependencies.   The Reliability pillar recommends
 minimizing critical dependencies. A workload that minimizes critical dependencies,
 especially external ones, has more control over its points of failure.
 Security tradeoffs with Reliability
The Security pillar requires a workload to explicitly verify identities and actions.
 Verification occurs via critical dependencies on key security components. If those
 components aren't available or if they malfunction, verification might not complete. This
 failure puts the workload in a degraded state. Some examples of these critical single-
 point-of-failure dependencies are:
 Ingress and egress firewalls.
 Certificate revocation lists.
 Accurate system time provided by a Network Time Protocol (NTP) server.
 Identity providers, like Microsoft Entra ID.
 Tradeoff: Increased complexity of disaster recovery.   A workload must reliably
 recover from all forms of disaster.
 Security controls might affect recovery time objectives. This effect can be caused
 by the additional steps that are needed to decrypt backed up data or by
 operational access delays created by site reliability triage.
 Security controls themselves, for example secret vaults and their contents or edge
 DDoS protection, need to be part of the disaster recovery plan of the workload and
 must be validated via recovery drills.
 Security or compliance requirements might limit data residency options or access
 control restrictions for backups, potentially further complicating recovery by
 segmenting even offline replicas.
 Tradeoff: Increased rate of change.   A workload that experiences runtime
 change is exposed to more risk of reliability impact due to that change.
 Stricter patching and update policies lead to more changes in a workload's
 production environment. This change comes from sources like these:
 Application code being released more frequently because of updates to libraries
 or updates to base container images
 Increased routine patching of operating systems
 Staying current with versioned applications or data platforms
 Applying vendor patches to software in the environment
 Rotation activities for keys, service principal credentials, and certificates increase
 the risk of transient issues due to the timing of the rotation and clients using the
 new value.
Tradeoff: Additional infrastructure.   One approach to cost optimizing a
 workload is to look for ways to reduce the diversity and number of components and
 increase density.
 Some workload components or design decisions exist only to protect the security
 (confidentiality, integrity, and availability) of systems and data. These components,
 although they enhance the security of the environment, also increase costs. They must
 also be subject to cost optimization themselves. Some example sources for these
 security-centric additional resources or licensing costs are:
 Compute, network, and data segmentation for isolation, which sometimes involves
 running separate instances, preventing co-location and reducing density.
 Specialized observability tooling, like a SIEM that can perform aggregation and
 threat intelligence.
 Specialized networking appliances or capabilities, like firewalls or distributed
 denial-of-service prevention.
 Data classification tools that are required for capturing sensitivity and information-
 type labels.
 Specialized storage or compute capabilities to support encryption at rest and in
 transit, like an HSM or confidential-compute functionality.
 Dedicated testing environments and testing tools to validate that security controls
 are functioning and to uncover previously undiscovered gaps in coverage.
 The preceding items often also exist outside of production environments, in
 preproduction and disaster recovery resources.
 Tradeoff: Increased demand on infrastructure.   The Cost Optimization pillar
 prioritizes driving down demand on resources to enable the use of cheaper SKUs,
 fewer instances, or reduced consumption.
 Premium SKUs : Some security measures in cloud and vendor services that can
 benefit the security posture of a workload might only be found in more expensive
 SKUs or tiers.
 Log storage : High fidelity security monitoring and audit data that provide broad
 coverage increase storage costs. Security observability data is also often stored for
 longer periods of time than would typically be needed for operational insights.
 Security tradeoffs with Cost Optimization
Increased resource consumption : In-process and on-host security controls can
 introduce additional demand for resources. Encryption for data at rest and in
 transit can also increase demand. Both scenarios can require higher instance
 counts or larger SKUs.
 Tradeoff: Increased process and operational costs.   Personnel process costs
 are part of the overall total cost of ownership and are factored into a workload's
 return on investment. Optimizing these costs is a recommendation of the Cost
 Optimization pillar.
 A more comprehensive and strict patch management regime leads to an increase
 in time and money spent on these routine tasks. This increase is often coupled with
 the expectation of investing in preparedness for ad hoc patching for zero-day
 exploits.
 Stricter access controls to reduce the risk of unauthorized access can lead to more
 complex user management and operational access.
 Training and awareness for security tools and processes take up employee time
 and also incur costs for materials, instructors, and possibly training environments.
 Complying with regulations might necessitate additional investments for audits
 and generating compliance reporting.
 Planning for and conducting drills for security-incident response preparedness
 takes time.
 Time needs to be allocated for designing and performing routine and ad hoc
 processes that are associated with security, like key or certificate rotation.
 The security validation of the SDLC usually requires specialized tools. Your
 organization might need to pay for these tools. Prioritizing and remediating issues
 found during testing also takes time.
 Hiring third-party security practitioners to perform white-box testing or testing
 that's performed without the knowledge of a system's internal workings
 (sometimes known as   black-box testing ), including penetration testing, incurs costs.
 Tradeoff: Complications in observability and serviceability.   Operational
 Excellence requires architectures to be serviceable and observable. The most
 Security tradeoffs with Operational Excellence
serviceable architectures are those that are the most transparent to everyone
 involved.
 Security benefits from extensive logging that provides high fidelity insight into the
 workload for alerting on deviations from baselines and for incident response. This
 logging can generate a significant volume of logs, which can make it harder to
 provide insights that are targeted at reliability or performance.
 When compliance guidelines for data masking are followed, specific segments of
 logs or even large amounts of tabular data are redacted to protect confidentiality.
 The team needs to evaluate how this observability gap might affect alerting or
 hinder incident response.
 Strong resource segmentation increases the complexity of observability by
 requiring additional cross-service distributed tracing and correlation for capturing
 flow traces. The segmentation also increases the surface area of compute and data
 to service.
 Some security controls impede access by design. During incident response, these
 controls can slow down workload operators' emergency access. Therefore, incident
 response plans need to include more emphasis on planning and drills in order to
 reach acceptable efficacy.
 Tradeoff: Decreased agility and increased complexity.   Workload teams
 measure their velocity so that they can improve the quality, frequency, and
 efficiency of delivery activities over time. Workload complexity factors into the effort
 and risk involved in operations.
 Stricter change control and approval policies to reduce the risk of introducing
 security vulnerabilities can slow down the development and safe deployment of
 new features. However, the expectation of addressing security updates and
 patching can increase demand for more frequent deployments. Additionally,
 human-gated approval policies in operational processes can make it more difficult
 to automate those processes.
 Security testing results in findings that need to be prioritized, potentially blocking
 planned work.
 Routine, ad hoc, and emergency processes might require audit logging to meet
 compliance requirements. This logging increases the rigidity of running the
 processes.
Workload teams might increase the complexity of identity management activities
 as the granularity of role definitions and assignments is increased.
 An increased number of routine operational tasks that are associated with security,
 like certificate management, increases the number of processes to automate.
 Tradeoff: Increased coordination efforts.   A team that minimizes external
 points of contact and review can control their operations and timeline more
 effectively.
 As external compliance requirements from the larger organization or from external
 entities increase, the complexity of achieving and proving compliance with auditors
 also increases.
 Security requires specialized skills that workload teams don't typically have. Those
 proficiencies are often sourced from the larger organization or from third parties.
 In both cases, coordination of effort, access, and responsibility needs to be
 established.
 Compliance or organizational requirements often require maintained
 communication plans for responsible disclosure of breaches. These plans must be
 factored into security coordination efforts.
 Tradeoff: Increased latency and overhead.   A performant workload reduces
 latency and overhead.
 Inspection security controls, like firewalls and content safety filters, are located in
 the flows that they secure. Those flows are therefore subject to additional
 verification, which adds latency to requests. In highly decoupled architecture the
 distributed nature can lead to these inspections happening multiple times for a
 single user or data flow transaction.
 Identity controls require each invocation of a controlled component to be verified
 explicitly. This verification consumes compute cycles and might require network
 traversal for authorization.
 Encryption and decryption require dedicated compute cycles. These cycles increase
 the time and resources consumed by those flows. This increase is usually
 Security tradeoffs with Performance Efficiency
Feedback
 Was this page helpful?
 correlated with the complexity of the algorithm and the generation of high-
 entropy and diverse initialization vectors (IVs).
 As the extensiveness of logging increases, the impact on system resources and
 network bandwidth for streaming those logs can also increase.
 Resource segmentation frequently introduces network hops in a workload's
 architecture.
 Tradeoff: Increased chance of misconfiguration.   Reliably meeting
 performance targets depends on predictable implementations of the design.
 A misconfiguration or overextension of security controls can impact performance
 because of inefficient configuration. Examples of security control configurations that can
 affect performance include:
 Firewall rule ordering, complexity, and quantity (granularity).
 Failing to exclude key files from file integrity monitors or virus scanners. Neglecting
 this step can lead to lock contention.
 Web application firewalls performing deep packet inspection for languages or
 platforms that are irrelevant for the components that are being protected.
 Explore the tradeoffs for the other pillars:
 Reliability tradeoffs
 Cost Optimization tradeoffs
 Operational Excellence tradeoffs
 Performance Efficiency tradeoffs
 Related links
    Yes      No
Security maturity model
 07/14/2025
 The security maturity model provides a progressive path to strengthen your workload's security
 posture.
 Start by establishing essential foundations like encryption and identity management, then build
 on this base by securing your deployment processes and hardening your systems. As you
 mature, you'll proactively identify threats through modeling and implement comprehensive
 monitoring. Use real-world production insights to continuously refine your security
 mechanisms, and eventually implement specialized protection for organizations facing
 sophisticated threats.
 Security requires intentional action.   Security incidents can result in significant
 financial costs, regulatory penalties, and damage to customer trust. A practical, incremental
 approach can help you implement effective security measures without overwhelming your
 development process or compromising operational efficiency.
 The model is structured into five distinct maturity levels, each with a primary goal and a set of
 core strategies. Use the tabbed views below to explore each level. Be sure to also review the
 highlighted tradeoffs and associated risks as you progress.
 Establish a minimum viable security posture to serve as a foundation to build on.
 Level 1 of the maturity model helps workload teams achieve a solid security foundation
 that they can expand and improve on throughout the workload's lifecycle. This foundation,
 known as the   security baseline , captures the minimum security requirements and
 expectations that you need to implement. Anchor the baseline in well-defined and mature
 industry standards and regulatory framework guidance.
 The baseline should inform the architectural design of the workload. It should indicate
 where to implement security mechanisms and how those mechanisms interact with other
 workload components. The baseline should inform not only security tools but also
 standardized processes around workload operations, including DevOps practices. Coding
 practices, like input validation and output encoding, must have secure processes built in
 by default. Conduct regular code reviews and automated security scans.
 Key strategies
 Level 1: Core security
As you begin the development phase of your workload implementation, standardize
 practices that align to your security baseline requirements. These practices should include
 regularly occurring code reviews and automated security scans, input validation, and
 output encoding. For more information about best practices, see   Develop secure
 applications in Azure .
 Identity and access management can quickly become complex and burdensome as your
 workload development progresses. Use an IdP, like Microsoft Entra, to help maintain
 security standards by tightly controlling access to workload components and using
 nonhuman identities, like managed identities.
 IdPs also enhance security and compliance through multifactor authentication and
 detailed access logs. These features streamline user interactions while reducing
 operational burden.
 As you implement your IdP solution, take some time to observe access behaviors across
 your workload teams. Learn how users access different workload components so that you
 can determine the appropriate level of access to grant. Look for opportunities to replace
 human access to processes, like deployments and database changes, with managed
 identities. If human accounts require access to sensitive resources, standardize just-in-time
 access as the default mechanism.
 Integrate baseline security into the development phases of the software development
 lifecycle (SDLC)
 ＂
 Externalize identity and access management to an identity provider (IdP) ＂
 Observe access patterns of key identities and apply an appropriate level of security ＂
 Encrypt data at rest ＂
 Encrypt data in transit ＂
 Protect application secrets ＂
 ✓   Integrate baseline security into the development phases of the
 software development lifecycle (SDLC)
 ✓   Externalize identity and access management to an identity
 provider (IdP)
 ✓   Observe access patterns of key identities and apply an appropriate
 level of security
Trade-off:   You might encounter resistance when you adopt these access policies.
 Some users might think that these policies slow down their work. Ensure that all
 workload team members understand that security is everyone's responsibility and
 implementing strong access controls helps everyone maintain a secure workload.
 Secure data at rest to help ensure data confidentiality and integrity, two cornerstones of
 modern security. Use strong encryption and apply strict access controls on data stores.
 Azure encrypts all data stores by default at the underlying hardware level. But you can
 implement encryption to your workload data to add extra security measures. Configure
 encryption on your virtual machine (VM) disks, storage accounts, and databases by using
 built-in mechanisms to keep your design simple.
 Trade-off:   You can bring your own key (BYOK) to many Azure services, instead of
 using a Microsoft-managed key. BYOK provides more control over your resources and
 might satisfy regulatory requirements. But BYOK adds operational burden because you
 must manage your key rotation. And if you lose your key, you risk losing access to
 your data.
 Secure data in transit to help protect your workload from attackers that might access your
 data and systems. If you don't use encryption or use a weak cipher, attackers can intercept
 your data. Don't use Transport Layer Security (TLS) version 1.1 or lower in any component.
 Migrate older versions to make TLS 1.2 the default version for all systems. All Azure
 services that send data across networks or the internet use TLS 1.2.
 Application secrets are confidential components that facilitate communication between
 workload components, including sensitive data such as passwords, API keys, and
 certificates for authentication and resource access. Properly manage these secrets to
 maintain security and integrity. Improper handling can lead to data breaches, service
 disruption, regulatory violations, and other problems. Use a solution like Azure Key Vault
 to manage secrets securely.
 ✓   Encrypt data at rest
 ✓   Encrypt data in transit
 ✓   Protect application secrets
 Next steps
Review the   Security design review checklist   to get details on the recommendations.
Architecture design patterns that support
 security
 08/29/2025
 When you design workload architectures, you should use industry patterns that address
 common challenges. Patterns can help you make intentional tradeoffs within workloads and
 optimize for your desired outcome. They can also help mitigate risks that originate from
 specific problems, which can affect reliability, performance, cost, and operations. Those risks
 might be indicative of lack of security assurances, if left unattended can pose significant risks to
 the business. These patterns are backed by real-world experience, are designed for cloud scale
 and operating models, and are inherently vendor agnostic. Using well-known patterns as a way
 to standardize your workload design is a component of operational excellence.
 Many design patterns directly support one or more architecture pillars. Design patterns that
 support the Security pillar prioritize concepts like segmentation and isolation, strong
 authorization, uniform application security, and modern protocols.
 The following table summarizes Architecture design patterns that support the goals of security.
 Pattern   Summary
 Ambassador   Encapsulates and manages network communications by offloading cross-cutting
 tasks that are related to network communication. The resulting helper services
 initiate communication on behalf of the client. This mediation point provides an
 opportunity to augment security on network communications.
 Backends for
 Frontends
 Individualizes the service layer of a workload by creating separate services that are
 exclusive to a specific frontend interface. Because of this separation, the security
 and authorization in the service layer that support one client can be tailored to the
 functionality provided by that client, potentially reducing the surface area of an
 API and lateral movement among different backends that might expose different
 capabilities.
 Bulkhead   Introduces intentional and complete segmentation between components to
 isolate the blast radius of malfunctions. You can also use this strategy to contain
 security incidents to the compromised bulkhead.
 Claim Check   Separates data from the messaging flow, providing a way to separately retrieve
 the data related to a message. This pattern supports keeping sensitive data out of
 message bodies, instead keeping it managed in a secured data store. This
 configuration enables you to establish stricter authorization to support access to
 the sensitive data from services that are expected to use the data, but remove
 visibility from ancillary services like queue monitoring solutions.
 ﾉ   Expand table
Pattern   Summary
 Federated Identity   Delegates trust to an identity provider that's external to the workload for
 managing users and providing authentication for your application. By
 externalizing user management and authentication, you can get evolved
 capabilities for identity-based threat detection and prevention without needing to
 implement these capabilities in your workload. External identity providers use
 modern interoperable authentication protocols.
 Gatekeeper   Offloads request processing that's specifically for security and access control
 enforcement before and after forwarding the request to a backend node. Adding
 a gateway into the request flow enables you to centralize security functionality like
 web application firewalls, DDoS protection, bot detection, request manipulation,
 authentication initiation, and authorization checks.
 Gateway
 Aggregation
 Simplifies client interactions with your workload by aggregating calls to multiple
 backend services in a single request. This topology often reduces the number of
 touch points a client has with a system, which reduces the public surface area and
 authentication points. The aggregated backends can stay fully network-isolated
 from clients.
 Gateway Offloading   Offloads request processing to a gateway device before and after forwarding the
 request to a backend node. Adding a gateway into the request flow enables you
 to centralize security functionality like web application firewalls and TLS
 connections with clients. Any offloaded functionality that's platform-provided
 already offers enhanced security.
 Publisher/Subscriber   Decouples components in an architecture by replacing direct client-to-service
 communication with communication via an intermediate message broker or event
 bus. This replacement introduces an important security segmentation boundary
 that enables queue subscribers to be network-isolated from the publisher.
 Quarantine   Ensures external assets meet a team-agreed quality level before being authorized
 to consume them in the workload. This check serves as a first security validation of
 external artifacts. The validation on an artifact is conducted in a segmented
 environment before it's used within the secure development lifecycle (SDL).
 Sidecar   Extends the functionality of an application by encapsulating nonprimary or cross-
 cutting tasks in a companion process that exists alongside the main application.
 By encapsulating these tasks and deploying them out-of-process, you can reduce
 the surface area of sensitive processes to only the code that's needed to
 accomplish the task. You can also use sidecars to add cross-cutting security
 controls to an application component that's not natively designed with that
 functionality.
 Throttling   Imposes limits on the rate or throughput of incoming requests to a resource or
 component. You can design the limits to help prevent resource exhaustion that
 could result from automated abuse of the system.
 Valet Key   Grants security-restricted access to a resource without using an intermediary
 resource to proxy the access. This pattern enables a client to directly access a
Pattern   Summary
 resource without needing long-lasting or standing credentials. All access requests
 start with an auditable transaction. The granted access is then limited in both
 scope and duration. This pattern also makes it easier to revoke the granted access.
 Review the Architecture design patterns that support the other Azure Well-Architected
 Framework pillars:
 Architecture design patterns that support reliability
 Architecture design patterns that support cost optimization
 Architecture design patterns that support operational excellence
 Architecture design patterns that support performance efficiency
 Next steps
Recommendations for establishing a
 security baseline
 Article   •   11/14/2023
 Applies to Azure Well-Architected Framework Security checklist recommendation:
 SE:01   Establish a security baseline aligned to compliance requirements, industry standards,
 and platform recommendations. Regularly measure your workload architecture and
 operations against the baseline to sustain or improve your security posture over
 time.
 This guide describes the recommendations for establishing a security baseline. A
 security baseline is a document that specifies your organization's bare minimum security
 requirements and expectations across a range of areas. A good security baseline helps
 you:
 Keep your data and systems secure.
 Comply with regulatory requirements.
 Minimize risk of oversight.
 Reduce the likelihood of breaches and subsequent business effects.
 Security baselines should be published widely throughout your organization so that all
 stakeholders are aware of the expectations.
 This guide provides recommendations about setting a security baseline that's based on
 internal and external factors. Internal factors include business requirements, risks, and
 asset evaluation. External factors include industry benchmarks and regulatory standards.
 Definitions
 Term   Definition
 Baseline   The minimum level of security affordances that a workload must have to
 avoid being exploited.
 Benchmark   A standard that signifies the security posture that the organization aspires
 to. It's evaluated, measured, and improved over time.
 Controls   Technical or operational controls on the workload that help prevent attacks
 ﾉ   Expand table
 ﾉ   Expand table
Term   Definition
 and increase attacker costs.
 Regulatory
 requirements
 A set of business requirements, driven by industry standards, that laws and
 authorities impose.
 A security baseline is a structured document that defines a set of security criteria and
 capabilities that the workload must fulfill in order to increase security. In a more mature
 form, you can extend a baseline to include a set of policies that you use to set
 guardrails.
 The baseline should be considered the standard for measuring your security posture.
 The goal should always be full attainment while keeping a broad scope.
 Your security baseline should never be an ad-hoc effort. Industry standards, compliance
 (internal or external) or regulatory requirements, regional requirements, and the cloud
 platform benchmarks are main drivers for the baseline. Examples include Center for
 Internet Security (CIS) Controls, National Institute of Standards and Technology (NIST),
 and platform-driven standards, such as Microsoft cloud security benchmark (MCSB). All
 of these standards are considered a starting point for your baseline. Build the
 foundation by incorporating security requirements from the business requirements.
 For links to the preceding assets, see   Related links .
 Create the baseline by gaining consensus among business and technical leaders. The
 baseline shouldn't be restricted to technical controls. It should also include the
 operational aspects of managing and maintaining the security posture. So, the baseline
 document also serves as the organization's commitment to investment toward workload
 security. The security baseline document should be distributed widely within your
 organization to ensure there's awareness about the workload's security posture.
 As the workload grows and the ecosystem evolves, it's vital to keep your baseline in
 synch with the changes to ensure the fundamental controls are still effective.
 Creating a baseline is a methodical process. Here are some recommendations about the
 process:
 Asset inventory . Identify stakeholders of workload assets and the security
 objectives for those assets. In the asset inventory, classify by security requirements
 and criticality. For information about data assets, see   Recommendations on data
 classification .
 Key design strategies
Risk assessment . Identity potential risks associated with each asset and prioritize
 them.
 Compliance requirements . Baseline any regulatory or compliance for those assets
 and apply industry best practices.
 Configuration standards . Define and document specific security configurations
 and settings for each asset. If possible, templatize or find a repeatable, automated
 way to apply the settings consistently across the environment.
 Access control and authentication . Specify the role-based access control (RBAC)
 and multifactor authentication (MFA) requirements. Document what   just enough
 access   means at the asset level. Always start with the principle of least privilege.
 Patch management . Apply latest versions on all the resource types to strengthen
 against attack.
 Documentation and communication . Document all configurations, policies, and
 procedures. Communicate the details to the relevant stakeholders.
 Enforcement and accountability . Establish clear enforcement mechanisms and
 consequences for noncompliance with the security baseline. Hold individuals and
 teams accountable for maintaining security standards.
 Continuous monitoring . Assess the effectiveness of the security baseline through
 observability and make improvements overtime.
 Here are some common categories that should be part of a baseline. The following list
 isn't exhaustive. It's intended as an overview of the document's scope.
 A workload might be subject to regulatory compliance for specific industry segments,
 there might be some geographic restrictions, and so on. It's key to understand the
 requirements as given in the regulatory specifications because those influence the
 design choices and in some cases must be included in the architecture.
 The baseline should include regular evaluation of the workload against regulatory
 requirements. Take advantage of the platform-provided tools, such as Microsoft
 Defender for Cloud, which can identify areas of noncompliance. Work with the
 organization's compliance team to make sure all requirements are met and maintained.
 Define the baseline
 Regulatory compliance
The baseline needs prescriptive recommendations for the main components of the
 workload. These usually include technical controls for networking, identity, compute,
 and data. Reference the security baselines provided by the platform and add the missing
 controls to the architecture.
 Refer to   Example .
 The baseline must have recommendations about:
 System classification.
 The approved set of resource types.
 Tracking the resources.
 Enforcing policies for using or configuring resources.
 The development team needs to have a clear understanding of the scope for security
 checks. For example, threat modeling is a requirement in making sure that potential
 threats are identified in code and in deployment pipelines. Be specific about static
 checks and vulnerability scanning in your pipeline and how regularly the team needs to
 perform those scans.
 For more information, see   Recommendations on threat analysis .
 The development process should also set standards on various testing methodologies
 and their cadence. For more information, see   Recommendations on security testing .
 The baseline must set standards on using threat detection capabilities and raising alerts
 on anomalous activities that indicate actual incidents. Threat detection needs to include
 all layers of the workload, including all the endpoints that are reachable from hostile
 networks.
 The baseline should include recommendations for setting up incident response
 processes, including communication and a recovery plan, and which of those processes
 can be automated to expedite detection and analysis. For examples, see   Security
 baselines for Azure overview .
 The incident response should also include a recovery plan and the requirements for that
 plan, such as resources for regularly taking and protecting backups.
 Architecture components
 Development processes
 Operations
You develop data breach plans by using industry standards and recommendations
 provided by the platform. The team then has a comprehensive plan to follow when a
 breach is discovered. Also, check with your organization to see if there's coverage
 through cyberinsurance.
 Develop and maintain a security training program to ensure the workload team is
 equipped with the appropriate skills to support the security goals and requirements. The
 team needs fundamental security training, but use what you can from your organization
 to support specialized roles. Role-based security training compliance and participation
 in drills are part of your security baseline.
 Use the baseline to drive initiatives, such as:
 Preparedness toward design decisions . Create the security baseline and publish it
 before you start the architecture design process. Ensure team members are fully
 aware of your organization's expectations early, which avoids costly rework caused
 by a lack of clarity. You can use baseline criteria as workload requirements that the
 organization has committed to and design and validate controls against those
 constraints.
 Measure your design . Grade the current decisions against the current baseline.
 The baseline sets actual thresholds for criteria. Document any deviations that are
 deferred or deemed long-term acceptable.
 Drive improvements . While the baseline sets attainable goals, there are always
 gaps. Prioritize the gaps in your backlog and remediate based on prioritization.
 Track your progress against the baseline . Continuous monitoring of security
 measures against a set baseline is essential. Trend analysis is a good way of
 reviewing security progress over time and can reveal consistent deviations from
 the baseline. Use automation as much as possible, pulling data from various
 sources, internal and external, to address current issues and prepare for future
 threats.
 Set guardrails . Where possible, your baseline criteria must have guardrails.
 Guardrails enforce required security configurations, technologies, and operations,
 based on internal factors and external factors. Internal factors include business
 requirements, risks, and asset evaluation. External factors include benchmarks,
 Training
 Apply the baseline
regulatory standards, and threat environment. Guardrails help minimize the risk of
 inadvertent oversight and punitive fines for noncompliance.
 Explore Azure Policy for custom options or use built-in initiatives like CIS benchmarks or
 Azure Security Benchmark to enforce security configurations and compliance
 requirements. Consider creating Azure Policies and initiatives out of baselines.
 Continuously improve security standards incrementally towards the ideal state to ensure
 continual risk reduction. Conduct periodic reviews to ensure that the system is up-to-
 date and in compliance with external influences. Any change to the baseline must be
 formal, agreed upon, and sent through proper change management processes.
 Measure the system against the new baseline and prioritize remediations based on their
 relevance and effect on the workload.
 Ensure that the security posture doesn't degrade over time by instituting auditing and
 monitoring compliance with organizational standards.
 The Microsoft cloud security benchmark (MCSB) is a comprehensive security best
 practice framework that you can use as a starting point for your security baseline. Use it
 along with other resources that provide input to your baseline.
 For more information, see   Introduction to the Microsoft cloud security benchmark .
 Use the Microsoft Defender for Cloud (MDC) regulatory compliance dashboard to track
 those baselines and be alerted if a pattern outside of a baseline is detected. For more
 information, see the   Customize the set of standards in your regulatory compliance
 dashboard .
 Other features that help in establishing and improving the baseline:
 Create custom Azure security policies
 Understand security policies, initiatives, and recommendations
 Regulatory compliance checks
 Evaluate the baseline regularly
 Azure facilitation
 Example
This logical diagram shows an example security baseline for architectural components
 that encompass network, infrastructure, endpoint, application, data, and identity to
 demonstrate how a common IT environment may be securely protected. Other
 recommendation guides build on this example.
 Infrastructure
 A common IT environment, with an on-premises layer with basic resources.
 Azure Security services
 Azure security services and features by the types of resources they protect.
 Azure security monitoring services
 The monitoring services available on Azure that go beyond simple monitoring services,
 including security information event management (SIEM) and security orchestration
 automated response (SOAR) solutions and Microsoft Defender for Cloud.
 Threats
 On-premises
 Routers   Firewalls   DNS
 Azure
 VPN/ER   PiP
 Servers   VMs   Workstations
 VM Disk   VDI (AVD)
 Applications   File Servers   Databases
 Web Apps   Azure Storage   Database
 ADDS
 Entra ID
 Threats
 Azure Security Services
 Azure
 Azure Policies
 Sentinel
 Defender for Cloud
 Monitor
 Log Analytics
 IT Environment
 - Network Security Group (NSG)  -   Azure Firewall  -   App GW with WAF  -   DDOS  -   Private Endpoint  -   TLS/SSL
 Network Security   Compute Security  - Bastion  -   Key Vault  -   Disk Encryption  -   Just In Time  -   Antimalware  -   Update Management
 Application and Data Security  - FrontDoor with WAF  -   API Management  -   Storage encryption  -   Storage SAS  -   Transparent Data Encryption  -   Dynamic Data Masking
 Identity Security  - MFA  -   Conditional Access  -   ID protection  -   Privileged ID Management  -   RBAC  -   Password Protection
 Identity Network   Infrastructure and Endpoint   Application and Data
 Metrics | Alerts | Network Watcher | VM Insights | Application Insights
 Log Ingestion | Log Archive | Table Transformation
 Data Connectors | Analytic Queries | Hunting, Incident Response | Automation
 Recommendations | Automatic Alerts | Workload Protection
 ``
 Tactics | Techniques | Tools
 Personas (bad actors)
 Persistence | Brute Force | Metasploit (e.g.)
 Remote Admins | Remote employees | External Developers | Customer’s clients | Anonymous attackers
 VNET  VMs
 
Feedback
 Was this page helpful?
 This layer brings a recommendation and reminder that threats may be mapped
 according to your organization's concerns regarding threats, regardless of the
 methodology or matrix-like Mitre Attack Matrix or Cyber Kill chain.
 Microsoft compliance
 Security baselines for Azure overview
 What is incident response? Plan and steps
 Azure Security benchmarks
 CIS Microsoft Azure Foundations Benchmark
 Cybersecurity framework | NIST
 Refer to the complete set of recommendations.
 Related links
 Community links
 Security checklist
 Security checklist
    Yes      No
Architecture strategies for securing a
 development lifecycle
 Applies to this Azure Well-Architected Framework Security checklist recommendation:
 SE:02   Align secure development lifecycle (SDL) throughout the software development lifecycle
 (SDLC) to ensure confidentiality, integrity, and availability of software and adopt a security-
 first mindset.
 Application code is the core of every workload. Embed security throughout the SDLC by
 integrating controls at multiple stages of development. The goal is to make sure design
 decisions don't introduce avoidable security gaps and that code and configuration choices
 don't result in exploitable vulnerabilities.
 This guide describes security best practices to protect application code and prevent vulnerable
 implementation and the introduction of compromised components. Extend the best practices
 to third-party and open-source components to reduce supply chain risk. The focus is not on
 the infrastructure layer.
 The guidance is grounded in SDL practices and assumes a foundational understanding of
 DevSecOps principles. It extends beyond application code to address the full software supply
 chain, including developer workstations, source repositories, build systems, and deployment
 environments.
 Terminology
 Term   Definition
 Common Vulnerabilities
 and Exposures (CVE)
 A publicly available database of known security vulnerabilities and exposures
 in software and hardware products.
 Defense-in-depth   A security strategy that uses multiple layers of protection to safeguard
 systems, so if one layer fails, others continue to provide security.
 ﾉ   Expand table
 ﾉ   Expand table
Term   Definition
 DevSecOps   An approach that integrates security practices into the DevOps process,
 emphasizing collaboration between development, security, and operations
 teams throughout the software lifecycle.
 Dynamic Application
 Security Testing (DAST)
 Security testing that analyzes applications during runtime to identify
 vulnerabilities by simulating real-world attack scenarios.
 Managed identity   An Azure feature that provides applications with an automatically managed
 identity in Microsoft Entra ID, eliminating the need to store credentials in
 code.
 Progressive exposure   A deployment strategy that gradually releases changes to subsets of users to
 minimize risk and contain potential issues.
 Security Development
 Lifecycle (SDL)
 A set of practices provided by Microsoft that supports security assurance and
 compliance requirements.
 Software development
 lifecycle (SDLC)
 A multistage, systematic process for developing software systems.
 Static Application
 Security Testing (SAST)
 Security testing that analyzes source code, bytecode, or binaries without
 executing the program to identify potential vulnerabilities.
 STRIDE   A threat modeling methodology that categorizes threats into six types:
 Spoofing, Tampering, Repudiation, Information disclosure, Denial of service,
 and Elevation of privilege.
 Supply chain security   Protection of the entire software supply chain, including third-party
 components, development tools, and processes from compromise or
 tampering.
 Threat modeling   A structured process for identifying, evaluating, and mitigating potential
 security threats to a system early in the design phase.
 During the earliest planning and architecture discussions,   define both functional and non-
 functional security requirements alongside business objectives . Overlay the architecture with
 security controls. Think about isolation boundaries, outside-in and inside-out access, and
 sensitivity levels of that applies to workload data. We recommend following the   Security
 checklist   diligently to develop the security dimension of the architecture. Also review
 architecture design patterns that support security .
 To keep the team accountable, security considerations and outcomes must be added directly
 into backlog items so they're designed and delivered as part of the product. For example,
 consider an application that supports critical user flows enabling users to upload and
 Think about security from day one
manipulate data. Security deliverables must address how users interact with the system
 (enforcing strong authentication and authorization) to ensure only permitted actions are
 allowed.
 Architects must explicitly document security trade-offs and formalize risk acceptance to ensure
 transparency and accountability. For example, a security decision might require measures to
 block OWASP vulnerabilities upfront. If stakeholders opt not to fund it, they must acknowledge
 and accept the resulting risk of application-layer attacks.
 Identify the security controls required to achieve your desired outcomes and leverage Azure's
 native capabilities where possible. For example, define a segmentation strategy using identity,
 network, and resource boundaries, and select web application firewalls (WAFs) such as Azure
 Front Door or Azure Application Gateway to protect the application. When a WAF is needed at
 ingress, use these managed services instead of replicating their functionality in custom
 application code.
 Technical considerations also include selecting only trusted frameworks, libraries, and supply
 chain software, sourced from verified providers. Third-party vendors must meet your security
 requirements and maintain a responsible disclosure plan, promptly reporting any security
 incidents. Maintain a list of approved and disallowed assets, and, where possible, enforce
 guardrails in development pipelines to prevent use of unapproved components. For approved
 dependencies, automated scanning helps detect vulnerabilities early and consistently.
 Decide how to store application secrets and pre-shared keys in a secure manner. Never store
 credentials or secrets in the source code repository. Use external tools, such as Azure Key Vault,
 so that even if the source code is exposed, attackers can't gain access. Where possible, avoid
 using secrets altogether, for example, by leveraging managed identities. For more guidance,
 see   Recommendations for managing application secrets .
 Threat modeling   helps you identify vulnerabilities, evaluate threats, and define mitigations early
 in the design phase. Start by defining the scope: set clear system boundaries and inventory
 your assets so you focus on what matters most. Gather detailed information about each
 component, including data flows and dependencies, and analyze each one from an attacker's
 perspective to determine how it could be exploited. Adopt an   assume breach   mindset—plan
 for control failures and apply defense-in-depth to limit impact.
 Choose technology options that support security
 Make threat modeling a design discipline
Use an industry methodology such as   STRIDE   to classify threats and drive mitigation decisions.
 Document every identified threat, the controls that prevent it, and the response plan if those
 controls fail. Define clear timelines and ownership to remediate vulnerabilities quickly so they
 don't remain unaddressed.
 Track threat modeling results and revisit them throughout the workload lifecycle. Update the
 model as the architecture evolves to ensure new features and changes don't introduce
 unmanaged risk.
 Refer to:   Microsoft Threat Modeling Tool
 Ensure the development team completes   formal, role-specific training in secure coding
 practices . For example, web and API developers should know how to prevent cross-site
 scripting (XSS), while back-end developers should understand how to mitigate risks such as
 SQL injection and other database-layer attacks. Require developers to complete this training
 before granting access to production source code. Reinforce these skills through internal peer
 code reviews, which promote accountability, knowledge sharing, and continuous improvement.
 Make security testing a core engineering discipline. Establish a testing strategy that evaluates
 architecture, code, and runtime behavior continuously throughout the development lifecycle.
 Use a mix of architectural analysis, static and dynamic testing, dependency scanning, and
 automated guardrails.
 Use static application security testing (SAST) to detect vulnerabilities in code as developers
 write it. Complement this with dynamic application security testing (DAST) to evaluate the
 running application and simulate real-world attack scenarios.
 Integrate automated security scanning into build and integration workflows so that security
 becomes a quality gate. Scan dependencies and third-party components continuously, and
 treat vulnerable libraries as supply chain risks that require active management. Use linters and
 code analyzers to prevent sensitive data, such as credentials, from entering source control, and
 reinforce these protections with pipeline controls that detect and block secret exposure.
 Adopt industry standards as a way to boost confidence your security resilience. For more
 information, see the   Community resources   section of this article.
 Build secure coding expertise
 Use security testing as a strategic control
 Write just enough code
Every line of code increases your attack surface.   Prioritize reuse over reinvention . Use well-
 established frameworks and libraries that have already undergone security validation instead of
 duplicating functionality in custom code.
 Adopt a platform-first mindset. Use managed Azure services and PaaS capabilities whenever
 possible to offload heavy lifting to Azure, such as authentication, encryption, scaling, and
 ingress protection. The less custom security logic you write, the lower your long-term risk.
 When you do write code,   default to deny . Design authorization logic so that access is blocked
 unless explicitly allowed. Use allowlists for specific, approved entities, and ensure privileged
 operations succeed only when clearly authorized.
 Your development environment is part of your attack surface.   Protect developer workstations
 with the same rigor as production systems . This means enforce strong identity controls, apply
 network protections, and maintain disciplined patching. A compromised workstation can
 become a direct path into your codebase and build systems.
 Your   source code repository is a critical asset . Grant access on a least-privilege, need-to-know
 basis. Establish structured, security-focused code review processes with clear approval
 workflows tied to business justification. Strong governance over repositories and pipelines
 reduces the likelihood of tampering and limits the impact of a breach.
 Also, network access should be segmented so developers don't have direct access to
 production systems.
 Development tools can also help improve security by using IDE extensions that monitor code
 as it is written and scan local builds for vulnerabilities. Credentials must be protected by
 ensuring secrets are not stored in configuration files and by using credential managers when
 access to secrets is required.
 Developers should follow approved developer tools and use installations that are managed
 centrally. Development environments, such as GitHub Codespaces and Microsoft Dev Box, can
 enforce security by providing isolated, centrally managed workspaces.
 Tests should also be run in a controlled environment with only the minimum permissions
 necessary.
 Fortify developer environments
 Secure build and deployment pipelines
Build and deployment pipelines are prime targets. Attackers can tamper with your pipeline,
 inject malicious code, access secrets, or compromise downstream environments.
 Treat build agents as high-value assets. They have privileged access to source code and build
 pipelines, which makes them attractive targets.   Authenticate and authorize access strictly,
 segment them at the network level, and subject them to continuous security monitoring.
 Prefer Microsoft-hosted build agents over self-hosted ones to reduce operational risk and limit
 persistence, since they provide clean environments for each pipeline run. Custom agents
 increase management overhead and expand the attack surface.
 Secure build credentials and remove temporary artifacts to prevent leakage. Where possible,
 isolate build agents by restricting inbound access and allowing only controlled outbound
 communication.
 Start by maintaining clear visibility and control.   Keep an up-to-date inventory of all integrated
 components and dependencies , and regularly verify that what runs in the pipeline matches
 what is approved.   Only use pipeline tasks and extensions from trusted, validated sources ,
 recognizing that they execute with privileged access.
 Protect credentials by eliminating hard-coded secrets and favoring managed identities and
 secure secret stores.   Segment pipeline stages to reduce unnecessary exposure   of sensitive
 assets and limit lateral movement if a stage is compromised.
 Environment isolation is equally important.   Strictly separate production and non-production
 systems , avoid using production data in lower environments without equivalent protections,
 and prevent direct connectivity that could allow a breach to spread. Control risk through
 progressive exposure.   Release changes gradually, using feature flags or staged rollouts , so
 that if a vulnerability surfaces, you contain the impact. Design your pipelines to support both
 regular and emergency deployments. Security fixes often require rapid response, and your
 process should allow quick roll-forward or rollback without compromising system stability.
 Establish clear communication and approval procedures to accelerate emergency changes
 responsibly.
 > [!NOTE]
 Always prioritize security fixes over convenience. But never compromise quality or
 introduce regressions. If you need to accelerate a fix through an emergency pipeline,
 assess which automated tests can be safely bypassed. Consider the tradeoff between each
 test's value and its execution time. For example, unit tests are quick and important, while
 integration or end-to-end tests may take longer but still provide critical coverage. Make
 these decisions intentionally to balance speed with confidence in the fix.
Production is the   last line of defense   for protecting developer code before it reaches users.
 Teams should maintain a record of the   golden image   deployed to production and keep a
 catalog of all deployed assets and their versions to support troubleshooting, incident response,
 and vulnerability management. It also can influence configuration drift mechanisms.
 Automated checks against published CVEs help identify outdated or risky components quickly.
 Development environments shouldn't have direct production access. That access should be
 restricted. Also, regularly rotate secrets and certificates, and conduct security-focused exercises
 such as tabletop simulations and red-teaming to validate defenses.
 Protecting code is an ongoing responsibility . The SDLC is iterative, and requirements evolve,
 so practices from earlier phases must continue to be applied and reinforced over time.
 Keep all software, libraries, and infrastructure components up to date with timely security
 patches. Continuously assess and improve your processes by incorporating lessons from code
 reviews, feedback, incident investigations, and emerging threats. Promptly integrate fixes from
 production issues back into the development lifecycle to prevent recurrence.
 Decommission legacy assets that are no longer in use to reduce the attack surface and simplify
 maintenance. Regularly refine secure coding practices to stay ahead of evolving threats,
 ensuring your security posture remains strong and resilient throughout the entire lifecycle.
 Microsoft Security Development Lifecycle (SDL) recommends secure practices that you can
 apply to your development lifecycle. For more information, see   Microsoft Security
 Development Lifecycle   .
 Defender for DevOps and the SAST tools are included as part of GitHub Advanced Security or
 Azure DevOps. These tools can help you track a security score for your organization.
 Follow the Azure security recommendations that are described in these resources:
 Design secure applications on Azure
 Develop secure applications on Azure
 Deploy secure applications on Azure
 Protect code in production
 Protect code from development to decomission
 Azure facilitation
Secure development best practices on Azure
 Training: Learn how Microsoft supports secure software development as part of a
 cybersecurity solution
 To find credentials in source code, consider using tools like   GitHub Advanced Security   and
 OWASP source code analysis tools   .
 Validate the security of any open-source code in your application. These free tools and
 resources can help you with your assessment:
 Mend Bolt
 npm-audit
 OWASP Dependency-Check
 GitHub Dependabot
 Microsoft Security DevOps Azure DevOps extension
 OWASP Secure Coding Practices
 OWASP Top Ten
 Architecture design patterns that support security
 Design secure applications on Azure
 Deploy secure applications on Azure
 Develop secure applications on Azure
 Microsoft Security Development Lifecycle
 Recommendations for building a segmentation strategy
 Recommendations for hardening resources
 Recommendations for managing application secrets
 Recommendations for security testing
 Recommendations for threat analysis
 Secure development best practices on Azure
 Training: Learn how Microsoft supports secure software development as part of a
 cybersecurity solution
 Use platform as a service (PaaS) options
 Refer to the complete set of recommendations.
 Community links
 Related links
 Security checklist
Last updated on   03/19/2026

---
## 🔗 Related Context Links

* **Framework Index**: [WAF README](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)
* **Agent Prompts**: [WAF Agent Prompts](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/prompts.md)
