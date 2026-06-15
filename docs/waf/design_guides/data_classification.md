---
title: "Security checklist"
date: "10/27/2025"
source_range: "L6666-L8614"
---

# Security checklist

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L6666-L8614)

 Security checklist
Recommendations for data classification
 Article   •   11/14/2023
 Applies to Azure Well-Architected Framework Security checklist recommendation:
 SE:03   Classify and consistently apply sensitivity labels on all workload data and systems
 involved in data processing. Use classification to influence workload design,
 implementation, and security prioritization.
 This guide describes the recommendations for data classification. Most workloads store
 various types of data. Not all data is equally sensitive. Data classification helps you
 categorize data based on its sensitivity level, information type, and scope of compliance
 so you can apply the correct level of protection. Protection includes access controls,
 retention policies for different information types, and so on. While the actual security
 controls based on data classification are out of scope for this article, it provides
 recommendations for categorizing data based on the preceding criteria set by your
 organization.
 Definitions
 Term   Definition
 Classification   A process to categorize workload assets by sensitivity levels, information type,
 compliance requirements, and other criteria provided by the organization.
 Metadata   An implementation for applying taxonomy to assets.
 Taxonomy   A system to organize classified data by using an agreed upon structure. Typically, a
 hierarchical depiction of data classification. It has named entities that indicate
 categorization criteria.
 Data classification is a crucial exercise that often drives building a system of record and
 its function. Classification also helps you correctly size security assurances and helps the
 triage team expediate discovery during incident response. A prerequisite to the design
 process is to clearly understand whether data should be treated as confidential,
 restricted, public, or any other sensitivity classification. It's also essential to determine
 the locations where data is stored, because the data might be distributed across
 multiple environments.
 Key design strategies
Data discovery is necessary to locate the data. Without that knowledge, most designs
 adopt a middle-ground approach, which might or might not serve the security
 requirements. Data can be overprotected, resulting in cost and performance
 inefficiencies. Or it might not be protected enough, which adds to the attack surface.
 Data classification is often a cumbersome exercise. There are tools available that can
 discover data assets and suggest classifications. But don't just rely on tooling. Have a
 process in place where team members diligently do the exercises. Then use tooling to
 automate when that's practical.
 Along with these best practices, see   Create a well-designed data classification
 framework .
 Taxonomy   is a hierarchical depiction of data classification. It has named entities that
 indicate the categorization criteria.
 In general, there isn't a universal standard for classification or for defining taxonomy. It's
 driven by an organization's motivation for protecting data. Taxonomy might capture
 compliance requirements, promised features for the workload users, or other criteria
 driven by business needs.
 Here are some example classification labels for sensitivity levels, information type, and
 scope of compliance.
 Sensitivity   Information type   Scope of
 compliance
 Public, General, Confidential,
 Highly Confidential, Secret,
 Top Secret, Sensitive
 Financial, Credit Card, Name, Contact Info,
 Credentials, Banking, Networking, SSN, Health
 fields, Date of Birth, Intellectual Property,
 personal data
 HIPAA, PCI,
 CCPA, SOX, RTB
 As a workload owner, rely on your organization to provide you with a well-defined
 taxonomy. All workload roles must have a shared understanding of the structure,
 nomenclature, and definition of the sensitivity levels. Don't define your own
 classification system.
 Most organizations have a diverse set of labels.
 Understand organization-defined taxonomy
 Define the classification scope
Clearly identify which data assets and components are in-scope and out-of-scope for
 each sensitivity level. You should have a clear objective on the outcome. The objective
 could be quicker triage, accelerated disaster recovery, or regulatory audits. When you
 clearly understand the objectives, it ensures you correctly size your classification efforts.
 Start with these simple questions and expand as necessary based on your system
 complexity:
 What's the origin of data and information type?
 What's the expected restriction based on access? For example, is it public
 information data, regulatory, or other expected use cases?
 What's the data footprint? Where is data stored? How long should the data be
 retained?
 Which components of the architecture interact with the data?
 How does the data move through the system?
 What information is expected in the audit reports?
 Do you need to classify preproduction data?
 If you have an existing system, take inventory of all data stores and components that are
 in scope. On the other hand, if you're designing a new system, create a data flow
 
 Take inventory of your data stores
dimension of the architecture and have an initial categorization per taxonomy
 definitions. Classification applies to the system as a whole. It's distinctly different from
 classifying configuration secrets and nonsecrets.
 Be granular and explicit when defining the scope. Suppose your data store is a tabular
 system. You want to classify sensitivity at the table level or even the columns within the
 table. Also, be sure to extend classification to nondata store components that might be
 related or have a part in processing the data. For example, have you classified the
 backup of your highly sensitive data store? If you're caching user-sensitive data, is the
 caching data store in scope? If you use analytical data stores, how is the aggregated
 data classified?
 Classification should influence your architectural decisions. The most obvious area is
 your segmentation strategy, which should consider the varied classification labels.
 For example, the labels influence the traffic isolation boundaries. There might be critical
 flows where end-to-end transport layer security (TLS) is required, while other packets
 can be sent over HTTP. If there are messages transmitted over a message broker, certain
 messages might need to be signed.
 For data at rest, the levels will affect the encryption choices . You might choose to
 protect highly sensitive data through double encryption. Different application secrets
 might even require control with varied levels of protection. You might be able to justify
 storing secrets in a hardware security module (HSM) store, which offers higher
 restrictions. Compliance labels also dictate decisions about the right protection
 standards. For example, The PCI-DSS standard mandates the use of FIPS 140-2 Level 3
 protection, which is available only with HSMs. In other cases, it might be acceptable for
 other secrets to be stored in a regular secret management store.
 If you need to protect data in use, you might want to incorporate confidential compute
 in the architecture.
 Classification information should move with the data as it transitions through the
 system   and across components of the workload. Data labeled as confidential should be
 treated as confidential by all components that interact with it. For example, be sure to
 protect personal data by removing or obfuscating it from any kind of application logs.
 Define your scope
 Design according to classification labels
Classification impacts the design of your report   in the way data should be exposed. For
 example, based on your information type labels, do you need to apply a data masking
 algorithm for obfuscation as a result of the information type label? Which roles should
 have visibility into the raw data versus masked data? If there are any compliance
 requirements for reporting, how is data mapped to regulations and standards? When
 you have this understanding, it's easier to demonstrate compliance with specific
 requirements and generate reports for auditors.
 It also impacts the data lifecycle management operations, such as data retention and
 decommissioning schedules.
 There are many ways to apply taxonomy labels to the identified data. Using a
 classification schema with metadata is the most common way to indicate the labels.
 Standardization through schema makes sure that reporting is accurate, minimizes
 chances of variation, and avoids the creation of custom queries. Build automated checks
 to catch invalid entries.
 You can apply labels manually, programmatically, or use a combination of both. The
 architecture design process should include design of the schema. Whether you have an
 existing system or are building a new one, when applying labels, maintain consistency in
 the key/value pairs.
 Keep in mind that not all data can be clearly classified. Make an explicit decision about
 how the data that can't be classified should be represented in reporting.
 The actual implementation depends on the type of resources. Certain Azure resources
 have built-in classification systems. For example, Azure SQL Server has a classification
 engine, supports dynamic masking, and can generate reports based on metadata. Azure
 Service Bus supports including a message schema that can have attached metadata.
 When you design your implementation, evaluate the features supported by the platform
 and take advantage of them. Make sure metadata used for classification is isolated and
 stored separately from the data stores.
 There are also specialized classification tools that can detect and apply labels
 automatically. These tools are connected to your data sources. Microsoft Purview has
 autodiscover capabilities. There are also third-party tools that offer similar capabilities.
 The discovery process should be validated through manual verification.
 Review data classification regularly . Classification maintenance should be built into
 operations, otherwise stale metadata can lead to erroneous results for the identified
 objectives and compliance issues.
 Apply taxonomy for querying
Tradeoff : Be mindful of the cost tradeoff on tooling. Classification tools require
 training and can be complex.
 Ultimately, classification must roll up to the organization through central teams. Get
 input from them about the expected report structure. Also, take advantage of
 centralized tools and processes to have organizational alignment and also alleviate
 operational costs.
 Microsoft Purview unifies Azure Purview and Microsoft Purview solutions to provide
 visibility into data assets throughout your organization. For more information, see   What
 is Microsoft Purview?
 Azure SQL Database, Azure SQL Managed Instance, and Azure Synapse Analytics offer
 built-in classification features. Use these tools to discover, classify, label, and report the
 sensitive data in your databases. For more information, see   Data discovery and
 classification .
 This example builds on the Information Technology (IT) environment established in the
 security baseline (SE:01) . The example diagram below shows data stores where data is
 classified.
 Azure facilitation
 Example
1.   Data stored on databases and disks should only be accessible to a few users, such
 as Administrators, Database administrators. Then, it's usual that common users or
 customers' final clients have access only to layers that are exposed to the internet,
 such as applications or jump boxes.
 2.   Applications communicate with the databases or data stored on disks, such as
 object storage or file servers.
 3.   In some cases, data might be stored in an on-premises environment and the public
 cloud. Both need to be classified consistently.
 4.   In an operator use case, remote administrators need access jump boxes on the
 cloud or a virtual machine running the workload. Access permissions should be
 given as per the data classification labels.
 On-premises
 Routers   Firewalls   DNS
 Azure
 VPN/ER   PiP
 Workstations   VMs   Servers   File Servers   Databases
 Web Apps
 Az Storage  (Blob or File)  Relational  Database
 ADDS
 Entra ID
 Threats
 Azure Security Services
 Azure
 Sentinel
 Defender for Cloud
 Monitor
 Log Analytics
 IT Environment
 - Network Security Group (NSG)  -   Azure Firewall  -   App GW with WAF  -   DDOS  -   Private Endpoint  -   TLS/SSL
 Network  Security
 Identity Network   Infrastructure and Endpoint   Application and Data
 ``
 VNET
 VMs
 Identity  Security   - MFA  -   Conditional Access  -   ID protection  -   Privileged ID Management  -   RBAC  -   Password Protection
 No-SQL  Database
 VMs
 Purview
  Purview (Compliance)
 VM Disk
 Data  warehouse
 Azure Policies
 Compute  Security   - Bastion  -   Key Vault  -   Disk Encryption  -   Just In Time  -   Antimalware  -   Update Management
 Application and  Data Security   - FrontDoor with WAF  -   API Management  -   Storage encryption  -   Storage SAS  -   Transparent Data Encryption  -   Dynamic Data Masking
 Metrics | Alerts | Network Watcher | VM Insights | Application Insights
 Log Ingestion | Log Archive | Table Transformation
 Data Connectors | Analytic Queries | Hunting | Incident Response | Automation
 Recommendations | Automatic Alerts | Workload Protection
 Information Protection
 1 7 4
 2
 6
 5
 3
 8
 8
 8
 9
 10
 5
 5
 Tactics | Techniques | Tools
 Personas (bad actors)
 Persistence | Brute Force | Metasploit (e.g.)
 Remote Admins | Remote employees | External Developers | Customer’s clients | Anonymous attackers
 
5.   Data moves through the virtual machines to the backend databases and data
 should be treated with the same level of confidentiality throughout the traversal
 points.
 6.   Workloads store data directly in virtual machine disks. Those disks are in scope for
 classification.
 7.   In a hybrid environment, different personas may access workloads on-premises
 through different mechanisms to connect to different data storage technologies or
 databases. Access must be granted as per the classification labels.
 8.   The on-premises servers connect to important data that need to be classified and
 protected such as file servers, object storage, and different types of databases,
 such as relational, no-SQL, and data warehouse.
 9.   Microsoft Purview Compliance provides a solution to classify files and emails.
 10.   Microsoft Defender for Cloud provides a solution that helps your company to track
 compliance in your environment, including many of your services used to store
 data, mentioned in these se cases above.
 Cloud Adoption Framework provides guidance for central teams about how to classify
 data so that workload teams can follow the organizational taxonomy.
 For more information, see   What is data classification? - Cloud Adoption Framework .
 Data classification and sensitivity label taxonomy - Microsoft Service Assurance
 Create a well-designed data classification framework - Microsoft Service Assurance
 Refer to the complete set of recommendations.
 Organizational alignment
 Related links
 Next step
 Security checklist
Architecture strategies for building a
 segmentation strategy
 09/25/2025
 Applies to Well-Architected Framework Security checklist recommendation:
 SE:04   Create intentional segmentation and perimeters in your architecture design and the
 workload’s footprint on the platform. The segmentation strategy must include networks,
 roles and responsibilities, workload identities, and resource organization.
 A segment is a logical section of your solution that needs to be secured as one unit. A
 segmentation strategy defines how one unit should be separated from other units with its own
 set of security requirements and measures.
 This guide describes the recommendations for   building a unified segmentation strategy .
 Using perimeters and isolation boundaries in workloads, you can design a security approach
 that works for you.
 Definitions
 Term   Definition
 Containment   A technique to contain the blast radius if an attacker gains access to a segment.
 Least-privilege
 access
 A Zero Trust principle that aims at minimizing a set of permissions to complete a
 job function.
 Perimeter   The trust boundary around a segment.
 Resource
 organization
 A strategy to group related resources by flows within a segment.
 Role   A set of permissions needed to complete a job function.
 Segment   A logical unit that's isolated from other entities and protected by a set of security
 measures.
 The concept of segmentation is commonly used for networks. However, the same underlying
 principle can be used throughout a solution, including segmenting resources for management
 purposes and access control.
 ﾉ   Expand table
 ﾉ   Expand table
Segmentation helps you   design a security approach that applies defense in depth   based on
 the principles of the Zero Trust model. Ensure that an attacker who breaches one network
 segment can't gain access to another by segmenting workloads with different identity controls.
 In a secure system, identity and network attributes block unauthorized access and hide the
 assets from being exposed. Here are some examples of segments:
 Subscriptions that isolate workloads of an organization
 Resource groups that isolate workload assets
 Deployment environments that isolate deployment by stages
 Teams and roles that isolate job functions related to workload development and
 management
 Application tiers that isolate by workload utility
 Microservices that isolate one service from another
 Consider these key elements of segmentation to make sure you're building a comprehensive
 defense in depth strategy:
 The   boundary or perimeter   is the entry edge of a segment where you apply security
 controls. Perimeter controls should block access to the segment unless explicitly allowed.
 The goal is to prevent an attacker from breaking through the perimeter and gaining
 control of the system. For example, an application tier might accept an end user's access
 token when it processes a request. But the   data   tier might require a different access token
 that has a specific permission, which only the application tier can request.
 Containment   is the exit edge of a segment that prevents lateral movement in the system.
 The goal of containment is to minimize the effect of a breach. For example, an Azure
 virtual network might be used to configure routing and network security groups to only
 allow traffic patterns that you expect, avoiding traffic to arbitrary network segments.
 Isolation   is the practice of grouping entities with similar assurances together to protect
 them with a boundary. The goal is ease of management and the containment of an attack
 within an environment. For example, you might group the resources that relate to a
 specific workload into one Azure subscription, and then apply access control so that only
 specific workload teams can access the subscription.
 It's important to note the distinction between perimeters and isolation. Perimeter refers to the
 points of location that should be checked. Isolation is about grouping. Actively contain an
 attack by using these concepts together.
 Isolation doesn't mean creating silos in the organization.   A unified segmentation strategy
 provides alignment between the technical teams and sets clear lines of responsibility.   Clarity
 reduces the risk of human error and automation failures that can lead to security
 vulnerabilities, operational downtime, or both. Suppose a security breach is detected in a
component of a complex enterprise system. It's important that everyone understands who's
 responsible for that resource so that the appropriate person is included in the triage team. The
 organization and stakeholders can quickly identify how to respond to different kinds of
 incidents by creating and documenting a good segmentation strategy.
 Tradeoff : Segmentation introduces complexity because there's overhead in
 management. There's also a tradeoff in cost. For example, more resources are provisioned
 when deployment environments that run side by side are segmented.
 Risk : Micro-segmentation beyond a reasonable limit loses the benefit of isolation.
 When you create too many segments, it becomes difficult to identify points of
 communication or to allow for valid communication paths within the segment.
 Various identities such as people, software components, or devices access workload segments.
 Identity is a perimeter that should be the primary line of defense to   authenticate and
 authorize access across isolation boundaries , regardless of where the access request
 originates. Use identity as a perimeter to:
 Assign access by role.   Identities only need access to the segments required to do their
 job. Minimize anonymous access by understanding the roles and responsibilities of the
 requesting identity so that you know the entity that's requesting access to a segment and
 for what purpose.
 An identity might have different access scopes in different segments. Consider a typical
 environment setup, with separate segments for each stage. Identities associated with the
 developer role have read-write access to the development environment. As the
 deployment moves to staging, those permissions are curbed. By the time the workload is
 promoted to production, scope for developers is reduced to read-only access.
 Consider application and management identities separately.   In most solutions, users
 have a different level of access than developers or operators. In some applications, you
 might use different identity systems or directories for each type of identity. Consider
 using access scopes and creating separate roles for each identity.
 Assign least-privilege access.   If the identity is allowed access, determine the level of
 access. Start with the least privilege for each segment and broaden that scope only when
 needed.
 Establish identity as the primary security perimeter
By applying the least privilege, you limit the negative effects if the identity is ever
 compromised. If access is limited by time, the attack surface is reduced further. Time-
 limited access is especially applicable to critical accounts, such as administrators or
 software components that have a compromised identity.
 Tradeoff : The performance of the workload can be affected by identity perimeters.
 Verifying each request explicitly requires extra compute cycles and extra network IO.
 Role-based access control (RBAC) also results in management overhead. Keeping track of
 identities and their access scopes can become complex in role assignments. The
 workaround is to assign roles to security groups instead of individual identities.
 Risk : Identity settings can be complex. Misconfigurations can affect the reliability of
 the workload. For example, suppose there's a misconfigured role assignment that's denied
 access to a database. The requests start failing, eventually causing reliability issues that
 can't otherwise be detected until runtime.
 For information about identity controls, see   Identity and access management .
 In contrast to network access controls, identity validates access control at access time. It's
 highly recommended to conduct regular access review and require an approval workflow to
 obtain privileges for critical impact accounts. For example, see   Identity segmentation patterns .
 Identity perimeters are network agnostic while network perimeters augment identity but never
 replace it. Network perimeters are established to control blast radius, block unexpected,
 prohibited, and unsafe access, and obfuscate workload resources.
 While the primary focus of the identity perimeter is least privilege, you should assume there
 will be a breach when you're designing the network perimeter.
 Create software-defined perimeters in your networking footprint using Azure services and
 features. When a workload (or parts of a given workload) is placed into separate segments, you
 control traffic from or to those segments to secure communication paths . If a segment is
 compromised, it's contained and prevented from laterally spreading through the rest of your
 network.
 Think like an attacker to achieve a foothold within the workload and establish controls to
 minimize further expansion. The controls should detect, contain, and stop attackers from
 Enhance with networking as a perimeter
gaining access to the entire workload. Here are some examples of network controls as a
 perimeter:
 Define your edge perimeter between public networks and the network where your
 workload is placed. Restrict line of sight from public networks to your network as much as
 possible.
 Implement demilitarized zones (DMZs) in front of the application with proper controls via
 firewalls.
 Create micro-segmentation within your private network by grouping parts of the
 workload into separate segments. Establish secure communication paths between them.
 Create logical boundaries based on intent. For example, place services that participate in
 the same user flow in a boundary that has rules on incoming and outgoing traffic as a
 whole. Or, segment workload functional networks from operational networks.
 For common patterns related to networking segmentation, see   Networking segmentation
 patterns .
 Tradeoff : Network security controls are often expensive because they're included with
 the premium SKUs. Configuring rules on firewalls often results in overwhelming complexity
 requiring broad exceptions.
 Private connectivity changes architectural design, often adding more components such as
 jump boxes for private access to compute nodes.
 Because network perimeters are based on control points, or hops, on the network, each
 hop can be a potential point of failure. These points can have an effect on the reliability of
 the system.
 Risk : Network controls are rule-based and there's a significant chance of
 misconfiguration, which is a reliability concern.
 For information about network controls, see   Networking and connectivity .
 Segmentation that prevents confusion and security risks is achieved by   clearly defining lines of
 responsibility   within a workload team.
 Document and share roles and functions to create consistency and facilitate communication.
 Designate groups or individual roles that are responsible for key functions. Consider the built-
 in roles in Azure before creating custom roles for objects.
 Define roles and clear lines of responsibility
Consider consistency while accommodating several organizational models when assigning
 permissions for a segment. These models can range from a single centralized IT group to
 mostly independent IT and DevOps teams.
 Risk : Membership of groups can change over time as employees join or leave teams
 or change roles. Management of roles across segments can result in management
 overhead.
 Segmentation allows you to   isolate workload resources from other parts of the organization
 or even within the team. Azure constructs, such as management groups, subscriptions,
 environments, and resource groups, are ways of organizing your resources that promote
 segmentation. Here are some examples of resource-level isolation:
 Polyglot persistence involves a combination of data storing technologies instead of a
 single database system to support segmentation. Use polyglot persistence for separation
 by various data models, separation of functionalities such as data storage and analytics,
 or to separate by access patterns.
 Allocate one service for each server when organizing your compute. This level of isolation
 minimizes complexity and can help contain an attack.
 Azure provides built-in isolation for some services, for example separation of compute
 from storage. For other examples, see   Isolation in the Azure public cloud .
 Tradeoff : Resource isolation might result in an increase in total cost of ownership
 (TCO). For data stores, there might be added complexity and coordination during disaster
 recovery.
 Certain Azure services are available for use in implementing a segmentation strategy, as
 outlined in the following sections.
 Azure RBAC supports segmentation by isolating access by job function. Only certain actions are
 allowed for certain roles and scopes. For example, job functions that only need to observe the
 system can be assigned reader permissions versus contributor permissions that allow the
 identity to manage resources.
 Organize resources to promote segmentation
 Azure facilitation
 Identity
For more information, see   Best practices for RBAC .
 Virtual networks : Virtual networks provide network-level containment of resources without
 adding traffic between two virtual networks. Virtual networks are created in private address
 spaces within a subscription
 Network security groups (NSG): An access control mechanism for controlling traffic between
 resources in virtual networks and external networks, such as the internet. Implement user-
 defined routes (UDR) to control the next hop for traffic. NSGs can take your segmentation
 strategy to a granular level by creating perimeters for a subnet, a virtual machine (VM), or a
 group of VMs. For information about possible operations with subnets in Azure, see   Subnets .
 Application security groups (ASGs) : ASGs allow you to group a set of VMs under an application
 tag and define traffic rules that are then applied to each of the underlying VMs.
 Azure Firewall : A cloud-native service, which can be deployed in your virtual network or
 in   Azure Virtual WAN   hub deployments. Use Azure Firewall to filter traffic flowing between
 cloud resources, the internet, and on-premises resources. Use Azure Firewall or   Azure Firewall
 Manager   to create rules or policies that allow or deny traffic using layer 3 to layer 7 controls.
 Filter internet traffic using Azure Firewall and third parties by directing traffic through third-
 party security providers for advanced filtering and user protection. Azure supports network
 virtual appliance deployment, which helps segmentation from third-party firewalls.
 Traffic analytics : Traffic analytics is a feature of Azure Network Watcher that enables continuous
 visibility into network segmentation by analyzing and enriching virtual network flow logs. This
 visibility allows teams to validate segmentation policies. It also ensures that traffic remains
 confined to intended segments and enables quick detection of any violations or unexpected
 Networking
 
lateral movement. By enriching flow data with context from network configurations and
 security controls, you can gain deeper insight into network behavior. Integrating traffic
 analytics helps actively monitor and enforce segmentation boundaries, refine micro-
 segmentation strategies, and maintain least-privilege access. This integration strengthens the
 Zero Trust deployment.
 Here are some common patterns for segmenting a workload in Azure. Choose a pattern based
 on your needs.
 This example builds on the Information Technology (IT) environment established in the   security
 baseline (SE:01) . The diagram below shows segmentation at the management group level done
 by an organization.
 Example
 Management Group #1
 Azure Subscrip on #1
 Azure Subscrip on #2
 PRODUCTION | Workload A
 DEVELOPMENT | Workload B
 Entra ID (Tenant #1)
 Management Group #2
 Azure Subscrip on #3
 Resource Group #2 Resource Group #1
 PRODUCTION   DEVELOPMENT
 Entra ID (Tenant #2)
 Workload A   Workload B
 1
 2
 3
 4  

 Identity segmentation patterns
One way to organize security groups is by job title like software engineer, database
 administrator, site reliability engineer, quality assurance engineer, or security analyst. This
 approach involves   creating security groups for your workload team   based on their roles,
 without considering the work that needs to be accomplished. Grant security groups RBAC
 permissions, standing or just in time (JIT), according to their responsibilities in the workload.
 Assign human and service principles to security groups based on their as-needed access.
 Membership is highly visible at the role assignment level, making it easy to see what a   role   has
 access to. Each person is usually a member of only one security group, which makes
 onboarding and offboarding easy. However, unless job titles overlap perfectly with
 responsibilities, title-based grouping isn't ideal for least-privilege implementation. You might
 end up combining implementation with function-based grouping.
 Function-based grouping is a security group organization method that reflects discrete work
 that needs to be accomplished, not taking into account your team structure. With this pattern,
 you   grant security groups RBAC permissions, standing or JIT as needed , according to their
 required function in the workload.
 Assign human and service principles to security groups based on their as-needed access.
 Where possible, use existing homogeneous groups as members of the function-based groups,
 such as those groups from pattern 1. Examples of function-based groups include:
 Production database operators
 Preproduction database operators
 Production certificate rotation operators
 Preproduction certificate rotation operators
 Production live-site/triage
 Preproduction all access
 This approach maintains the strictest least-privilege access and provides security groups where
 scope is evident, which makes it easy to audit memberships relative to job duties performed.
 Often a built-in Azure role exists to match this job function.
 However, membership is abstracted at least one layer, forcing you to go to the identity
 provider to understand who's in the group when looking from the resource perspective.
 Additionally, one person needs to have multiple memberships maintained for complete
 coverage. The matrix of overlapping security groups can be complex.
 Pattern 1: Job title-based grouping
 Pattern 2: Function-based grouping
Pattern 2 is recommended to make the access patterns the focus, not the organization chart.
 Organization charts and member roles sometimes change. Capturing your workload's identity
 and access management from a functional perspective allows you to abstract your team
 organization from the secure management of the workload.
 In this pattern, the workload is placed in a single virtual network using subnets to mark
 boundaries.   Segmentation is achieved using two subnets , one for database and one for web
 workloads. You must configure NSGs that allow Subnet 1 to only communicate with Subnet 2
 and Subnet 2 to only communicate with the internet. This pattern provides layer 3 level control.
 Networking segmentation patterns
 Pattern 1: Segmentation within a workload (soft boundaries)
 
 Pattern 2: Segmentation within a workload
This pattern is an example of platform-level segmentation. Workload c omponents are spread
 across multiple networks without peering between them . All communication is routed
 through an intermediary that serves as a public access point. The workload team owns all
 networks.
 Pattern 2 provides containment but has the added complexity of virtual network management
 and sizing. Communication between the two networks takes place over the public internet,
 which can be a risk. There's also latency with public connections. However, the two networks
 can be peered, breaking segmentation by connecting them to create a larger segment. Peering
 should be done when no other public endpoints are needed.
 Considerations   Pattern 1   Pattern 2
 Connectivity and
 routing: How each
 segment communicates
 System routing provides default
 connectivity to workload components.
 No external component can
 communicate with the workload.
 Within the virtual network, same as
 pattern 1.
 Between networks, the traffic goes
 over the public internet. There's no
 
 ﾉ   Expand table
Considerations   Pattern 1   Pattern 2
 direct connectivity between the
 networks.
 Network-level traffic
 filtering
 Traffic between the segments is
 allowed by default. Use NSGs or ASGs
 to filter traffic.
 Within the virtual network, same as
 pattern 1.
 Between the networks, you can filter
 both ingress and egress traffic
 through a firewall.
 Unintended open public
 endpoints
 Network interface cards (NICs) don't
 get public IPs. Virtual networks aren't
 exposed to internet API management.
 Same as pattern 1. Intended open
 public endpoint on one virtual
 network, which can be
 misconfigured to accept more traffic.
 Consider using   Azure Network Security Perimeter   to create logical boundaries around PaaS
 services with strict rules incoming and outgoing traffic. This pattern prevents data exfiltration
 to nonauthorized destinations, without requiring individual private endpoints for each service.
 Consider an Azure estate that contains multiple workloads and shared service components like
 hub virtual networks, firewalls, identity services, and security services like Microsoft Sentinel.
 Components throughout the estate should be grouped based on their functional areas,
 workloads, and ownership. For example, shared networking resources should be grouped
 Pattern 3: PaaS isolation
 Resource organization
 Organize Azure resources based on ownership responsibility
 
together into a single subscription and managed by a networking team. Components that are
 dedicated to individual workloads should be in their own segment and might be further
 divided based on application tiers or other organizational principles.
 Grant access to manage resources within individual segments by creating RBAC role
 assignments . For example, the cloud networking team might be granted administrative access
 to the subscription that contains their resources, but not to individual workload subscriptions.
 A good segmentation strategy makes it possible to easily identify the owners of each segment.
 Consider using Azure resource tags to annotate resource groups or subscriptions with the
 owner team.
 Grant appropriate access based on need by clearly defining segments for your resources.
 Consider the principle of least privilege when you define access control policies. It's important
 to distinguish between   control plane operations   (management of the resource itself) and   data
 plane operations   (access to the data stored by the resource). For example, suppose you have a
 workload that contains a database with sensitive information about employees. You might
 grant management access to some users that need to configure settings like database backups
 or users that monitor the performance of the database server. However, these users shouldn't
 be able to query the sensitive data stored in the database. Select permissions that grant the
 minimum scope needed for users to perform their duties. Regularly review role assignments for
 each segment and remove access that's no longer required.
 Isolation in the Azure public cloud
 Recommendations for RBAC
 Virtual networks overview
 ASGs
 Azure Firewall
 Firewall Manager overview
 Configure and review access control
 > [!NOTE]
 Some highly privileged roles, like the owner role in RBAC, give users the ability to grant
 other users access to a resource. Limit how many users or groups are assigned the owner
 role, and regularly review audit logs to ensure they only perform valid operations.
 Related links
Refer to the complete set of recommendations.
 Security checklist
 Security checklist
Recommendations for identity and
 access management
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Security checklist recommendation:
 SE:05   Implement strict, conditional, and auditable identity and access management (IAM)
 across all workload users, team members, and system components. Limit access
 exclusively to   as necessary . Use modern industry standards for all authentication
 and authorization implementations. Restrict and rigorously audit access that's not
 based on identity.
 This guide describes the recommendations for authenticating and authorizing identities
 that are attempting to access your workload resources.
 From a technical control perspective,   identity is always the primary perimeter . This
 scope doesn't just include the edges of your workload. It also includes individual
 components that are inside your workload. Typical identities include:
 Humans . Application users, admins, operators, auditors, and bad actors.
 Systems . Workload identities, managed identities, API keys, service principals, and
 Azure resources.
 Anonymous . Entities who haven't provided any evidence about who they are.
 Definitions
 Terms   Definition
 Authentication
 (AuthN)
 A process that verifies that an identity is who or what it says it is.
 Authorization
 (AuthZ)
 A process that verifies whether an identity has permission to perform a
 requested action.
 Conditional
 access
 A set of rules that allows actions based on specified criteria.
 IdP   An identity provider, like Microsoft Entra ID.
 Persona   A job function or a title that has a set of responsibilities and actions.
 Preshared keys   A type of secret that's shared between a provider and consumer and used
 through a secure and agreed upon mechanism.
Terms   Definition
 Resource identity   An identity defined for cloud resources that's managed by the platform.
 Role   A set of permissions that define what a user or group can do.
 Scope   Different levels of organizational hierarchy where a role is permitted to
 operate. Also a group of features in a system.
 Security principal   An identity that provides permissions. It can be a user, a group, or a service
 principal. Any group members get the same level of access.
 User identity   An identity for a person, like an employee or an external user.
 Workload identity   A system identity for an application, service, script, container, or other
 component of a workload that's used to authenticate itself to other services
 and resources.
 An identity provider (IdP) is a cloud-hosted service that stores and manages users as
 digital identities.
 Take advantage of the capabilities provided by a trusted IdP   for your identity and
 access management. Don't implement custom systems to replace an IdP. IdP systems
 are improved frequently based on the latest attack vectors by capturing billions of
 signals across multiple tenants each day. Microsoft Entra ID is the IdP for Azure cloud
 platform.
 Authentication is a process that verifies identities. The requesting identity is required to
 provide some form of verifiable identification. For example:
 A user name and password.
 > [!NOTE]
 An identity can be grouped with other, similar identities under a parent called a
 security principal . A security group is an example of a security principal. This
 hierarchical relationship simplifies maintenance and improves consistency. Because
 identity attributes aren't handled at the individual level, chances of errors are also
 reduced. In this article, the term   identity   is inclusive of security principals.
 The role of an identity provider
 Authentication
A preshared secret, like an API key that grants access.
 A shared access signature (SAS) token.
 A certificate that's used in TLS mutual authentication.
 As much as possible, the verification process should be handled by your IdP.
 Authorization is a process that allows or denies actions that are requested by the
 verified identity. The action might be operational or related to resource management.
 Authorization requires that you assign permissions to the identities, which you need to
 do by using the functionality provided by your IdP.
 To get a holistic view of the identity needs for a workload, you need to catalog the flows,
 workload assets, and personas, and the actions the assets and personas will perform.
 Your strategy must cover all use cases that handle   the flows that reach the workload or
 its components (outside-in access) and flows that reach out from the workload to
 other sources (inside-out access) .
 Each use case will probably have its own set of controls that you need to design with an
 assume-breach mindset. Based on the identity requirements of the use case or the
 personas, identify the conditional choices. Avoid using one solution for all use cases.
 Conversely, the controls shouldn't be so granular that you introduce unnecessary
 management overhead.
 You need to log the identity access trail. Doing so helps validate the controls, and you
 can use the logs for compliance audits.
 Outside-in access . Your identity design must authenticate all users that access the
 workload for various purposes. For example, an end user who accesses the
 application by calling APIs.
 At a granular level, components of the workload might also need access from
 outside. For example, an operator who needs access through the portal or access
 to the compute to run commands.
 Authorization
 Key design strategies
 Determine all identities for authentication
Both are examples of   user identities   that have different personas.
 Inside-out access . Your application will need to access other resources. For
 example, reading from or writing to the data platform, retrieving secrets from the
 secret store, and logging telemetry to monitoring services. It might even need to
 access third-party services. These access needs require   workload identity , which
 enables the application to authenticate itself against the other resources.
 The concept applies at the component level. In the following example, the
 container might need access to deployment pipelines to get its configuration.
 These access needs require   resource identity .
 All these identities should be authenticated by your IdP.
 Here's an example of how identity can be implemented in an architecture:
 Next, you need to know what each authenticated identity is trying to do so that those
 actions can be authorized. The actions can be divided by the type of access that they
 require:
 Data plane access . Actions that take place in the data plane cause data transfer for
 inside-out or outside-in access. For example, an application reading data from a
 
 Determine actions for authorization
database and writing data to a database, fetching secrets, or writing logs to a
 monitoring sink. At the component level, compute that's pulling or pushing images
 to or from a registry are considered data plane operations.
 Control plane access . Actions that take place in the control plane cause an Azure
 resource to be created, modified, or deleted. For example, changes to resource
 properties.
 Applications typically target data plane operations, while operations often access both
 control and data planes. To identify authorization needs, note the operational actions
 that can be performed on the resource. For information about the permitted actions for
 each resource, see   Azure resource provider operations .
 Based on the responsibility of each identity, authorize actions that should be permitted.
 An identity must not be allowed to do more than it needs to do . Before you set
 authorization rules, you need to have a clear understanding of who or what is making
 requests, what that role is allowed to do, and to what extent it can do it. Those factors
 lead to choices that combine identity, role, and scope.
 Consider a workload identity as an exmaple. The application must have data plane
 access to the database, so read and write actions to the data resource must be allowed.
 However, does the application need control plane access to the secret store? If the
 workload identity is compromised by a bad actor, what would the impact to the system
 be, in terms of confidentiality, integrity, and availability?
 A role is a   set of permissions   that's assigned to an identity. Assign roles that only allow
 the identity to complete the task, and no more. When user's permissions are restricted
 to their job requirements, it's easier to identify suspicious or unauthorized behavior in
 the system.
 Ask questions like these:
 Is read-only access enough?
 Does the identity need permissions to delete resources?
 Limiting the level of access that users, applications, or services have to Azure
 resources reduces the potential attack surface.   If you grant only the minimum
 permissions that are required to perform specific tasks, the risk of a successful attack or
 unauthorized access is significantly reduced. For example, security teams only need
 Provide role-based authorization
 Role assignment
read-only access to security attributes for all technical environments. That level is
 enough to assess risk factors, identify potential mitigations, and report on the risks.
 There are scenarios in which users need more access because of the organizational
 structure and team organization. There might be an overlap between various roles, or
 single users might perform multiple standard roles. In this case, use multiple role
 assignments that are based on the business function instead of creating a custom role
 for each of these users. Doing so makes the roles easier to manage.
 Avoid permissions that specifically reference individual resources or users.   Granular
 and custom permissions create complexity and confusion because they don't pass on
 the intention to new resources that are similar. This can create a complex legacy
 configuration that's difficult to maintain and negatively impact both security and
 reliability.
 Tradeoff : A granular access control approach enables better auditing and
 monitoring of user activities.
 A role also has an   associated scope . The role can operate at the allowed management
 group, subscription, resource group, or resource scope, or at another custom scope.
 Even if the identity has a limited set of permissions, widening the scope to include
 resources that are outside the identity's job function is risky. For example, read access to
 all source code and data can be dangerous and must be controlled.
 You assign roles to identities by using role-based access control (RBAC).   Always use IdP-
 provided RBAC   to take advantage of features that enable you to apply access control
 consistently and revoke it rigorously.
 Use built-in roles.   They're designed to cover most use cases. Custom roles are powerful
 and sometimes useful, but you should reserve them for scenarios in which built-in roles
 won't work. Customization leads to complexity that increases confusion and makes
 automation more complex, challenging, and fragile. These factors all negatively impact
 security.
 Grant roles that start with least privilege and add more based your operational or
 data access needs . Your technical teams must have clear guidance to implement
 permissions.
 If you want fine-grained control on RBAC, add conditions on the role assignment based
 on context, such as actions and attributes.
 Make conditional access choices
Don't give all identities the same level of access. Base your decisions on two main
 factors:
 Time . How long the identity can access your environment.
 Privilege . The level of permissions.
 Those factors aren't mutually exclusive. A compromised identity that has more privileges
 and unlimited duration of access can gain more control over the system and data or use
 that access to continue to change the environment. Constrain those access factors both
 as a preventive measure and to control the blast radius.
 Just in Time (JIT)   approaches provide the required privileges only when they're
 needed.
 Just Enough Access (JEA)   provides only the required privileges.
 Although time and privilege are the primary factors, there are other conditions that
 apply. For example, you can also use the device, network, and location from which the
 access originated to set policies.
 Use strong controls that filter, detect, and block unauthorized access , including
 parameters like user identity and location, device health, workload context, data
 classification, and anomalies.
 For example, your workload might need to be accessed by third-party identities like
 vendors, partners, and customers. They need the appropriate level of access rather than
 the default permissions that you provide to full-time employees. Clear differentiation of
 external accounts makes it easier to prevent and detect attacks that come from these
 vectors.
 Your choice of IdP must be able to provide that differentiation, provide built-in features
 that grant permissions based on the least privilege, and provide built-in threat
 intelligence. This includes monitoring of access requests and sign-ins. The Azure IdP is
 Microsoft Entra ID. For more information, see the   Azure facilitation section   of this article.
 Administrative identities introduce some of the highest impact security risks because the
 tasks they perform require privileged access to a broad set of these systems and
 applications. Compromise or misuse can have a detrimental effect on your business and
 its information systems. Security of administration is one of the most critical security
 areas.
 Critical impact accounts
Protecting privileged access against determined adversaries requires you to take a
 complete and thoughtful approach to isolate these systems from risks. Here are some
 strategies:
 Minimize the number of critical impact accounts.
 Use separate roles   instead of elevating privileges for existing identities.
 Avoid permanent or standing access   by using the JIT features of your IdP. For
 break glass situations, follow an emergency access process.
 Use modern access protocols   like passwordless authentication or multifactor
 authentication. Externalize those mechanisms to your IdP.
 Enforce key security attributes by using   conditional access policies .
 Decommission administrative accounts   that aren't being used.
 Use a single identity across environments and associate a single identity with the user or
 principal. Consistency of identities across cloud and on-premises environments reduces
 human errors and the resulting security risks. Teams in both environments that manage
 resources need a consistent, authoritative source in order to meet security assurances.
 Work with your central identity team to ensure that identities in hybrid environments are
 synchronized.
 Risk : There's a risk associated with synchronizing high privilege identities. An
 attacker can get full control of on-premises assets, and this can lead to a successful
 compromise of a cloud account. Evaluate your synchronization strategy by filtering
 out accounts that can add to the attack surface.
 Access to identities must not last longer than the resources that the identities access.
 Ensure that you have a process for disabling or deleting identities when there are
 changes in team structure or software components.
 This guidance applies to source control, data, control planes, workload users,
 infrastructure, tooling, the monitoring of data, logs, metrics, and other entities.
 Establish an identity governance process   to manage the lifecycle of digital identities,
 high-privileged users, external/guest users, and workload users. Implement access
 reviews to ensure that when identities leave the organization or the team, their workload
 permissions are removed.
 Establish processes to manage the identity lifecycle
Application secrets like preshared keys should be considered vulnerable points in the
 system. In the two-way communication, if the provider or consumer is compromised,
 significant security risks can be introduced. Those keys can also be burdensome because
 they introduce operational processes.
 When you can, avoid using secrets   and consider using identity-based authentication for
 user access to the application itself, not just to its resources.
 The following list provides a summary of guidance. For more information, see
 Recommendations for application secrets .
 Treat these secrets as entities that can be dynamically pulled from a secret store.
 They shouldn't be hard coded in your application code, IaC scripts, deployment
 pipelines, or in any other artifact.
 Be sure that you have the   ability to revoke secrets .
 Apply operational practices that handle tasks like   key rotation and expiration .
 For information about rotation policies, see   Automate the rotation of a secret for
 resources that have two sets of authentication credentials   and   Tutorial: Updating
 certificate auto-rotation frequency in Key Vault .
 All code and scripts, pipeline tooling, and source control systems should be considered
 workload assets.   Access to writes should be gated   with automation and peer review.
 Read access to source code should be limited   to roles on a need-to-know basis. Code
 repositories must have versioning, and   security code reviews   by peers must be a regular
 practice that's integrated with the development lifecycle. You need to have a process in
 place that   scans resources regularly   and identifies the latest vulnerabilities.
 Use workload identities to grant access to resources from deployment environments,
 such as GitHub.
 One aspect of identity management is ensuring that the system is auditable. Audits
 validate whether assume-breach strategies are effective. Maintaining an audit trail helps
 you:
 Protect nonidentity based secrets
 Keep development environments safe
 Maintain an audit trail
Verify that identity is authenticated with strong authentication.   Any action must be
 traceable   to prevent repudiation attacks.
 Detect weak or missing authentication protocols   and get visibility into and
 insights about user and application sign-ins.
 Evaluate access from identities to the workload based on security and   compliance
 requirements   and consider user account risk, device status, and other criteria and
 policies that you set.
 Track progress or deviation   from compliance requirements.
 Most resources have data plane access. You need to know the identities that access
 resources and the actions that they perform. You can use that information for security
 diagnostics.
 For more information, see   Recommendations on security monitoring and threat analysis .
 We recommend that you always use modern authentication protocols that take into
 account all available data points and use conditional access.   Microsoft Entra ID
 provides identity and access management in Azure . It covers the management plane of
 Azure and is integrated with the data planes of most Azure services. Microsoft Entra ID
 is the tenant that's associated with the workload subscription. It tracks and manages
 identities and their allowed permissions and simplifies overall management to minimize
 the risk of oversight or human error.
 These capabilities natively integrate into the same Microsoft Entra identity and
 permission model for user segments:
 Microsoft Entra ID . Employees and enterprise resources.
 Microsoft Entra External ID . Partners.
 Azure AD B2C . Customers.
 Microsoft Entra federation compatibility list . Third-party federation solutions.
 You can use Microsoft Entra ID for authentication and authorization of custom
 applications via Microsoft Authentication Library (MSAL) or platform features, like
 authentication for web apps. It covers the management plane of Azure, the data planes
 of most of Azure services, and integration capabilities for your applications.
 You can stay current by visiting   What's new in Microsoft Entra ID .
 Azure facilitation
Tradeoff : Microsof Microsoft Entra ID is a single point of failure just like any
 other foundational service. There's no workaround until the outage is fixed by
 Microsoft. However, the rich feature set of Microsoft Entra outweighs the risk of
 using custom solutions.
 Azure supports open protocols like OAuth2 and OpenID Connect. We recommend that
 you use these standard authentication and authorization mechanisms instead of
 designing your own flows.
 Azure RBAC represents security principals in Microsoft Entra ID. All role assignments are
 done via Azure RBAC. Take advantage of built-in roles that provide most of the
 permissions that you need. For more information, see   Microsoft Entra built-in roles .
 Here are some use cases:
 By assigning users to roles, you can control access to Azure resources. For more
 information, see   Overview of role-based access control in Microsoft Entra ID .
 You can use Privileged Identity Management to provide time-based and approval-
 based role activation for roles that are associated with high-impact identities. For
 more information, see   What is Privileged Identity Management? .
 For more information about RBAC, see   Best practices for Azure RBAC .
 For information about attribute-based controls, see   What is Azure ABAC? .
 Microsoft Entra ID can handle your application's identity.   The service principal that's
 associated with the application can dictate its access scope.
 For more information, see   What are workload identities? .
 The service principal is also abstracted when you use a managed identity.   The
 advantage is that Azure manages all credentials for the application.
 Not all services support managed identities. If you can't use managed identities, you can
 use service principals. However, using service principals increases your management
 overhead. For more information, see   What are managed identities for Azure resources? .
 Azure RBAC
 Workload identity
The concept of   managed identities can be extended to Azure resources . Azure
 resources can use managed identities to authenticate themselves to other services that
 support Microsoft Entra authentication. For more information, see   Azure services that
 can use managed identities to access other services .
 Conditional access describes your policy   for an access decision. To use conditional
 access, you need to understand the restrictions that are required for the use case.
 Configure Microsoft Entra Conditional Access by setting up an access policy for that's
 based on your operational needs.
 For more information, see   Conditional access: Users, groups, and workload identities .
 Instead of granting permissions to specific users, assign access to groups in Microsoft
 Entra ID. If a group doesn't exist, work with your identity team to create one. You can
 then add and remove group members outside of Azure and make sure that permissions
 are current. You can also use the group for other purposes, like mailing lists.
 For more information, see   Secure access control using groups in Microsoft Entra ID .
 Microsoft Entra ID Protection can help you detect, investigate, and remediate identity-
 based risks. For more information, see   What is Identity Protection? .
 Threat detection can take the form of reacting to an alert of suspicious activity or
 proactively searching for anomalous events in activity logs. User and Entity Behavior
 Analytics (UEBA) in Microsoft Sentinel makes it easy to detect suspicious activities. For
 more information, see   Identify advanced threats with UEBA .
 On Azure,   don't synchronize accounts to Microsoft Entra ID that have high privileges
 in your existing Active Directory . This synchronization is blocked in the default
 Microsoft Entra Connect Sync configuration, so you only need to confirm that you
 haven't customized this configuration.
 Resource identity
 Conditional access policies
 Group access management
 Threat detection
 Hybrid systems
For information about filtering in Microsoft Entra ID, see   Microsoft Entra Connect Sync:
 Configure filtering .
 Enable diagnostic settings on Azure resources   to emit information that you can use as
 an audit trail. The diagnostic information shows which identities attempt to access which
 resources and the outcome of those attempts. The collected logs are sent to Azure
 Monitor.
 Tradeoff : Logging incurs costs because of the data storage that's used to store
 the logs. It also might cause a performance impact, especially on the code and on
 logging solutions that you add to the application.
 The following example shows an identity implementation. Different types of identities
 are used together to provide the required levels of access.
 Identity logging
 Example
 
System-managed identities . Microsoft Entra ID provides access to service data
 planes that don't face users, like Azure Key Vault and data stores. These identities
 also control access, via RBAC, to the Azure management plane for workload
 components, deployment agents, and team members.
 Workload identities . The application services in the Azure Kubernetes Service
 (AKS) cluster use workload identities to authenticate themselves to other
 components in the solution.
 Managed identities . System components in the client role use system-managed
 identities, including build agents.
 Human identities . User and operator authentication is delegated to Microsoft
 Entra ID or Microsoft Entra ID (native, B2B, or B2C).
 The security of preshared secrets is critical for any application. Azure Key Vault provides
 a secure storage mechanism for these secrets, including Redis and third-party secrets.
 A rotation mechanism is used to help ensure that secrets aren't compromised. Tokens
 for the Microsoft identity platform implementation of OAuth 2 and OpenID Connect are
 used to authenticate users.
 Azure Policy is used to ensure that identity components like Key Vault use RBAC instead
 of access policies. JIT and JEA provide traditional standing permissions for human
 operators.
 Access logs are enabled across all components via Azure Diagnostics, or via code for
 code components.
 Tutorial: Automate the rotation of a secret for resources that have two sets of
 authentication credentials
 Tutorial: Updating certificate auto-rotation frequency in Key Vault
 What's new in Microsoft Entra ID?
 Microsoft Entra built-in roles
 Overview of role-based access control in Microsoft Entra ID
 What are workload identities?
 What are managed identities for Azure resources?
 Conditional access: Users, groups, and workload identities
 Microsoft Entra Connect Sync: Configure filtering
 Identity components
 Related links
Refer to the complete set of recommendations.
 Security checklist
 Security checklist
Recommendations for networking and
 connectivity
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Security checklist recommendation:
 SE:05   Isolate, filter, and control network traffic across both ingress and egress flows.
 Apply defense in depth principles by using localized network controls at all
 available network boundaries across both east-west and north-south traffic.
 This guide describes the recommendations for network design. The focus is on   security
 controls that can filter, block, and detect adversaries crossing network boundaries   at
 various depths of your architecture.
 You can strengthen your identity controls by implementing network-based access
 control measures. Along with identity-based access control, network security is a high
 priority for protecting assets. Proper network security controls can provide a defense-in-
 depth element that can help detect and contain threats, and prevent attackers from
 gaining entry into your workload.
 Definitions
 Term   Definition
 East-west traffic   Network traffic that moves within a trusted boundary.
 Egress flow   Outbound workload traffic.
 Hostile network   A network that isn't deployed as part of your workload. A hostile network
 is considered a threat vector.
 Ingress flow   Inbound workload traffic.
 Network filtering   A mechanism that allows or blocks network traffic based on specified
 rules.
 Network
 segmentation or
 isolation
 A strategy that divides a network into small, isolated segments, with
 security controls applied at the boundaries. This technique helps protect
 resources from hostile networks, such as the internet.
 Network
 transformation
 A mechanism that mutates network packets to obscure them.
 North-south traffic   Network traffic that moves from a trusted boundary to external networks
 that are potentially hostile, and vice versa.
Network security uses   obscurity to protect workload assets from hostile networks .
 Resources that are behind a network boundary are hidden until the boundary controls
 mark the traffic as safe to move forward. Network security design is built on three main
 strategies:
 Segment . This technique   isolates traffic on separate networks by adding
 boundaries . For example, traffic to and from an application tier passes a boundary
 to communicate with other tiers, which have different security requirements. Layers
 of segmentation actualize the defense-in-depth approach.
 The foremost security boundary is the   networking edge between your application
 and public networks . It's important to clearly define this perimeter so that you
 establish a boundary for isolating hostile networks. The controls on this edge must
 be highly effective, because this boundary is your first line of defense.
 Virtual networks provide a logical boundary. By design, a virtual network can't
 communicate with another virtual network unless the boundary has been
 intentionally broken through peering. Your architecture should take advantage of
 this strong, platform-provided security measure.
 You can also use other logical boundaries, such as carved-out   subnets within a
 virtual network . A benefit of subnets is that you can use them to group together
 resources that are within an isolation boundary and have similar security
 assurances. You can then configure controls on the boundary to filter traffic.
 Filter . This strategy helps ensure that   traffic that enters a boundary is expected,
 allowed, and safe . From a Zero-Trust perspective, filtering explicitly verifies all
 available data points at the network level. You can place rules on the boundary to
 check for specific conditions.
 For example, at the header level, the rules can verify that the traffic originates from
 an expected location or has an expected volume. But these checks aren't sufficient.
 Even if the traffic exhibits expected characteristics, the payload might not be safe.
 Validation checks might reveal an SQL injection attack.
 Transform .   Mutate packets at the boundary as a security measure.   For example,
 you can remove HTTP headers to eliminate the risk of exposure. Or you can turn
 off Transport Layer Security (TLS) at one point and reestablish it at another hop
 with a certificate that's managed more rigorously.
 Key design strategies
 Classify the traffic flows
The first step in classifying flows is to study a schematic of your workload architecture.
 From the schematic,   determine the intent and characteristics of the flow   with respect
 to the functional utility and operational aspects of your workload. Use the following
 questions to help classify the flow:
 If the workload needs to communicate with external networks, what should the
 required level of proximity to those networks be?
 What are the network characteristics of the flow, such as the expected protocol
 and the source and shape of the packets? Are there any compliance requirements
 at the networking level?
 There are many ways to classify traffic flows. The following sections discuss commonly
 used criteria.
 Public . A workload is public facing if its application and other components are
 reachable from the public internet. The application is exposed through one or
 more public IP addresses and public Domain Name System (DNS) servers.
 Private . A workload is private if it can only be accessed through a private network
 such as a virtual private network (VPN). It's exposed only through one or more
 private IP addresses and potentially through a private DNS server.
 In a private network, there's no line of sight from the public internet to the
 workload. For the gateway, you can use a load balancer or firewall. These options
 can provide security assurances.
 Even with public workloads,   strive to keep as much of the workload private as possible .
 This approach forces packets to cross through a private boundary when they arrive from
 a public network. A gateway in that path can function as a transition point by acting as a
 reverse proxy.
 Ingress . Ingress is inbound traffic that flows toward a workload or its components.
 To help secure ingress, apply the preceding set of key strategies. Determine what
 the traffic source is and whether it's expected, allowed, and safe. Attackers who
 scan public cloud provider IP address ranges can successfully penetrate your
 defenses if you don't check ingress or implement basic network security measures.
 Visibility from external networks
 Traffic direction
Egress . Egress is outbound traffic that flows away from a workload or its
 components. To check egress, determine where the traffic is headed and whether
 the destination is expected, allowed, and safe. The destination might be malicious
 or associated with data exfiltration risks.
 You can also   determine your level of exposure by considering your workload's
 proximity to the public internet . For example, the application platform typically serves
 public IP addresses. The workload component is the face of the solution.
 North-south . Traffic that flows between a workload network and external networks
 is north-south traffic. This traffic crosses the edge of your network. External
 networks can be the public internet, a corporate network, or any other network
 that's outside your scope of control.
 Ingress and egress can both be north-south traffic.
 As an example, consider the egress flow of a hub-spoke network topology. You can
 define the networking edge of your workload so that the hub is an external
 network. In that case, outbound traffic from the virtual network of the spoke is
 north-south traffic. But if you consider the hub network within your sphere of
 control, north-south traffic is extended to the firewall in the hub, because the next
 hop is the internet, which is potentially hostile.
 East-west . Traffic that flows within a workload network is east-west traffic. This type
 of traffic results when components in your workload communicate with each other.
 An example is traffic between the tiers of an   n -tier application. In microservices,
 service-to-service communication is east-west traffic.
 To provide defense in depth, maintain   end-to-end control of security affordances that
 are included in each hop or that you use when packets cross internal segments .
 
 Scope of influence
Different risk levels require different risk remediation methods.
 The preceding diagram illustrates network defense in depth in the private cloud. In this
 diagram, the border between the public and private IP address spaces is significantly
 farther from the workload than in the public cloud diagram. Multiple layers separate the
 Azure deployments from the public IP address space.
 After you classify flows, perform a segmentation exercise to identify firewall injection
 points on the communication paths of your network segments. When you   design your
 network defense in depth across all segments and all traffic types, assume a breach at
 all points . Use a combination of various localized network controls at all available
 boundaries. For more information, see   Segmentation strategies .
 Internet edge traffic is north-south traffic and includes ingress and egress. To detect or
 block threats, an edge strategy must mitigate as many attacks as possible to and from
 the internet.
 For egress,   send all internet-bound traffic through a single firewall   that provides
 enhanced oversight, governance, and control of traffic. For ingress, force all traffic from
 the internet to go through a network virtual appliance (NVA) or a web application
 firewall.
 Firewalls are usually singletons that are deployed per region in an organization. As
 a result, they're shared among workloads and owned by a central team. Make sure
 that any NVAs that you use are configured to support the needs of your workload.
 
 > [!NOTE]
 Identity is always the primary perimeter. Access management must be applied to
 networking flows. Use managed identities when you use Azure role-based access
 control (RBAC) between components of your network.
 Apply firewalls at the edge
We recommend that you use Azure native controls as much as possible.
 In addition to native controls, you can also consider partner NVAs that provide
 advanced or specialized features. Partner firewall and web application firewall
 vendor products are available in Azure Marketplace.
 The decision to use native features as opposed to partner solutions should be
 based on your organization's experience and requirements.
 Tradeoff : Partner capabilities often provide advanced features that can
 protect against sophisticated, but typically uncommon, attacks. The
 configuration of partner solutions can be complex and fragile, because these
 solutions don't integrate with the cloud's fabric controllers. From a cost
 perspective, native control is preferred because it's cheaper than partner
 solutions.
 Any technological options that you consider should provide security controls and
 monitoring for both ingress and egress flows. To see options that are available for Azure,
 see the   Edge security   section in this article.
 The primary objective of a private cloud is to obscure resources from the public internet.
 There are several ways of achieving this goal:
 Move to private IP address spaces , which you can accomplish by using virtual
 networks. Minimize network line of sight even within your own private networks.
 Minimize the number of public DNS entries that you use   to expose less of your
 workload.
 Add ingress and egress network flow control . Don't allow traffic that's not trusted.
 To minimize network visibility,   segment your network and start with least-privilege
 network controls . If a segment isn't routable, it can't be accessed. Broaden the scope to
 include only segments that need to communicate with each other through network
 access.
 You can segment virtual networks by creating subnets. The criteria for division should be
 intentional. When you collocate services inside a subnet, make sure that those services
 can see each other.
 Design virtual network and subnet security
 Segmentation strategy
You can base your segmentation on many factors. For example, you can place different
 application tiers in dedicated segments. Another approach is to plan your subnets based
 on common roles and functions that use well-known protocols.
 For more information, see   Segmentation strategies .
 It's important to inspect each subnet's inbound and outbound traffic. Use the three
 main strategies discussed earlier in this article, in   Key design strategies . Check whether
 the flow is expected, allowed, and safe. To verify this information,   define firewall rules
 that are based on the protocol, source, and destination   of the traffic.
 On Azure, you set firewall rules in network security groups. For more information, see
 the   Network security groups   section in this article.
 For an example of a subnet design, see   Azure Virtual Network subnets .
 After you minimize the visibility of your network, map out your Azure resources from a
 network perspective and evaluate the flows. The following types of flows are possible:
 Planned traffic , or intentional communication between services according to your
 architecture design. For example, you have planned traffic when your architecture
 recommends that Azure Functions pulls messages from Azure Service Bus.
 Management traffic , or communication that happens as part of the service's
 functionality. This traffic isn't part of your design, and you have no control over it.
 An example of managed traffic is the communication between the Azure services
 in your architecture and the Azure management plane.
 Distinguishing between planned and management traffic helps you build localized, or
 service-level, controls. Have a good understanding of the source and destination at each
 hop. Especially understand how your data plane is exposed.
 As a starting point, determine whether each service is exposed to the internet. If it is,
 plan how to restrict access. If it isn't, place it in a virtual network.
 If you expect a service to be exposed to the internet,   take advantage of the service-
 level firewall that's available for most Azure resources . When you use this firewall, you
 Subnet firewalls
 Use controls at the component level
 Service firewalls
can set rules based on access patterns. For more information, see the   Azure service
 firewalls   section in this article.
 Consider using   private endpoints to help secure access to PaaS services . A private
 endpoint is assigned a private IP address from your virtual network. The endpoint allows
 other resources in the network to communicate with the PaaS service over the private IP
 address.
 Communication with a PaaS service is achieved by using the service's public IP address
 and DNS record. That communication occurs over the internet. You can make that
 communication private.
 A tunnel from the PaaS service into one of your subnets creates a private channel. All
 communication takes place from the component's private IP address to a private
 endpoint in that subnet, which then communicates with the PaaS service.
 In this example, the image on the left shows the flow for publicly exposed endpoints. On
 the right, that flow is secured by using private endpoints.
 For more information, see the   Private endpoints   section in this article.
 > [!NOTE]
 When your component isn't a service, use a host-based firewall in addition to
 network-level firewalls. A virtual machine (VM) is an example of a component that's
 not a service.
 Connectivity to platform as a service (PaaS) services
 
Another advantage of using private endpoints is that you don't need to open the ports
 on the firewall for outbound traffic.   Private endpoints lock down all outbound traffic
 on the port for the public internet.   Connectivity is limited to resources within the
 network.
 Tradeoff : Azure Private Link is a paid service that has meters for inbound and
 outbound data that's processed. You're also charged for private endpoints.
 A DDoS attack attempts to exhaust an application's resources to make the application
 unavailable to legitimate users. DDoS attacks can target any endpoint that's publicly
 reachable through the internet.
 A DDoS attack is usually a massive, widespread, geographically dispersed abuse of your
 system's resources that makes it hard to pinpoint and block the source.
 For Azure support to help protect against these attacks, see the   Azure DDoS Protection
 section in this article.
 You can use the following Azure services to add defense-in-depth capabilities to your
 network.
 Virtual Network   helps your Azure resources securely communicate with each other, the
 internet, and on-premises networks.
 By default, all resources in a virtual network can engage in outbound communication
 with the internet. But inbound communication is restricted by default.
 > [!NOTE]
 We recommend that you use private endpoints in conjunction with service firewalls.
 A service firewall blocks incoming internet traffic and then exposes the service
 privately to internal users who use the private endpoint.
 Protect against distributed denial of service (DDoS)
 attacks
 Azure facilitation
 Azure Virtual Network
Virtual Network offers features for filtering traffic. You can restrict access at the virtual-
 network level by using a user-defined route (UDR) and a firewall component. At the
 subnet level, you can filter traffic by using network security groups.
 By default, ingress and egress both flow over public IP addresses. Depending on the
 service or topology, either you set these addresses or Azure assigns them. Other ingress
 and egress possibilities include passing traffic through a load balancer or network
 address translation (NAT) gateway. But these services are intended for traffic distribution
 and not necessarily for security.
 The following technology choices are recommended:
 Azure Firewall . You can use Azure Firewall at the network edge and in popular
 network topologies, such as hub-spoke networks and virtual WANs. You typically
 deploy Azure Firewall as an egress firewall   that acts as the final security gate
 before traffic goes to the internet. Azure Firewall can route traffic that uses non-
 HTTP and non-HTTPS protocols, such as Remote Desktop Protocol (RDP), Secure
 Shell Protocol (SSH), and File Transfer Protocol (FTP). The feature set of Azure
 Firewall includes:
 Destination network address translation (DNAT), or port forwarding.
 Intrusion detection and prevention system (IDPS) signature detection.
 Strong layer 3, layer 4, and fully qualified domain name (FQDN) network rules.
 If you don't use a virtual WAN topology,   you must deploy a UDR   with a
 NextHopType   of   Internet   to your NVA's private IP address. UDRs are applied at the
 subnet level. By default, subnet-to-subnet traffic doesn't flow through the NVA.
 You can also use Azure Firewall simultaneously for ingress. It can route HTTP and
 HTTPS traffic. In higher-tiered SKUs, Azure Firewall offers TLS termination so that
 you can implement payload-level inspections.
 The following practices are recommended:
 Enable diagnostics settings   in Azure Firewall to collect traffic flow logs, IDPS
 logs, and DNS request logs.
 Edge security
 > [!NOTE]
 Most organizations have a forced tunneling policy that forces traffic to flow
 through an NVA.
Be as specific as possible in rules.
 Where it's practical, avoid FQDN service tags. But when you use them, use the
 regional variant, which allows communication with all endpoints of the service.
 Use IP groups to define sources that must share the same rules over the life of
 the IP group. IP groups should reflect your segmentation strategy.
 Override the infrastructure FQDN allow rule only if your workload requires
 absolute egress control. Overriding this rule comes with a reliability tradeoff,
 because Azure platform requirements change on services.
 Tradeoff : Azure Firewall can impact your performance. Rule order,
 quantity, TLS inspection, and other factors can cause significant latency.
 There can also be an impact on the reliability of your workload. It might
 experience source network address translation (SNAT) port exhaustion. To help
 overcome this problem, add public IP addresses as needed.
 Risk : For egress traffic, Azure assigns a public IP address. This assignment
 can have a downstream impact on your external security gate.
 Azure Web Application Firewall . This service supports inbound filtering and only
 targets HTTP and HTTPS traffic.
 It offers basic security for common attacks, such as threats that the Open
 Worldwide Application Security Project (OWASP) identifies in the OWASP Top 10
 document. Azure Web Application Firewall also provides other security features
 that are focused on layer 7, such as rate limiting, SQL-injection rules, and cross-site
 scripting.
 With Azure Web Application Firewall, TLS termination is required, because most
 checks are based on payloads.
 You can integrate Azure Web Application Firewall with routers, such as Azure
 Application Gateway or Azure Front Door. Azure Web Application Firewall
 implementations for those kinds of routers can vary.
 Azure Firewall and Azure Web Application Firewall aren't mutually exclusive choices. For
 your edge security solution, various options are available. For examples, see   Firewall and
 Application Gateway for virtual networks .
A   network security group   is a layer 3 and layer 4 firewall that you apply at the subnet or
 network interface card (NIC) level. Network security groups aren't created or applied by
 default.
 Network security group rules act as a firewall   to stop traffic that flows in and out at the
 perimeter of a subnet. A network security group has a default rule set that's overly
 permissive. For example, the default rules don't set a firewall from the egress
 perspective. For ingress, no inbound internet traffic is allowed.
 To create rules, start with the default rule set:
 For   inbound   traffic, or ingress:
 Virtual network traffic from direct, peered, and VPN gateway sources is allowed.
 Azure Load Balancer health probes are allowed.
 All other traffic is blocked.
 For   outbound   traffic, or egress:
 Virtual network traffic to direct, peered, and VPN gateway destinations is
 allowed.
 Traffic to the internet is allowed.
 All other traffic is blocked.
 Then consider the following five factors:
 Protocol
 Source IP address
 Source port
 Destination IP address
 Destination port
 The lack of support for FQDN limits network security group functionality. You need to
 provide specific IP address ranges for your workload, and they're hard to maintain.
 But for Azure services, you can use   service tags   to summarize source and destination IP
 address ranges. A security benefit of service tags is that they're   opaque to the user, and
 the responsibility is offloaded to Azure . You can also assign an application security
 group as a destination type to route traffic to. This type of named group contains
 resources that have similar inbound or outbound access needs.
 Risk : Service tag ranges are very broad so that they accommodate the widest
 possible range of customers. Updates to service tags lag behind changes in the
 service.
 Network security groups
In the preceding image, network security groups are applied at the NIC. Internet traffic
 and subnet-to-subnet traffic are denied. The network security groups are applied with
 the   VirtualNetwork   tag. So in this case, the subnets of peered networks have a direct
 line of sight. The broad definition of the   VirtualNetwork   tag can have a significant
 security impact.
 When you use service tags, use regional versions when possible, such as   Storage.WestUS
 instead of   Storage   . By taking this approach, you limit the scope to all endpoints in a
 particular region.
 Some tags are exclusively for   inbound   or   outbound   traffic. Others are for   both   types.
 Inbound   tags usually allow traffic from all hosting workloads, such as
 AzureFrontDoor.Backend   , or from Azure to support service runtimes, such as
 LogicAppsManagement   . Similarly,   outbound   tags allow traffic to all hosting workloads or
 from Azure to support service runtimes.
 Scope the rules as much as possible. In the following example, the rule is set to specific
 values. Any other type of traffic is denied.
 Information   Example
 Protocol   Transmission Control Protocol (TCP), UDP
 Source IP address   Allow ingress to the subnet from <source-IP-address-range>: 4575/UDP
 Source port   Allow ingress to the subnet from <service-tag>: 443/TCP
 Destination IP
 address
 Allow egress from the subnet to <destination-IP-address-range>:
 443/TCP
 Destination port   Allow egress from the subnet to <service-tag>: 443/TCP
 To summarize:
 Be precise when you create rules . Only allow traffic that's necessary for your
 application to function. Deny everything else. This approach limits the network line
 
of sight to network flows that are needed to support the operation of the
 workload.   Supporting more network flows than necessary leads to unnecessary
 attack vectors and extends the surface area.
 Restricting traffic doesn't imply that allowed flows are beyond the scope of an
 attack. Because network security groups work at layers 3 and 4 on the Open
 Systems Interconnection (OSI) stack, they only contain shape and direction
 information. For example, if your workload needs to allow DNS traffic to the
 internet, you would use a network security group of   Internet:53:UDP   . In this case,
 an attacker might be able to exfiltrate data through UDP on port 53 to some other
 service.
 Understand that network security groups can differ slightly from one another. It's
 easy to overlook the intent of the differences.   To have granular filtering, it's safer
 to create extra network security groups.   Set up at least one network security
 group.
 Adding a network security group unlocks many diagnostics tools, such as flow
 logs and network traffic analytics.
 Use Azure Policy to help control traffic in subnets that don't have network
 security groups.
 If a subnet supports network security groups, add a group, even if it's minimally
 impactful.
 Most Azure services offer a service-level firewall. This feature inspects ingress traffic to
 the service from specified classless inter-domain routing (CIDR) ranges. These firewalls
 offer benefits:
 They provide a   basic level of security .
 There's a   tolerable performance impact .
 Most services offer these firewalls at   no extra cost .
 The firewalls emit logs through Azure diagnostics, which can be useful for
 analyzing access patterns.
 But there are also security concerns associated with these firewalls, and there are
 limitations associated with providing parameters. For example, if you use Microsoft-
 hosted build agents, you have to open the IP address range for all Microsoft-hosted
 build agents. The range is then open to your build agent, other tenants, and adversaries
 who might abuse your service.
 Azure service firewalls
If you have access patterns for the service, which can be configured as service firewall
 rule sets, you should enable the service. You can use Azure Policy to enable it. Make sure
 you don't enable the trusted Azure services option if it isn't enabled by default. Doing so
 brings in all dependent services that are in the scope of the rules.
 For more information, see the product documentation of individual Azure services.
 Private Link   provides a way for you to give a PaaS instance a private IP address. The
 service is then unreachable over the internet.   Private endpoints   aren't supported for all
 SKUs.
 Keep the following recommendations in mind when you use private endpoints:
 Configure services that are bound to virtual networks to   contact PaaS services
 through private endpoints , even if those PaaS services also need to offer public
 access.
 Promote the use of   network security groups for private endpoints to restrict
 access   to private endpoint IP addresses.
 Always   use service firewalls when you use private endpoints .
 When possible, if you have a service that's only accessible via private endpoints,
 remove the DNS configuration for its public endpoint.
 Consider runtime   line-of-sight concerns   when you implement private endpoints.
 But also consider   DevOps and monitoring concerns .
 Use Azure Policy to   enforce resource configuration .
 Tradeoff : Service SKUs with private endpoints are expensive. Private endpoints
 can complicate operations because of network obscurity. You need to add self-
 hosted agents, jump boxes, a VPN, and other components to your architecture.
 DNS management can be complex in common network topologies. You might have to
 introduce DNS forwarders and other components.
 You can use the   virtual network injection process   to deploy some Azure services into
 your network. Examples of such services include Azure App Service, Functions, Azure API
 Private endpoints
 Virtual network injection
Management, and Azure Spring Apps. This process   isolates the application   from the
 internet, systems in private networks, and other Azure services. Inbound and outbound
 traffic from the application is allowed or denied based on network rules.
 You can use   Azure Bastion   to connect to a VM by using your browser and the Azure
 portal. Azure Bastion   enhances the security of RDP and SSH connections . A typical use
 case includes connecting to a jump box in the same virtual network or a peered virtual
 network. Using Azure Bastion removes the need for the VM to have a public IP address.
 Every property in Azure is protected by Azure DDoS infrastructure protection at no extra
 cost and with no added configuration. The level of protection is basic, but the protection
 has high thresholds. It also doesn't provide telemetry or alerting, and it's workload-
 agnostic.
 Higher-tiered SKUs of DDoS Protection are available but aren't free. The scale and
 capacity of the globally deployed Azure network offers protection against common
 network-layer attacks. Technologies like always-on traffic monitoring and real-time
 mitigation provide this capability.
 For more information, see   Azure DDoS Protection overview .
 Here are some examples that demonstrate the use of network controls recommended in
 this article.
 This example builds on the Information Technology (IT) environment established in the
 security baseline (SE:01) . This approach provides a broad understanding of network
 controls applied at various perimeters to restrict traffic.
 Azure Bastion
 Azure DDoS Protection
 Example
 IT environment
1.   Network attack personas . Several personas may be considered in a network
 attack, including Admins, employees, customer’s clients and anonymous attackers.
 2.   VPN access . A bad actor might access the on-premises environment through a
 VPN or an Azure environment that's connected to the on-premises environment
 through a VPN. Configure with IPSec protocol to enable secure communication.
 3.   Public access to the application . Have a web application firewall (WAF) in front of
 the application to protect it on Layer 7 of the network OSI layer.
 4.   Operator access . Remote access through Layer 4 of network OSI layers must be
 secured. Consider using Azure Firewall with IDP/IDS features.
 5.   DDoS protection . Have DDoS protection for your entire VNet.
 6.   Network topology . A network topology such as hub-spoke, is more secure, and
 optimize costs. The hub network provides centralized firewall protection to all the
 On-premises
 Routers   Firewalls   DNS
 Azure
 Servers   VMs   Workstations   Applications   File Servers   Databases   ADDS
 Entra ID
 Threats
 Azure Security Services
 Azure
 Sentinel
 Defender for Cloud
 Monitor
 Log Analytics
 IT Environment
 Compute  Security   - Bastion  -   Key Vault  -   Disk Encryption  -   Just In Time  -   Antimalware  -   Update Management
 Identity  Security   - MFA  -   Conditional Access  -   ID protection  -   Privileged ID Management  -   RBAC  -   Password Protection
 Identity Network   Infrastructure and Endpoint   Application and Data
 Metrics | Alerts | Network Watcher | VM Insights | Application Insights
 Log Ingestion | Log Archive | Table Transformation
 Data Connectors | Analytic Queries | Hunting | Incident Response | Automation
 Recommendations | Automatic Alerts | Workload Protection
 ``
 App Subnet   FE Subnet
 PAAS HUB VNET
 PE Subnet
 SPOKE VNET
 VPN / ER
 FIREWALL
 DDOS
 APP GW
 NSG
 VM
 NIC   AZ SQL
 STORAGE
 NSG
 VM
 WEB APP
 Security  Subnet
 GW Subnet
 - Network Security Group (NSG)  -   Azure Firewall  -   App GW with WAF  -   DDOS  -   Private Endpoint  -   TLS/SSL
 Network  Security
 VM
 VM
 4
 2
 3
 8
 7
 5
 6
 Application and  Data Security   - FrontDoor with WAF  -   API Management  -   Storage encryption  -   Storage SAS  -   Transparent Data Encryption  -   Dynamic Data Masking
 Azure Policies
 10
 9
 11 13
 12
 Tactics | Techniques | Tools
 Personas (bad actors)
 Persistence | Brute Force | Metasploit (e.g.)
 Remote Admins | Remote employees | External Developers | Customer’s clients | Anonymous attackers
 1
 
peered spokes.
 7.   Private endpoints : Consider adding publically exposed services into your private
 network by using private endpoints. These create a Network Card (NIC) in your
 private VNet and bind with the Azure service.
 8.   TLS communication . Protect data in transit by communicating over TLS.
 9.   Network Security Group (NSG) : Protect segments within a VNet with NSG, a free
 resource that filters TCP/UDP inbound and outbound communication considering
 IP and port ranges. Part of NSG is the Application Security Group (ASG) that allows
 you to create tags for traffic rules for easier management.
 10.   Log Analytics . Azure resources emit telemetry that's ingested in Log Analytics then
 used with a SIEM solution like Microsoft Sentinel for analysis.
 11.   Microsoft Sentinel Integration . Log Analytics is integrated with Microsoft Sentinel
 and other solutions like Microsoft Defender for Cloud.
 12.   Microsoft Defender for Cloud . Microsoft Defender for Cloud delivers many
 workload protection solutions, including Network recommendations for your
 environment.
 13.   Traffic Analytics : Monitor your network controls with Traffic Analytics. This is
 configured through Network Watcher, part of Azure Monitor, and aggregates
 inbound and outbound hits in your subnets collected by NSG.
 This example architecture combines the network controls that are described in this
 article. The example doesn't show the complete architecture. Instead, it focuses on
 ingress controls on the private cloud.
 Architecture for a containerized workload
Application Gateway is a web traffic load balancer   that you can use to manage traffic
 to your web applications. You deploy Application Gateway in a dedicated subnet that
 has network security group controls and web application firewall controls in place.
 Communication with all PaaS services is conducted through   private endpoints . All
 endpoints are placed in a dedicated subnet. DDoS Protection helps protect all public IP
 addresses that are configured for a basic or higher level of firewall protection.
 Management traffic is restricted through Azure Bastion , which helps provide secure
 and seamless RDP and SSH connectivity to your VMs directly from the Azure portal over
 TLS. Build agents are placed in the virtual network so that they have a network view to
 workload resources such as compute resources, container registries, and databases. This
 approach helps provide a secure and isolated environment for your build agents, which
 boosts protection for your code and artifacts.
 
 
Network security groups at the subnet level of the compute resources restrict egress
 traffic. Forced tunneling is used to route all traffic through Azure Firewall. This approach
 helps provide a secure and isolated environment for your compute resources, which
 boosts protection for your data and applications.
 Recommendations for designing segmentation strategies
 Azure Virtual Network subnets
 Azure Virtual Network
 Azure Firewall
 Azure Web Application Firewall
 Firewall and Application Gateway for virtual networks
 Network security groups
 Service tags
 Azure Private Link
 Private endpoints
 Azure Bastion
 Azure DDoS Protection overview
 Refer to the complete set of recommendations.
 Related links
 Security checklist
 Security checklist
Architecture strategies for data encryption
 Applies to Well-Architected Framework Security checklist recommendation:
 SE:07   Encrypt data by using modern industry-standard methods to guard confidentiality and
 integrity. Align encryption scope with data classifications; prioritize native platform
 encryption methods.
 If your data isn't protected, it can be maliciously modified, which leads to loss of integrity and
 confidentiality.
 This guide describes the recommendations for encrypting and protecting your data. Encryption
 is the process of using cryptography algorithms to   make the data unreadable and lock the
 data with a key . In the encrypted state, data can't be deciphered. It can only be decrypted by
 using a key that's paired with the encryption key.
 Definitions
 Terms   Definition
 Certificates   Digital files that hold the public keys for encryption or decryption.
 Cipher suite   A set of algorithms that are used to encrypt and decrypt information to secure a
 network connection over Transport Layer Security (TLS).
 Confidential
 computing
 Confidential Computing is the protection of data in use by performing computation
 in a hardware-based, attested Trusted Execution Environment.
 Decryption   The process in which encrypted data is unlocked with a secret code.
 Double
 encryption
 The process of encrypting data by using two or more independent layers of
 encryption.
 Encryption   The process by which data is made unreadable and locked with a secret code.
 Hashing   The process of transforming data to text or numbers with the intent of hiding
 information.
 Keys   A secret code that's used to lock or unlock encrypted data.
 Signature   An encrypted stamp of authentication on data.
 Signing   The process of verifying data's authenticity by using a signature.
 ﾉ   Expand table
 ﾉ   Expand table
Terms   Definition
 X.509   A standard that defines the format of public key certificates.
 Organizational mandates or regulatory requirements might enforce encryption mechanisms.
 For example, there might be a requirement that data must remain only in the selected region,
 and copies of the data are maintained in that region.
 These requirements are often the base minimum. Strive for a higher level of protection. You're
 responsible for   preventing confidentiality leaks and tampering of sensitive data , whether it's
 external user data or employee data.
 Encryption mechanisms likely need to secure the data in three stages:
 Data at rest   is all information that's kept in storage objects.
 An example of securing data at rest is using BitLocker to encrypt data that's saved to
 storage on a disk.
 Data in transit   is information that's transferred between components, locations, or
 programs.
 An example of securing data in transit is encrypting data with TLS so packets that move
 over public and private networks are secure.
 Data in use   is data that's actively being worked on in memory.
 An example of securing data in use is encrypting with confidential computing to protect
 data as it's processed.
 The preceding choices aren't mutually exclusive. They're often used together in the context of
 the entire solution. One stage might act as a compensating control. For example, you might
 need to isolate data to prevent tampering when data is read from memory.
 Classify data by its purpose and sensitivity level   to determine what data you need to encrypt.
 For data that should be encrypted, determine the required level of protection. Do you need
 end-to-end TLS encryption for all data in transit? For data at rest, which Azure features can
 meet your requirements? Do you need to double encrypt data at every storage point? How do
 you implement information protection?
 It's important to balance your encryption decisions because there are significant tradeoffs.
 Determine encryption requirements
Tradeoff : Every encryption hop can introduce performance latency. Operational
 complexities can occur in relation to troubleshooting and observability. Recovery can be a
 challenge.
 Scope these tradeoffs. Anticipate tradeoffs for data that's classified as sensitive.
 Requirements might even determine the tradeoffs, for example if a certain type of data
 must be encrypted and stored within certain thresholds.
 There are cases when encryption isn't possible because of technical limitations, investment, or
 other reasons. Ensure that those reasons are clear, valid, and documented.
 Strong encryption mechanisms shouldn't be your only form of defense. Implement data theft
 prevention processes, proper testing methods, and anomaly detection.
 For information about classification, see   Recommendations on data classification .
 Most Azure services provide a base level of encryption.   Explore platform-provided encryption
 options .
 It's highly recommended that you don't disable platform capabilities to develop your own
 functionality. Platform encryption features use modern industry standards, are developed by
 experts, and are highly tested.
 For rare occasions, if you need to replace the platform-provided encryption, evaluate the pros
 and cons and use industry-standard cryptographic algorithms.
 Developers should use cryptography APIs that are built into the operating system rather than
 nonplatform cryptography libraries. For .NET, follow the   .NET cryptography model .
 By default, Azure services use Microsoft-managed encryption keys to encrypt and decrypt data.
 Azure is responsible for key management.
 You can opt for   customer-managed keys . Azure still uses your keys, but you're accountable for
 key operations.   You have the flexibility to change keys   when you want. Decryption is a
 compelling reason to use customer-managed keys.
 You should   pair strong encryption with strong decryption . From a security perspective,
 protecting a decryption key is important because rotation is a common way to control the blast
 Use native encryption mechanisms
 Choose an encryption keys approach
radius if a key is compromised. Monitor access to detect anomalous access and activities.
 Store keys separate from encrypted data . This decoupling helps ensure that the compromise
 of one entity doesn't affect the other. If you use customer-managed keys, store them in a key
 store. Store highly sensitive data in a managed hardware security module (HSM).
 Both stores are protected with identity-based access. This feature enables you to deny access,
 even to the platform.
 Use cryptography algorithms that are well-established and follow industry standards   instead
 of creating custom implementations.
 Industry standards for algorithms require encryption schemes to have a certain level of
 entropy. The entropy sources are injected during encryption. Entropy makes the algorithm
 strong and makes it difficult for an attacker to extract information.   Determine the tolerable
 thresholds of entropy . Encryption procedures are processor-intensive. Find the right balance
 so that you're maximizing the compute cycles that are spent on the encryption, relative to the
 overall performance targets of the compute request.
 Tradeoff : If you choose an algorithm that's highly complex or injects more than a
 reasonable amount of entropy, it degrades your system's performance.
 Typically, hashing is an error detection technique. You can also use hashing for security
 because it   detects changes to data that might be caused by tampering . Hash functions are
 based on cryptography, but they don't use keys. Hash functions use algorithms to produce
 checksums. Checksums can compare data to verify the integrity of it.
 Applications should use the SHA-2 family of hash algorithms, such as SHA-256, SHA-384, or
 SHA-512.
 Classify and protect information storage objects in accordance with the internal and external
 compliance requirements. See the following recommendations:
 Encrypt data by using native options   that are provided for storage services, data stores,
 and other resources that are used to persist data. Encrypt this data even if you store data
 Use standard encryption algorithms
 Use hashes and checksums
 Encrypt data at rest
in these storage services or resources only temporarily. Also encrypt your backup data to
 maintain the same level of security as the original source.
 For more information, see   Data at rest protection .
 Use double encryption . If your business requirements call for higher assurance, you can
 perform double encryption. Encrypt data in two or more layers by using independent
 customer-managed keys. Store the data in a managed HSM. To read the data, you need
 access to both keys. If one key is compromised, the other key still protects the data. This
 technique aims to increase attacker costs.
 You can also use platform-provided encryption to double encrypt data. Platform-provided
 encryption protects the storage media at the infrastructure level, and you apply another
 layer of encryption at the data level. For example, a message broker service has platform-
 provided encryption via Microsoft-managed keys that protects the message pipe. This
 method allows you to encrypt the messages with customer-managed keys.
 Use more than one encryption key. Use a key encryption key (KEK) to protect your data
 encryption key (DEK).
 Use identity-based access controls to control access to data . Add network firewalls to
 provide an extra layer of security that blocks unexpected and unsafe access.
 For more information, see   Recommendations for identity and access management .
 Store keys in a managed HSM   that has least-privilege access control. Separate the data
 from the keys to the data.
 Store limited amount of data   so that you only encrypt what's necessary. Your data
 shouldn't live longer than your encryption cycle. When data is no longer needed, delete
 the encrypted data without spending decryption cycles.
 Use secure protocols for client-server communication . Transport protocols have a built-
 in layer of security. TLS is the industry standard for exchanging data between client and
 server endpoints.
 Don't use versions lower than TLS 1.2. Migrate solutions to support TLS 1.2, and use this
 version by default. All Azure services support TLS 1.2 on public HTTPS endpoints.
 Risk : Older clients that don't support TLS 1.2 might not work properly if
 backward compatibility isn't supported.
 Encrypt data in transit
All website communication should use HTTPS, regardless of the sensitivity of the
 transferred data. During a client-server handshake, negotiate the use of the HTTP
 Strict Transport Security (HSTS) policy so that HTTPS transport is maintained and
 doesn't drop to HTTP during communication. This policy protects against man-in-
 the-middle attacks.
 Support for HSTS is for newer versions. You might break backward compatibility with
 older browsers.
 Manage the lifecycle of certificates . Certificates have a predetermined lifespan. Don't
 keep long-lived certificates, and don't let them expire on their own. Implement a process
 that renews certificates at an acceptable frequency. You can automate the process for
 renewals that occur at short intervals.
 > [!NOTE]
 You can also encrypt protocols to establish secure connections for databases. For
 example, Azure SQL Database supports the Tabular Data Stream (TDS) protocol,
 which integrates a TLS handshake.
 A cipher suite is a set of algorithms that are used to standardize the handshake
 between the client and the server. The ciphers ensure that the exchange is encrypted
 and authenticated. The choice of ciphers depends on the TLS version that the server
 uses. For some services, such as Azure Application Gateway, you can choose the
 version of TLS and the cipher suites that you want to support. Implement cipher
 suites that use the Advanced Encryption Standard (AES) as a symmetric block cipher.
 AES-128, AES-192, and AES-256 are acceptable.
 > [!NOTE]
 If you use   certificate pinning , familiarize yourself with the agility and certificate
 management limitations.
 Your workflow shouldn't allow invalid certificates to be accepted in the environment.
 The certificate pinning process should validate certificates and enforce that
 validation check. You should monitor access logs to ensure that the signing key is
 used with proper permissions.
 If a key is compromised, the certificate must be revoked immediately. A certificate
 authority (CA) provides a certificate revocation list (CRL) that indicates the certificates
Double encrypt VPN connections if needed . Perform double encryption to add defense
 in depth to your VPN tunnel. When you use two VPN servers, you can hide the IP address
 between the servers, and also hide the IP address between the server and the destination.
 During this process, data in transit is also encrypted twice.
 Tradeoff : Compared to single VPN setups, double VPN setups are often more
 expensive, and connections are often slower.
 Implement logging and monitoring processes . Keep track of access sign-in resources
 that store information about clients, like their source IP, port, and protocol. Use this
 information to detect anomalies.
 For high security workloads, segmentation, isolation and least-privilege are recommended
 design patterns.
 In the context of in-use protection, hardware boundaries may require encryption of data while
 it's in use in the physical CPU and memory to ensure isolation of VMs, host management code
 and other components. Encryption and decryption of data must only be done within those
 isolation boundaries.
 More stringent security or regulatory requirements may also require hardware based,
 cryptographically signed evidence that data is being encrypted while in-use, this can be
 obtained through   attestation .   Confidential computing   is one such technology that supports
 that are invalidated before their expiration. Your validation check should account for
 CRLs.
 Tradeoff : The certification validation process can be cumbersome and usually
 involves a CA. Determine the data that you must encrypt with certificates. For other
 types of communication, determine if you can implement localized compensating
 controls to add security.
 One way of localizing controls is with mutual TLS (mTLS). It establishes trust in both
 directions between the client and the server. Both the client and the server have their
 own certificates, and each certificate is authenticated with their public or private key
 pair. With mTLS, you're not dependent on the external CA. The tradeoff is the added
 complexity of managing two certificates.
 Encrypt data in use
the requirement. Specific services in Azure offer the ability to protect data while it's being
 computed-upon. For more information, see   Azure Facilitation: Azure Confidential Compute .
 Consider the end-end lifecycle of data you are protecting   data often moves through multiple
 systems in its lifetime, take care to ensure that all component parts of a solution can provide
 the required levels of protection, or ensure that your data management strategy provides
 appropriate segmentation or masking.
 The following sections describe Azure services and features that you can use to encrypt your
 data.
 Store customer-managed keys in Azure Key Vault or in a Key Vault-managed HSM.
 Key Vault treats the keys like any other secret. Azure role-based access controls (RBAC) access
 the keys via a permission model. This identity-based control must be used with Key Vault
 access policies.
 For more information, see   Provide access to Key Vault keys, certificates, and secrets by using
 RBAC .
 Azure Key Vault Premium and Managed-HSM further enhances the offering by including
 confidential computing capabilities and   Secure Key Release   which supports a policy to ensure
 that a key is only ever released to a workload that can cryptographically prove it is executing
 inside a Trusted Execution Environment (TEE).
 Azure Storage   automatically encrypts your data with block ciphers when the data is
 persisted to a storage account. For Azure Blob Storage and Azure Queue Storage, Storage
 also provides client-side encryption via libraries.
 For more information, see   Storage encryption .
 Azure Virtual Machines   has disk files that serve as virtual storage volumes. You can
 encrypt the virtual disk files so the contents can't be accessed.
 Managed disks can be exported from the portal. Server-side encryption and encryption at
 host can protect data only after it's exported. However, you should protect data during
 Azure facilitation
 Customer-managed keys
 Data-at-rest protection
the export process. You can use   Azure Disk Encryption   to protect and safeguard your data
 during the export process.
 Azure offers several encryption options for managed disks. For more information, see
 Overview of managed disk encryption options .
 SQL Database   offers a   transparent data encryption   feature that's used to encrypt a
 database file at the page level.
 With   Key Vault   , you can provision, manage, and deploy public and private Secure Sockets
 Layer (SSL) or TLS certificates. You can use the certificates with Azure and with your internal
 connected resources.
 Specific services in Azure   offer the ability to protect data while being computed within the
 physical CPU and memory of a host using Azure confidential computing.
 Confidential Virtual Machines   offer an entire   virtual machine running inside a TEE , the
 memory and executing CPU contents of the virtual machine are encrypted offering a
 simple 'lift & shift' approach for moving unmodified applications with high security
 requirements to Azure. Each Azure confidential VM has its own dedicated virtual   Trust
 Platform Module (TPM) . Encryption is performed while the operating system components
 securely boot.
 Confidential AKS worker nodes, Confidential Containers on AKS or Confidential
 Containers on Azure Container Instances (ACI)   offer the ability to   run and manage
 unmodified containers inside a TEE   which enables customers to benefit from in-use
 protection. Container offerings are built-upon Confidential Virtual Machines and benefit
 from the same protections.
 Application Enclave   solutions are specially built applications taking advantage of specific
 CPU extensions offered by virtual machine SKUs that support Intel Software Guard
 Extensions (SGX), these offer a very granular   Trusted Compute Base (TCB)   but require
 applications to be specifically coded to take advantage of the features.
 Confidential Database Services   such as   Azure Database for PostgreSQL confidential
 computing   provide hardware-based encryption for database processing operations using
 Intel SGX or AMD SEV-SNP secure enclaves. This enables organizations processing
 sensitive data to meet regulatory requirements demanding data protection in use while
 maintaining database performance and compatibility with existing applications.
 Data-in-transit protection
 Data-in-use protection
Secure Key Release   can be   combined with these technologies   to ensure that encrypted
 data is only ever decrypted inside a TEE which proves it provides the required level of
 protection through a process known as   Attestation .
 You can use   Key Vault   to securely store and control access to tokens, passwords, certificates,
 API keys, and other secrets. Use Key Vault as a key and certificate management solution.
 Premium SKU supports HSMs.
 The following example shows encryption solutions that you can use to manage keys,
 certificates, and secrets.
 .NET cryptography model
 Azure Disk Encryption
 Secret management
 Example
 
 Related links
Storage encryption for data at rest
 Certificate pinning in Azure services
 Provide access to Key Vault keys, certificates, and secrets by using RBAC
 Overview of managed disk encryption options
 Transparent data encryption
 Trust Platform Module overview
 Azure confidential computing
 Key Vault overview
 Refer to the complete set of recommendations.
 Security checklist
 Last updated on   10/27/2025

---
## 🔗 Related Context Links

* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
* **WAF README**: [WAF README](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)
