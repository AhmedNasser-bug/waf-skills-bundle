---
title: "Security checklist"
date: "02/11/2026"
source_range: "L8615-L15303"
---

# Security checklist

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L8615-L15303)

 Community links
 Security checklist
Recommendations for hardening
 resources
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Security checklist recommendation:
 SE:08   Harden all workload components by reducing extraneous surface area and
 tightening configurations to increase attacker cost.
 This guide describes the recommendations for hardening resources by developing
 localized controls within a workload and maintaining them to withstand repeated
 attacks.
 Security hardening is an intentional self-preservation exercise. The goal is to   reduce an
 attack surface   and   increase attackers' costs in other areas , which limits opportunities
 for malicious actors to exploit vulnerabilities. To protect your workload, implement
 security best practices and configurations.
 Security hardening is an ongoing process   that requires continuous monitoring and
 adaptation to evolving threats and vulnerabilities.
 Definitions
 Term   Definition
 Hardening   The practice of reducing an attack surface area by removing
 extraneous resources or adjusting configurations.
 Privileged access
 workstation (PAW)
 A dedicated and secure machine that you use to perform sensitive
 tasks, which reduces the risk of compromise.
 Secure administrative
 workstation (SAW)
 A specialized PAW that's used by critical impact accounts.
 Surface area   A logical footprint of a workload that contains vulnerabilities.
 Security hardening is a highly localized exercise that   strengthens controls at the
 component level , whether it's resources or processes. When you tighten the security of
 each component, it improves the aggregate security assurance of your workload.
 Key design strategies
Security hardening doesn't consider the functionality of the workload, and it doesn't
 detect threats or perform automated scanning.   Security hardening focuses on
 configuration tuning with an assume-breach and defense-in-depth mentality.   The
 goal is to make it difficult for an attacker to gain control of a system. Hardening
 shouldn't alter the intended utility of a workload or its operations.
 The first step of the hardening process is to gather a comprehensive inventory of all
 hardware, software, and data assets. Keep your inventory records up to date by adding
 new assets and removing decommissioned assets. For all assets in your inventory,
 consider the following best practices:
 Reduce the footprint . Remove extraneous surface area or reduce the scope.
 Eliminate easy targets , or cheap and well-established attack vectors, such as
 unpatched software exploits and brute force attacks. Prior to the production
 deployment, you should clean identities, build components, and other nonrequired
 assets from the source tree.
 Fine-tune configurations . Evaluate and   tighten the remaining surface area . When
 resources are hardened, tried and tested methods that attackers use are no longer
 successful. It forces attackers to acquire and use advanced or untested attack
 methods, which increases their costs.
 Maintain defenses . Maintain protective measures by performing   continuous
 threat detection   to help ensure that hardening efforts are dependable over time.
 Also consider the following factors.
 Trusted source.   Part of the hardening exercise involves the software supply chain. This
 guidance assumes that   all components are obtained from trusted sources . Your
 organization must approve software that's procured from third-party vendors. This
 approval applies to sources of the operating system, images, and other third-party tools.
 Without trusted resources, hardening can be an infinite drain of security assurances on
 untrusted sources.
 For recommendations about security for your supply chain, see   Recommendations for
 securing a development lifecycle .
 Training.   Hardening is a specialized skill. It's methodical and requires a high level of
 competency. You need to understand the functionality of a component and how
 changes affect the component. A team member must be able to discern the guidance
 that's from industry experts and the platform to distinguish it from guidance from
 uncertain sources. Educate your team members in creating a security-aware culture.
Ensure that your team is   proficient in security best practices, has awareness of
 potential threats, and learns from post-incident retrospectives .
 Documentation.   Document and publish hardening requirements, decisions, and defined
 methods. For transparency, also   document exceptions or deviations   from those
 requirements.
 Hardening can be cumbersome, but it's a crucial security exercise that you must
 document. Harden the core components first, and then expand to other areas, such as
 automated processes and human processes, to tighten up potential gaps. Be meticulous
 about changes. For example, a necessary step is to disable the default settings because
 changes to default values can't affect the stability of the system. Even if the replacement
 configuration is the same as the default, it must be defined. The following sections
 describe common targets for hardening. Evaluate key design areas of your workload and
 follow the key strategies to harden at a component level.
 Divide the network into segments   to isolate critical assets and sensitive data from less
 secure assets, which reduces lateral movements by attackers. In those segments, apply a
 deny-by-default   approach. Only add access to the allowlist if it's justified.
 Disable ports and protocols that aren't actively used . For example, on Azure App
 Service, if you don't need to deploy via FTP, you can disable it. Or if you perform
 management operations via an internal network, you can disable administrative access
 from the internet.
 Remove or disable legacy protocols . Attackers exploit systems that use old versions.
 Use an Azure detection service to review logs and determine protocol usage. It might be
 difficult to remove protocols because it can disrupt the functionality of the system. Test
 all changes before implementation to mitigate the risk of operational interruption.
 Treat public IP (PIP) addresses as high-risk assets   because they're easy to access and
 have a broad worldwide reach. To reduce exposure, remove unnecessary internet access
 to the workload. Use shared public IP addresses that Microsoft services, like Azure Front
 Door, provide. These services are designed to be internet-facing, and they block access
 to disallowed protocols. Many such services perform initial checks on incoming requests
 at the network edge. With a dedicated PIP, you're responsible for managing its security
 aspects, allowing or blocking ports, and scanning incoming requests to ensure their
 validity.
 For internet-facing applications,   restrict access by adding a layer-7   service that can filter
 invalid traffic. Explore native services that enforce distributed denial-of-service (DDoS)
 Networking
protection, have web application firewalls, and provide protection at the edge before
 traffic reaches the application tier.
 Domain Name System (DNS) hardening is another network security practice. To ensure
 that the DNS infrastructure is secure, we recommend that you   use trusted DNS
 resolvers . To validate information from DNS resolvers and provide an extra layer of
 security, when possible, use a DNS security protocol for highly sensitive DNS zones. To
 prevent attacks such as DNS cache poisoning, DDoS attacks, and amplification attacks,
 explore other DNS-related security controls such as query rate limiting, response rate
 limiting, and DNS cookies.
 Remove unused or default accounts.   Disable unused authentication and authorization
 methods.
 Disable legacy authentication methods   because they're frequently attack vectors. Old
 protocols often lack attack-counter measures, such as account lockouts. Externalize your
 authentication requirements to your identity provider (IdP), such as Microsoft Entra ID.
 Prefer federation over creating duplicate identities.   If an identity is compromised, it's
 easier to revoke its access when it's centrally managed.
 Understand platform capabilities   for enhanced authentication and authorization.
 Harden access controls by taking advantage of multifactor authentication, passwordless
 authentication, Conditional Access, and other features that Microsoft Entra ID offers to
 verify identity. You can add extra protection around sign-in events and reduce the scope
 in which an attacker can make a request.
 Use managed identities   and workload identities with no credentials where possible.
 Credentials can be leaked. For more information, see   Recommendations for protecting
 application secrets .
 Use the least-privilege approach for your management processes.   Remove
 unnecessary role assignments and perform regular Microsoft Entra access reviews. Use
 role assignment descriptions to keep a paper trail of justifications, which is crucial for
 audits.
 The preceding hardening recommendations for networking and identity apply to
 individual cloud services. For networking, pay special attention to   service-level firewalls ,
 and evaluate their inbound rules.
 Identity
 Cloud resources
Discover and disable unused capabilities   or features, such as unused data plane access
 and product features, that other components might cover. For example, App Service
 supports Kudu, which provides FTP deployments, remote debugging, and other features.
 If you don't need those features, turn them off.
 Always   keep up with the Azure roadmap and the workload roadmap . Apply patching
 and versioning updates that Azure services offer. Allow platform-provided updates, and
 subscribe to automated update channels.
 Risk : Cloud resources often have requirements for allowances or must run in
 documented configurations to be considered   supported . Some hardening
 techniques, such as aggressively blocking outbound traffic, can cause a service to
 fall outside a supported configuration, even if the service operates normally.
 Understand each cloud resource's runtime requirements from your platform to
 ensure that you maintain support for that resource.
 Evaluate areas where your application might inadvertently leak information. For
 example, suppose you have an API that retrieves user information. A request might have
 a valid user ID, and your application returns a 403 error. But with an invalid customer ID,
 the request returns a 404 error. Then you're effectively leaking information about your
 user IDs.
 There might be more subtle cases. For example, the response latency with a valid user
 ID is higher than an invalid customer ID.
 Consider implementing application hardening in the following areas:
 Input validation and sanitization : Prevent injection attacks such as SQL injection
 and cross-site scripting (XSS) by validating and sanitizing all user inputs. Automate
 input sanitization by using input validation libraries and frameworks.
 Session management : Protect session identifiers and tokens from theft or session
 fixation attacks by using secure session management techniques. Implement
 session timeouts, and enforce reauthentication for sensitive actions.
 Error management : Implement custom error handling to minimize exposing
 sensitive information to attackers. Securely log errors and monitor these logs for
 suspicious activity.
 HTTP security headers : Mitigate common web vulnerabilities by utilizing security
 headers in HTTP responses, such as the Content Security Policy (CSP), X-Content-
 Applications
Type-Options, and X-Frame-Options.
 API security : Secure your APIs with proper authentication and authorization
 mechanisms. To further enhance security, implement rate limiting, request
 validation, and access controls for API endpoints.
 Follow secure coding practices when you develop and maintain applications. Regularly
 conduct code reviews and scan applications for vulnerabilities. For more information,
 see   Recommendations for securing a development lifecycle .
 Also harden other non-runtime resources. For example,   reduce your build operations
 footprint   by taking an inventory of all assets and removing unused assets from your
 pipeline. Then,   pull in tasks that are published by trusted sources , and only run tasks
 that are validated.
 Determine if you need Microsoft-hosted or self-hosted build agents.   Self-hosted build
 agents need extra management and must be hardened .
 From an observability perspective,   implement a process for reviewing logs   for potential
 breaches. Regularly review and update access control rules based on access logs. Work
 with central teams to analyze security information event management (SIEM) and
 security orchestration automated response (SOAR) logs to detect anomalies.
 Consider requiring PAWs or SAWs for privileged management operations. PAWs and
 SAWs are hardened physical devices that offer significant security advantages, but their
 implementation requires careful planning and management. For more information, see
 Securing devices as part of the privileged access story .
 Microsoft Defender for Cloud offers several hardening capabilities:
 Server hardening
 Adaptive network hardening
 Docker host hardening
 The Center for Internet Security (CIS) offers hardened images in Azure Marketplace.
 You can use Azure VM Image Builder to build a repeatable process for hardened OS
 images. Common Base Linux-Mariner is a hardened Linux distribution that's developed
 Management operations
 Azure facilitation
by Microsoft that follows security standards and industry certifications. You can use it
 with Azure infrastructure products to build workload implementations.
 The following procedure is an example of how to harden an operating system:
 1.   Reduce the footprint . Remove unnecessary components in an image. Install only
 what you need.
 2.   Fine-tune configurations . Disable unused accounts. The default configuration of
 operating systems has extra accounts that are linked to security groups. If you
 don't use those accounts, disable or remove them from the system. Extra identities
 are threat vectors that can be used to gain access to the server.
 Disable unnecessary access to the file system. Encrypt the file system and fine-tune
 access controls for identity and networking.
 Run only what's needed. Block applications and services that run by default.
 Approve only applications and services that are needed for workload functionality.
 3.   Maintain defenses . Regularly update operating system components with the latest
 security updates and patches to mitigate known vulnerabilities.
 Cloud Adoption Framework for Azure provides guidance about creating centralized
 identity and access management functions. For more information, see   Azure identity
 and access management design area .
 Adaptive network hardening
 Recommendations for protecting application secrets
 Recommendations for securing a development lifecycle
 Securing devices as part of the privileged access story
 Server hardening
 CIS benchmarks
 Example
 Organizational alignment
 Related links
 Community links
Refer to the complete set of recommendations.
 Security checklist
 Security checklist
Recommendations for protecting
 application secrets
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Security checklist recommendation:
 SE:09   Protect application secrets by hardening their storage and restricting access and
 manipulation and by auditing those actions. Run a reliable and regular rotation
 process that can improvise rotations for emergencies.
 This guide describes the recommendations for securing sensitive information in
 applications. Proper management of secrets is crucial for maintaining the security and
 integrity of your application, workload, and associated data. Improper handling of
 secrets can lead to data breaches, service disruption, regulatory violations, and other
 issues.
 Credentials, such as API keys, Open Authorization (OAuth) tokens, and Secure Shell
 (SSH) keys are secrets. Some credentials, such as client-side OAuth tokens, can be
 dynamically created at runtime. Dynamic secrets still need to be safeguarded despite
 their temporary nature. Noncredential information, like certificates and digital signature
 keys, can also be sensitive. Compliance requirements might cause configuration settings
 that aren't typically considered secret to be treated as application secrets.
 Definitions
 Term   Definition
 Certificates   Digital files that hold the public keys for encryption or decryption.
 Credentials   Information that's used to verify the identity of the publisher or consumer in a
 communication channel.
 Credential
 scanning
 The process of validating source code to make sure secrets aren't included.
 Encryption   The process by which data is made unreadable and locked with a secret code.
 Key   A secret code that's used to lock or unlock encrypted data.
 Least-privilege
 access
 A Zero Trust principle that aims at minimizing a set of permissions to complete
 a job function.
 Managed
 identity
 An identity that's assigned to resources and managed by Azure.
Term   Definition
 Nonsecret   Information that doesn't jeopardize the security posture of the workload if it's
 leaked.
 Rotation   The process of regularly updating secrets so that, if they're compromised,
 they're available only for a limited time.
 Secret   A confidential component of the system that facilitates communication
 between workload components. If leaked, secrets can cause a breach.
 X.509   A standard that defines the format of public key certificates.
 Your secret management strategy should minimize secrets as much as possible and
 integrate them into the environment by taking advantage of platform features. For
 example, if you use a managed identity for your application, access information isn't
 embedded in connection strings and it's safe to store the information in a configuration
 file. Consider the following areas of concern before storing and managing secrets:
 Created secrets should be kept in secure storage with strict access controls.
 Secret rotation is a proactive operation, whereas revocation is reactive.
 Only trusted identities should have access to secrets.
 You should maintain an audit trail to inspect and validate access to secrets.
 Build a strategy around these points to help prevent identity theft, avoid repudiation,
 and minimize unnecessary exposure to information.
 ）   Important
 Don't treat nonsecrets like secrets.   Secrets require operational rigor that's
 unnecessary for nonsecrets and that might result in extra costs.
 Application configuration settings, such as URLs for APIs that the application uses,
 are an example of nonsecrets. This information shouldn't be stored with the
 application code or application secrets. Consider using a dedicated configuration
 management system such as Azure App Configuration to manage these settings.
 For more information, see   What is Azure App Configuration? .
 Key design strategies
 Safe practices for secret management
If possible, avoid creating secrets. Find ways to   delegate responsibility to the platform .
 For example, use the platform's built-in managed identities to handle credentials. Fewer
 secrets result in reduced surface area and less time spent on secret management.
 We recommend that keys have three distinct roles: user, administrator, and auditor. Role
 distinction helps to ensure that only trusted identities have access to secrets with the
 appropriate level of permission. Educate developers, administrators, and other relevant
 personnel about the importance of secret management and security best practices.
 You can control access by creating distinct keys for each consumer.   For example, a
 client communicates with a third-party API using a preshared key. If another client needs
 to access the same API, they must use another key. Don't share keys even if two
 consumers have the same access patterns or roles. Consumer scopes might change over
 time, and you can't independently update permissions or distinguish usage patterns
 after a key is shared. Distinct access also makes revocation easier. If a consumer's key is
 compromised, it's easier to revoke or rotate that key without affecting other consumers.
 This guidance applies to different environments. The same key shouldn't be used for
 both preproduction and production environments. If you're responsible for creating
 preshared keys, make sure you create multiple keys to support multiple clients.
 For more information, see   Recommendations for identity and access management .
 Use a secret management system , like Azure Key Vault, to store secrets in a hardened
 environment, encrypt at-rest and in-transit, and audit access and changes to secrets. If
 you need to store application secrets, keep them outside the source code for easy
 rotation.
 Certificates should only be stored in Key Vault or in the OS's certificate store. For
 example, storing an X.509 certificate in a PFX file or on a disk isn't recommended. If you
 need a higher level of security, choose systems that have hardware security module
 (HSM) capabilities instead of software-based secret stores.
 Tradeoff : HSM solutions are offered at a higher cost. You might also see an
 effect on application performance due to added layers of security.
 Preshared keys
 Secret storage
A dedicated secret management system makes it easy to store, distribute, and control
 access to application secrets. Only authorized identities and services should have access
 to secret stores. Access to the system can be restricted via permissions. Always apply the
 least-privilege approach when assigning permissions.
 You also need to control access at the secret level.   Each secret should only have access
 to a single resource scope. Create isolation boundaries so that a component is only able
 to use secrets that it needs. If an isolated component is compromised, it can't gain
 control of other secrets and potentially the entire workload. One way to isolate secrets is
 to use multiple key vaults. There's no added costs for creating extra key vaults.
 Implement auditing and monitoring for secret access.   Log who accesses secrets and
 when to identify unauthorized or suspicious activity. For information about logging from
 a security perspective, see   Recommendations on security monitoring and threat
 detection .
 Have a process in place that maintains secret hygiene.   The longevity of a secret
 influences the management of that secret. To reduce attack vectors, secrets should be
 retired and replaced with new secrets as frequently as possible.
 Handle OAuth access tokens carefully, taking into consideration their time to live.
 Consider if the exposure window needs to be adjusted to a shorter period. Refresh
 tokens must be stored securely with limited exposure to the application. Renewed
 certificates should also use a new key. For information about refresh tokens, see   Secure
 OAuth 2.0 On-Behalf-Of refresh tokens .
 Replace secrets after they reach their end of life, are no longer used by the workload,
 or if they've been compromised.   Conversely, don't retire active secrets unless it's an
 emergency. You can determine a secret's status by viewing access logs. Secret rotation
 processes shouldn't affect the reliability or performance of the workload. Use strategies
 that build redundancy in secrets, consumers, and access methods for smooth rotation.
 For more information on how Azure Storage handles rotation, see   Manage account
 access keys .
 Rotation processes should be automated and deployed without any human interaction.
 Storing secrets in a secret management store that natively supports rotation concepts
 can simplify this operational task.
 Secret rotation
 Safe practices for using secrets
As a secret generator or operator, you should be able to distribute secrets in a safe
 manner. Many organizations use tools to securely share secrets both within the
 organization and externally to partners. In absence of a tool, have a process for properly
 handing off credentials to authorized recipients. Your disaster recovery plans should
 include secret recovery procedures. Have a process for situations where a key is
 compromised or leaked and needs to be regenerated on demand. Consider the
 following best practices for safety when using secrets:
 Don't hard code secrets as static text   in code artifacts such as application code,
 configuration files, and build-deployment pipelines. This high-risk practice makes the
 code vulnerable because secrets are exposed to everyone with read access.
 You can avoid this situation by using managed identities to eliminate the need to store
 credentials. Your application uses its assigned identity to authenticate against other
 resources via the identity provider (IdP). Test in nonproduction environments with fake
 secrets during development to prevent accidental exposure of real secrets.
 Use tools that periodically detect exposed secrets   in your application code and build
 artifacts. You can add these tools as Git precommit hooks that scan for credentials
 before source code commits deploy. Review and sanitize application logs regularly to
 help ensure that no secrets are inadvertently recorded. You can also reinforce detection
 via peer reviews.
 As a workload owner, you need to   understand the secret rotation plan and policies so
 that you can incorporate new secrets with minimal disruption to users.   When a secret
 is rotated, there might be a window when the old secret isn't valid, but the new secret
 hasn't been placed. During that window, the component that the application is trying to
 reach doesn't acknowledge requests. You can minimize these issues by building retry
 logic into the code. You can also use concurrent access patterns that allow you to have
 multiple credentials that can be safely changed without affecting each other.
 Prevent hardcoding
 > [!NOTE]
 If the scanning tools discover a secret, that secret must be considered
 compromised. It should be revoked.
 Respond to secret rotation
Work with the operations team and be part of the change management process.   You
 should let credential owners know when you decommission a part of the application
 that uses credentials that are no longer needed.
 Integrate secret retrieval and configuration into your automated deployment pipeline.
 Secret retrieval helps to ensure secrets are automatically fetched during deployment.
 You can also use secret injection patterns to insert secrets into application code or
 configuration at runtime, which prevents secrets from being accidentally exposed to
 logs or version control.
 Store secrets by using Key Vault.   Store secrets in the Azure secret management system,
 Key Vault, Azure Managed HSM, and other locations. For more information, see   How to
 choose the right key management solution .
 Integrate identity-based access control.   Microsoft Entra ID and managed identities help
 minimize the need for secrets. Microsoft Entra ID offers a highly secure and usable
 experience for access control with built-in mechanisms for handling key rotation, for
 anomalies, and more.
 Use Azure role-based access control (RBAC) to assign permissions to users, groups, and
 applications at a certain scope.
 Use an access model to control key vaults, permissions, and secrets. For more
 information, see   Access model overview .
 Implement secret exposure detection.   Integrate processes in your workload that detect
 suspicious activity and periodically check for exposed keys in your application code.
 Some options include:
 Azure DevOps Credential Scanner task
 Defender for Cloud secret scanning
 Microsoft Defender for Key Vault
 GitHub Secret Scanner
 Don't store keys and secrets for any environment type in application configuration files
 or continuous integration and continuous delivery (CI/CD) pipelines. Developers should
 use   Visual Studio Connected Services   or local-only files to access credentials.
 Azure facilitation
 Related links
Access model overview
 Azure DevOps Credential Scanner task
 Configure the Microsoft Security DevOps Azure DevOps extension
 Configure GitHub Advanced Security for Azure DevOps
 Defender for Cloud secret scanning
 How to choose the right key management solution
 Manage account access keys
 Microsoft Defender for Key Vault
 Recommendations on security monitoring and threat detection
 Recommendations for identity and access management
 Secure OAuth 2.0 On-Behalf-Of refresh tokens for web services
 Visual Studio Connected Services
 GitHub secret scanner
 Refer to the complete set of recommendations.
 Community links
 Security checklist
 Security checklist
Recommendations for monitoring and
 threat detection
 Article   •   02/13/2024
 Applies to this Azure Well-Architected Framework Security checklist recommendation:
 SE:10   Implement a holistic monitoring strategy that relies on modern threat detection
 mechanisms that can be integrated with the platform. Mechanisms should reliably
 alert for triage and send signals into existing SecOps processes.
 This guide describes the recommendations for monitoring and threat detection.
 Monitoring is fundamentally a process of   getting information about events that have
 already occurred . Security monitoring is a practice of capturing information at different
 altitudes of the workload (infrastructure, application, operations) to   gain awareness of
 suspicious activities . The goal is to predict incidents and learn from past events.
 Monitoring data provides the basis of post-incident analysis of what occurred to help
 incident response and forensic investigations.
 Monitoring is an Operational Excellence approach that's applied across all Well-
 Architected Framework pillars. This guide provides recommendations only from a
 security perspective. General concepts of monitoring, like code instrumentation, data
 collection, and analysis, are out of scope for this guide. For information about core
 monitoring concepts, see   Recommendations for designing and building an observability
 framework .
 Definitions
 Term   Definition
 Audit logs   A record of activities in a system.
 Security information and
 event management (SIEM)
 An approach that uses built-in threat detection and intelligence
 capabilities based on data that's aggregated from multiple
 sources.
 Threat detection   A strategy for detecting deviations from expected actions by
 using collected, analyzed, and correlated data.
 ﾉ   Expand table
 ﾉ   Expand table
Term   Definition
 Threat intelligence   A strategy for interpreting threat detection data to detect
 suspicious activity or threats by examining patterns.
 Threat prevention   Security controls that are placed in a workload at various
 altitudes to protect its assets.
 The main purpose of security monitoring is   threat detection . The primary objective is to
 prevent potential security breaches and maintain a secure environment. However, it's
 equally important to recognize that not all threats can be preemptively blocked. In such
 instances, monitoring also serves as a mechanism to identify the cause of a security
 incident that has occurred despite the prevention efforts.
 Monitoring can be approached from various perspectives:
 Monitor at various altitudes.   Observing from   various altitudes   is the process of
 getting information about user flows, data access, identity, networking, and even
 the operating system. Each of these areas offers unique insights that can help you
 identify deviations from expected behaviors that are established against the
 security baseline. Conversely, continuously monitoring a system and applications
 over time can   help establish that baseline posture . For example, you might
 typically see around 1,000 sign-in attempts in your identity system every hour. If
 your monitoring detects a spike of 50,000 sign-in attempts during a short period,
 an attacker might be trying to gain access to your system.
 Monitor at various scopes of impact.   It's critical to   observe the application and
 the platform . Assume an application user accidentally gets escalated privileges or
 a security breach occurs. If the user performs actions beyond their designated
 scope, the impact might be confined to actions that other users can perform.
 However, if an internal entity compromises a database, the extent of the potential
 damage is uncertain.
 If a compromise occurs on the Azure resource side, the impact could be global,
 affecting all entities that interact with the resource.
 The blast radius or impact scope could be significantly different, depending on
 which of these scenarios occurs.
 Use specialized monitoring tools.   It's critical to invest in   specialized tools   that can
 continuously scan for anomalous behavior that might indicate an attack. Most of
 Key design strategies
these tools have   threat intelligence capabilities   that can perform predictive
 analysis based on a large volume of data and known threats. Most tools aren't
 stateless and incorporate a deep understanding of telemetry in a security context.
 The tools need to be platform-integrated or at least platform-aware to get deep
 signals from the platform and make predictions with high fidelity. They must be
 able to generate alerts in a timely manner with enough information to conduct
 proper triage. Using too many diverse tools can lead to complexity.
 Use monitoring for incident response.   Aggregated data, transformed into
 actionable intelligence,   enables swift and effective reactions   to incidents.
 Monitoring   helps with post-incident activities . The goal is to collect enough data
 to analyze and understand what happened. The process of monitoring captures
 information on past events to enhance reactive capabilities and potentially predict
 future incidents.
 The following sections provide recommended practices that incorporate the preceding
 monitoring perspectives.
 The objective is to maintain a   comprehensive audit trail   of events that are significant
 from a security perspective. Logging is the most common way to capture access
 patterns. Logging must be performed for the application and the platform.
 For an audit trail, you need to   establish the   what ,   when , and   who   that's associated with
 actions . You need to identify the specific timeframes when actions are performed. Make
 this assessment in your threat modeling. To counteract a repudiation threat, you should
 establish strong logging and auditing systems that result in a record of activities and
 transactions.
 The following sections describe use cases for some common altitudes of a workload.
 Your application should be designed to provide runtime visibility when events occur.
 Identify critical points within your application and establish logging for these points.
 For example, when a user logs into the application, capture the user's identity, source
 location, and other relevant information. It's important to acknowledge any escalation in
 user privileges, the actions performed by the user, and whether the user accessed
 sensitive information in a secure data store. Keep track of activities for the user and the
 user session.
 Capture data to keep a trail of activities
 Application user flows
To facilitate this tracking, code should be   instrumented via structured logging . Doing
 so enables easy and uniform querying and filtering of the logs.
 Maintain a thorough   record of access patterns for the application and modifications to
 platform resources . Have robust activity logs and threat detection mechanisms,
 particularly for identity-related activities, because attackers often attempt to manipulate
 identities to gain unauthorized access.
 Implement comprehensive logging by   using all available data points . For example,
 include the client IP address to differentiate between regular user activity and potential
 threats from unexpected locations. All logging events should be timestamped by the
 server.
 Record all resource access activities , capturing who's doing what and when they're
 doing it. Instances of privilege escalation are a significant data point that should be
 logged. Actions related to account creation or deletion by the application must also be
 recorded. This recommendation extends to application secrets. Monitor who accesses
 secrets and when they're rotated.
 Although logging successful actions is important,   recording failures is necessary from a
 security perspective . Document any violations, like a user attempting an action but
 encountering an authorization failure, access attempts for nonexistent resources, and
 other actions that seem suspicious.
 By monitoring network packets and their sources, destinations, and structures, you gain
 visibility into access patterns at the network level.
 Your segmentation design should   enable observation points at the boundaries   to
 monitor what crosses them and log that data. For example, monitor subnets that have
 ）   Important
 You need to enforce responsible logging to maintain the confidentiality and
 integrity of your system. Secrets and sensitive data must not appear in logs. Be
 aware of leaking personal data and other compliance requirements when you
 capture this log data.
 Identity and access monitoring
 Network monitoring
network security groups that generate flow logs. Also monitor firewall logs that show
 the flows that were allowed or denied.
 There are access logs for inbound connection requests. These logs record the source IP
 addresses that initiate the requests, the type of request (GET, POST), and all other
 information that's part of the requests.
 Capturing DNS flows is a significant requirement for many organizations. For instance,
 DNS logs can help identify which user or device initiated a particular DNS query . By
 correlating DNS activity with user/device authentication logs, you can track activities to
 individual clients. This responsibility often extends to the workload team, especially if
 they deploy anything that makes DNS requests part of their operation. DNS traffic
 analysis is a key aspect of platform security observability.
 It's important to monitor unexpected DNS requests or DNS requests that are directed
 toward known command and control endpoints.
 Tradeoff :   Logging all network activities can result in a large amount of data.
 Every request from layer 3 can be recorded in a flow log, including every transaction
 that crosses a subnet boundary. Unfortunately, it's not possible to capture only
 adverse events because they can only be identified after they occur. Make strategic
 decisions about the type of events to capture and how long to store them. If you're
 not careful, managing the data can be overwhelming. There's also a tradeoff on the
 cost of storing that data.
 Because of the tradeoffs, you should consider whether the benefit of network
 monitoring of your workload is sufficient to justify the costs. If you have a web
 application solution with a high request volume and your system makes extensive use of
 managed Azure resources, the cost might outweigh the benefits. On the other hand, if
 you have a solution that's designed to use virtual machines with various ports and
 applications, it might be important to capture and analyze network logs.
 To maintain the integrity of your system, you should have an accurate and up-to-date
 record of system state. If there are changes, you can use this record to promptly address
 any issues that arise.
 Build processes should also emit telemetry.   Understanding the security context of
 events is key. Knowing what triggered the build process, who triggered it, and when it
 was triggered can provide valuable insights.
 Capture system changes
Track   when resources are created and when they're decommissioned . This information
 must be extracted from the platform. This information provides valuable insights for
 resource management and accountability.
 Monitor   drift in resource configuration . Document any change to an existing resource.
 Also keep track of changes that don't complete as part of a rollout to a fleet of
 resources. Logs must capture the specifics of the change and the exact time it occurred.
 Have a comprehensive view, from a patching perspective, of whether the system is up-
 to-date and secure.   Monitor routine update processes   to verify that they complete as
 planned. A security patching process that doesn't complete should be considered a
 vulnerability. You should also maintain an inventory that records the patch levels and
 any other required details.
 Change detection also applies to the operating system.   This involves tracking whether
 services are added or turned off. It also includes monitoring for the addition of new
 users to the system. There are tools that are designed to target an operating system.
 They help with context-less monitoring in the sense that they don't target the
 functionality of the workload. For example, file integrity monitoring is a critical tool that
 enables you to track changes in system files.
 You should set up alerts for these changes, particularly if you don't expect them to occur
 often.
 In your test plans,   include the validation of logging and alerting   as prioritized test
 cases.
 Data collected from these monitoring activities must be stored in data sinks where it can
 be thoroughly   examined, normalized, and correlated . Security data should be persisted
 outside the system's own data stores. Monitoring sinks, whether they're localized or
 central, must outlive the data sources. The   sinks can't be ephemeral   because sinks are
 the source for intrusion detection systems.
 Networking logs can be verbose and take up storage.   Explore different tiers in storage
 systems . Logs can naturally transition to colder storage over time. This approach is
 ）   Important
 When you roll out to production, be sure that alerts are configured to catch
 anomalous activity that's detected on the application resources and build process.
 Store, aggregate, and analyze data
beneficial because older flow logs typically aren't used actively and are only needed on
 demand. This method ensures efficient storage management while also ensuring that
 you can access historical data when you need to.
 The flows of your workload are typically a composite of multiple logging sources.
 Monitoring data must be   analyzed intelligently across all those sources . For example,
 your firewall will only block traffic that reaches it. If you have a network security group
 that has already blocked certain traffic, that traffic isn't visible to the firewall. To
 reconstruct the sequence of events, you need to aggregate data from all components
 that are in flow and then aggregate data from all flows. This data is particularly useful in
 a post-incident response scenario when you're trying to understand what happened.
 Accurate timekeeping is essential. For security purposes, all systems need to use a
 network time source so that they're always in sync.
 You can use a system like security information and event management (SIEM) to
 consolidate security data in a central location   where it can be correlated across various
 services. These systems have   built-in threat detection   mechanisms. They can   connect to
 external feeds   to obtain threat intelligence data. Microsoft, for example, publishes
 threat intelligence data that you can use. You can also buy threat intelligence feeds from
 other providers, like Anomali and FireEye. These feeds can provide valuable insights and
 enhance your security posture. For threat insights from Microsoft, see   Security Insider   .
 A SIEM system can   generate alerts   based on correlated and normalized data. These
 alerts are a significant resource during an incident response process.
 Tradeoff : SIEM systems can be expensive, complex, and require specialized
 skills. However, if you don't have one, you might need to correlate data on your
 own. This can be a time-consuming and complex process.
 SIEM systems are usually managed by an organization's central teams. If your
 organization doesn't have one, consider advocating for it. It could alleviate the burden
 of manual log analysis and correlation to allow more efficient and effective security
 management.
 Some cost-effective options are provided by Microsoft. Many Microsoft Defender
 products provide the alerting functionality of a SIEM system, but without a data-
 aggregation feature.
 By combining several smaller tools, you can emulate some functions of a SIEM system.
 However, you need to know that these makeshift solutions might not be able to
 Centralized threat detection with correlated logs
perform correlation analysis. These alternatives can be useful, but they might not fully
 replace the functionality of a dedicated SIEM system.
 Be proactive about threat detection   and be vigilant for signs of abuse, like identity
 brute force attacks on an SSH component or an RDP endpoint. Although external
 threats might generate a lot of noise, especially if the application is exposed to the
 internet,   internal threats are often a greater concern . An unexpected brute force attack
 from a trusted network source or an inadvertent misconfiguration, for instance, should
 be investigated immediately.
 Keep up with your hardening practices.   Monitoring isn't a substitute for proactively
 hardening your environment. A larger surface area is prone to more attacks. Tighten
 controls as much as practice. Detect and disable unused accounts, remove unused ports,
 and use a web application firewall, for example. For more information about hardening
 techniques, see   Recommendations on security hardening .
 Signature-based detection   can inspect a system in detail. It involves looking for signs or
 correlations between activities that might indicate a potential attack. A detection
 mechanism might identify certain characteristics that are indicative of a specific type of
 attack. It might not always be possible to directly detect the command-and-control
 mechanism of an attack. However, there are often hints or patterns associated with a
 particular command-and-control process. For example, an attack might be indicated by
 a certain flow rate from a request perspective, or it might frequently access domains
 that have specific endings.
 Detect   anomalous user access patterns   so that you can identify and investigate
 deviations from expected patterns. This involves comparing current user behavior with
 past behavior to spot anomalies. Although it might not be feasible to perform this task
 manually, you can use threat intelligence tools to do it. Invest in   User and Entity
 Behavior Analytics (UEBA) tools   that collect user behavior from monitoring data and
 analyze it. These tools can often perform predictive analysis that maps suspicious
 behaviors to potential types of attack.
 Detect threats during pre-deployment and post-deployment stages.   During the
 predeployment phase, incorporate vulnerability scanning into pipelines and take
 necessary actions based on the results. Post-deployment, continue to conduct
 vulnerability scanning. You can use tools like Microsoft Defender for Containers, which
 scans container images. Include the results in the collected data. For information about
 secure development practices, see   Recommendations for using safe deployment
 practices .
 Detect abuse
Take advantage of platform-provided detection mechanisms and measures.   For
 example, Azure Firewall can analyze traffic and block connections to untrusted
 destinations. Azure also provides ways to detect and protect against distributed denial-
 of-service (DDoS) attacks.
 Azure Monitor   provides observability across your entire environment. With no
 configuration, you automatically get platform metrics, activity logs, and diagnostics logs
 from most of your Azure resources. The activity logs provide detailed diagnostic and
 auditing information.
 Set up alerts based on predefined or custom metrics and logs to get notifications when
 specific security-related events or anomalies are detected.
 For more information, see   Azure Monitor documentation .
 Microsoft Defender for Cloud   provides built-in capabilities for threat detection. It
 operates on collected data and analyzes logs. Because it's aware of the types of logs
 generated, it can use built-in rules to make informed decisions. For example, it checks
 lists of potentially compromised IP addresses and generates alerts.
 Enable built-in threat protection services for Azure resources. For example, enable
 Microsoft Defender for Azure resources, like virtual machines, databases, and containers,
 to detect and protect against known threats.
 Defender for Cloud provides cloud workload protection platform (CWPP) capabilities for
 threat detection of all workload resources.
 For more information, see   What is Microsoft Defender for Cloud? .
 Alerts generated by Defender can also feed into SIEM systems.   Microsoft Sentinel   is the
 native offering. It uses AI and machine learning to detect and respond to security threats
 in real time. It provides a centralized view of security data and facilitates proactive threat
 hunting and investigation.
 Azure facilitation
 > [!NOTE]
 Platform logs aren't available indefinitely. You need to keep them so that you can
 review them later for auditing purposes or offline analysis. Use Azure storage
 accounts for long-term/archival storage. In Azure Monitor, specify a retention
 period when you enable diagnostic settings for your resources.
For more information, see   What is Microsoft Sentinel? .
 Microsoft Sentinel can also use threat intelligence feeds from various sources. For more
 information, see   Threat intelligence integration in Microsoft Sentinel .
 Microsoft Sentinel can analyze user behavior from monitoring data. For more
 information, see   Identify advanced threats with User and Entity Behavior Analytics
 (UEBA) in Microsoft Sentinel .
 Defender and Microsoft Sentinel work together, despite some overlap in functionality.
 This collaboration enhances your overall security posture by helping to ensure
 comprehensive threat detection and response.
 Take advantage of   Azure Business Continuity Center   to identify gaps in your business
 continuity estate and defend against threats like ransomware attacks, malicious
 activities, and rogue-administrator incidents. For more information, see   What is Azure
 Business Continuity Center? .
 Review all logs, including raw traffic, from your network devices.
 Security group logs. Review   flow logs   and diagnostic logs.
 Azure Network Watcher. Take advantage of the   packet capture   feature to set alerts
 and gain access to real-time performance information at the packet level.
 Packet capture tracks traffic in and out of virtual machines. You can use it to run
 proactive captures based on defined network anomalies, including information
 about network intrusions.
 For an example, see   Monitor networks proactively with alerts and Azure Functions
 using Packet Capture .
 Monitor identity-related risk events on potentially compromised identities and
 remediate those risks. Review the reported risk events in these ways:
 Use Microsoft Entra ID reporting. For more information, see   What is Identity
 Protection?   and   Identity Protection .
 Use Identity Protection risk detection API members to get programmatic access to
 security detections via Microsoft Graph. For more information, see   riskDetection
 Networking
 Identity
and   riskyUser .
 Microsoft Entra ID uses adaptive machine learning algorithms, heuristics, and known
 compromised credentials (user name and password pairs) to detect suspicious actions
 that are related to your user accounts. These user name and password pairs are surfaced
 by monitoring the public and dark web and by working with security researchers, law
 enforcement, security teams at Microsoft, and others.
 DevOps advocates change management of workloads via continuous integration and
 continuous delivery (CI/CD). Be sure to add security validation in the pipelines. Follow
 the guidance described in   Securing Azure Pipelines .
 Recommendations for designing and creating an observability framework
 Security Insider
 Recommendations for hardening resources
 Recommendations for using safe deployment practices
 Azure Monitor documentation
 What is Microsoft Defender for Cloud?
 What is Microsoft Sentinel?
 Threat intelligence integration in Microsoft Sentinel
 Identify advanced threats with User and Entity Behavior Analytics (UEBA) in
 Microsoft Sentinel
 Tutorial: Log network traffic to and from a virtual machine using the Azure portal
 Packet capture
 Monitor networks proactively with alerts and Azure Functions using Packet Capture
 What is Identity Protection?
 Identity Protection
 riskDetection
 riskyUser
 Learn how to add continuous security validation to your CI/CD pipeline
 Refer to the complete set of recommendations.
 Azure Pipelines
 Related links
 Security checklist
 Security checklist
Feedback
 Was this page helpful?      Yes      No
Recommendations for security testing
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Security checklist recommendation:
 SE:11   Establish a comprehensive testing regimen that combines approaches to prevent
 security issues, validate threat prevention implementations, and test threat
 detection mechanisms.
 Rigorous testing is the foundation of good security design. Testing is a tactical form of
 validation to make sure controls are working as intended. Testing is also a proactive way
 to detect vulnerabilities in the system.
 Establish testing rigor through cadence and verification from multiple perspectives. You
 should include inside-out viewpoints that test platform and infrastructure and outside-in
 evaluations that test the system like an external attacker.
 This guide provides recommendations for testing the security posture of your workload.
 Implement these testing methods to improve your workload's resistance to attacks and
 maintain confidentiality, integrity, and availability of resources.
 Definitions
 Term   Definition
 Application security
 testing (AST)
 A Microsoft Security Development Lifecycle (SDL) technique that uses
 white-box and black-box testing methodologies to check for security
 vulnerabilities in code.
 Black-box testing   A testing methodology that validates the externally visible application
 behavior without knowledge of the internals of the system.
 Blue team   A team that defends against the attacks of the red team in a war game
 exercise.
 Penetration testing   A testing methodology that uses ethical hacking techniques to validate
 the security defenses of a system.
 Red team   A team that plays the role of an adversary and attempts to hack the
 system in a war game exercise.
 Security Development
 Lifecycle (SDL)
 A set of practices provided by Microsoft that supports security
 assurance and compliance requirements.
 Software development
 lifecycle (SDLC)
 A multistage, systematic process for developing software systems.
Term   Definition
 White-box testing   A testing methodology where the structure of the code is known to the
 practitioner.
 Testing is a nonnegotiable strategy, especially for security. It allows you to proactively
 discover and address security issues before they can be exploited and to verify that the
 security controls that you implemented are functioning as designed.
 The scope of testing must include the application, infrastructure, and automated and
 human processes.
 SDL includes several types of tests that catch vulnerabilities in code, verify runtime
 components, and use ethical hacking to test the security resilience of the system. SDL is
 a key shift-left activity. You should run tests like static code analysis and automated
 scanning of infrastructure as code (IaC) as early in the development process as possible.
 Be involved in test planning.   The workload team might not design the test cases. That
 task is often centralized in the enterprise or completed by external security experts. The
 workload team should be involved in that design process to ensure that security
 assurances integrate with the application's functionality.
 Think like an attacker.   Design your test cases with the assumption that the system has
 been attacked. That way, you can uncover the potential vulnerabilities and prioritize the
 tests accordingly.
 Run tests in a structured manner and with a repeatable process.   Build your testing
 rigor around cadence, types of tests, driving factors, and intended outcomes.
 Use the right tool for the job.   Use tools that are configured to work with the workload.
 If you don't have a tool, buy the tool. Don't build it. Security tools are highly specialized,
 and building your own tool might introduce risks. Take advantage of the expertise and
 Key design strategies
 > [!NOTE]
 This guidance makes a distinction between testing and incident response. Although
 testing is a detection mechanism that ideally fixes issues prior to production, it
 shouldn't be confused with the remediation or investigation that's done as part of
 incident response. The aspect of recovering from security incidents is described in
 Incident Response recommendations .
tools offered by central SecOps teams or by external means if the workload team
 doesn't have that expertise.
 Set up separate environments.   Tests can be classified as destructive or nondestructive.
 Nondestructive tests aren't invasive. They indicate there's a problem, but they don't alter
 functionality in order to remediate the problem. Destructive tests are invasive and might
 damage functionality by deleting data from a database.
 Testing in production environments gives you the best information but causes the most
 disruption. You tend to do only nondestructive tests in production environments. Testing
 in nonproduction environments is typically less disruptive but might not accurately
 represent the production environment's configuration in ways that are important to
 security.
 If you deploy by using IaC and automation, consider whether you can create an isolated
 clone of your production environment for testing. If you have a continuous process for
 routine tests, we recommend using a dedicated environment.
 Always evaluate the test results.   Testing is a wasted effort if the results aren't used to
 prioritize actions and make improvements upstream. Document the security guidelines,
 including best practices, that you uncover. Documentation that captures results and
 remediation plans educates the team about the various ways that attackers might try to
 breach security. Conduct regular security training for developers, admins, and testers.
 When you design your test plans, think about the following questions:
 How often do you expect the test to run, and how does it affect your environment?
 What are the different test types that you should run?
 Test the workload regularly to make sure changes don't introduce security risks and that
 there aren't any regressions. The team must also be ready to respond to organizational
 security validations that might be conducted at any time. There are also tests that you
 can run in response to a security incident. The following sections provide
 recommendations on the frequency of tests.
 Routine tests are conducted at a regular cadence, as part of your standard operating
 procedures and to meet compliance requirements. Various tests might be run at
 different cadences, but the key is that they're conducted periodically and on a schedule.
 How often do you expect the tests to run?
 Routine tests
You should integrate these tests into your SDLC because they provide defense in depth
 at each stage. Diversify the test suite to verify assurances for identity, data storage and
 transmission, and communication channels. Conduct the same tests at different points
 in the lifecycle to ensure that there aren't any regressions. Routine tests help establish
 an initial benchmark. However that's just a starting point. As you uncover new issues at
 the same points of the lifecycle, you add new test cases. The tests also improve with
 repetition.
 At each stage, these tests should validate code that's added or removed or
 configuration settings that have changed in order to detect the security impact of those
 changes. You should improve the tests' efficacy with automation, balanced with peer
 reviews.
 Consider running security tests as part of an automated pipeline or scheduled test run.
 The sooner you discover security issues, the easier it is to find the code or configuration
 change that causes them.
 Don't rely only on automated tests. Use manual testing to detect vulnerabilities that
 only human expertise can catch. Manual testing is good for exploratory use cases and
 finding unknown risks.
 Improvised tests provide point-in-time validation of security defenses. Security alerts
 that might affect the workload at that time trigger these tests. Organizational mandates
 might require a pause-and-test mindset to verify the effectiveness of defense strategies
 if the alert escalates to an emergency.
 The benefit of improvised tests is preparedness for a real incident. These tests can be a
 forcing function to do user acceptance testing (UAT).
 The security team might audit all workloads and run these tests as needed. As a
 workload owner, you need to facilitate and collaborate with security teams. Negotiate
 enough lead time with security teams so that you can prepare. Acknowledge and
 communicate to your team and stakeholders that these disruptions are necessary.
 In other cases, you might be required to run tests and report the security state of the
 system against the potential threat.
 Tradeoff : Because improvised tests are disruptive events, expect to reprioritize
 tasks, which may delay other planned work.
 Improvised tests
Risk : There's risk of the unknown. Improvised tests might be one-time efforts
 without established processes or tools. But the predominant risk is the potential
 interruption of the rhythm of business. You need to evaluate those risks relative to
 the benefits.
 There are tests that detect the cause of a security incident at its source. These security
 gaps must be resolved to make sure the incident isn't repeated.
 Incidents also improve test cases over time by uncovering existing gaps. The team
 should apply the lessons learned from the incident and routinely incorporate
 improvements.
 Tests can be categorized by   technology   and by   testing methodologies . Combine those
 categories and approaches within those categories to get complete coverage.
 By adding multiple tests and types of tests, you can uncover:
 Gaps in security controls or compensating controls.
 Misconfigurations.
 Gaps in observability and detection methods.
 A good threat modeling exercise can point to key areas to ensure test coverage and
 frequency. For recommendations on threat modeling, see   Recommendations for
 securing a development lifecycle .
 Most tests described in these sections can be run as routine tests. However, repeatability
 can incur costs in some cases and cause disruption. Consider those tradeoffs carefully.
 Here are some examples of types of tests and their focus areas. This list isn't exhaustive.
 Test the entire stack, including the application stack, front end, back end, APIs,
 databases, and any external integrations.
 Data security: Test the effectiveness of data encryption and access controls to
 ensure data is properly protected from unauthorized access and tampering.
 Security incident tests
 What are the different types of tests?
 Tests that validate the technology stack
Network and connectivity: Test your firewalls to ensure they only allow expected,
 allowed, and safe traffic to the workload.
 Application: Test source code through application security testing (AST) techniques
 to make sure that you follow secure coding practices and to catch runtime errors
 like memory corruption and privilege issues. For details, see these   community links .
 Identity: Evaluate whether the role assignments and conditional checks work as
 intended.
 There are many perspectives on testing methodologies. We recommend tests that
 enable threat hunting by simulating real-world attacks. They can identify potential threat
 actors, their techniques, and their exploits that pose a threat to the workload. Make the
 attacks as realistic as possible. Use all the potential threat vectors that you identify
 during threat modeling.
 Here are some advantages of testing through real-world attacks:
 When you make these attacks a part of routine testing, you use an outside-in
 perspective to check the workload and make sure the defense can withstand an
 attack.
 Based on the lessons they learned, the team upgrades their knowledge and skill
 level. The team improves situational awareness and can self-assess their readiness
 to respond to incidents.
 Risk : Testing in general can affect performance. There might be business
 continuity problems if destructive tests delete or corrupt data. There are also risks
 associated with information exposure; make sure to maintain the confidentiality of
 data. Ensure the integrity of data after you complete testing.
 Some examples of simulated tests include black-box and white-box testing, penetration
 testing, and war game exercises.
 These test types offer two different perspectives. In black-box tests, the internals of the
 system aren't visible. In white-box tests, the tester has a good understanding of the
 application and even has access to code, logs, resource topology, and configurations for
 conducting the experiment.
 Test methodology
 Black-box and white-box testing
Risk : The difference between the two types is upfront cost. White-box testing
 can be expensive in terms of time taken to understand the system. In some cases,
 white-box testing requires you to purchase specialized tools. Black-box testing
 doesn't need ramp-up time, but it might not be as effective. You might need to put
 in extra effort to uncover issues. It's a time investment tradeoff.
 Security experts who aren't part of the organization's IT or application teams conduct
 penetration testing, or   pentesting . They look at the system in the way that malicious
 actors scope an attack surface. Their goal is to find security gaps by gathering
 information, analyzing vulnerabilities, and reporting the results.
 Tradeoff : Penetration tests are improvised and can be expensive in terms of
 disruptions and monetary investment because pentesting is typically a paid offering
 by third-party practitioners.
 Risk : A pentesting exercise might affect the runtime environment and might
 disrupt the availability for normal traffic.
 The practitioners might need access to sensitive data in the entire organization. Follow
 the rules of engagement to ensure that access isn't misused. See the resources listed in
 Related links .
 In this methodology of simulated attacks, there are two teams:
 The   red   team is the adversary attempting to model real-world attacks. If they're
 successful, you find gaps in your security design and evaluate the blast radius
 containment of their breaches.
 The   blue   team is the workload team that defends against the attacks. They test
 their ability to detect, respond, and remediate the attacks. They validate the
 defenses that have been implemented to protect workload resources.
 If they're conducted as routine tests, war game exercises can provide ongoing visibility
 and assurance that your defenses work as designed. War game exercises can potentially
 test across levels within your workloads.
 Tests that simulate attacks through penetration testing
 Tests that simulate attacks through war game exercises
A popular choice to simulate realistic attack scenarios is the Microsoft Defender for
 Office 365   Attack simulation training .
 For more information, see   Insights and reports for Attack simulation training .
 For information about red-team and blue-team setup, see   Microsoft Cloud Red
 Teaming   .
 Microsoft Sentinel is a native control that combines security information event
 management (SIEM) and security orchestration automated response (SOAR) capabilities.
 It analyzes events and logs from various connected sources. Based on data sources and
 their alerts, Microsoft Sentinel creates incidents and performs threat analysis for early
 detection. Through intelligent analytics and queries, you can proactively hunt for
 security issues. If there's an incident, you can automate workflows. Also, with workbook
 templates, you can quickly gain insights through visualization.
 For product documentation, see   Hunting capabilities in Microsoft Sentinel .
 Microsoft Defender for Cloud offers vulnerability scanning for various technology areas.
 For details, see   Enable vulnerability scanning with Microsoft Defender Vulnerability
 Management - Microsoft Defender for Cloud .
 The practice of DevSecOps integrates security testing as part of an ongoing and
 continuous improvement mindset. War game exercises are a common practice that's
 integrated into the rhythm of business at Microsoft. For more information, see   Security
 in DevOps (DevSecOps) .
 Azure DevOps supports third-party tools that can be automated as part of the
 continuous integration/continuous deployment pipelines. For details, see   Enable
 DevSecOps with Azure and GitHub - Azure DevOps .
 Follow the rules of engagement to make sure that access isn't misused. For guidance
 about planning and executing simulated attacks, see the following articles:
 Penetration Testing Rules of Engagement
 Penetration testing
 Azure facilitation
 Related links
You can simulate denial of service (DoS) attacks in Azure. Be sure to follow the policies
 laid out in   Azure DDoS Protection simulation testing .
 Application security testing: Tools, types, and best practices - GitHub Resources
 describes the types of testing methodologies that can test the build-time and runtime
 defenses of the application.
 Penetration Testing Execution Standard (PTES)   provides guidelines about common
 scenarios and the activities required to establish a baseline.
 OWASP Top Ten | OWASP Foundation   provides security best practices for applications
 and test cases that cover common threats.
 Refer to the complete set of recommendations.
 Community links
 Security checklist
 Security checklist
Recommendations for security incident
 response
 Article   •   11/14/2023
 Applies to Azure Well-Architected Framework Security checklist recommendation:
 SE:12   Define and test effective incident response procedures that cover a spectrum of
 incidents, from localized issues to disaster recovery. Clearly define which team or
 individual runs a procedure.
 This guide describes the recommendations for implementing a security incident
 response for a workload. If there's a security compromise to a system, a systematic
 incident response approach helps to reduce the time that it takes to identify, manage,
 and mitigate security incidents. These incidents can threaten the confidentiality,
 integrity, and availability of software systems and data.
 Most enterprises have a central security operation team (also known as Security
 Operations Center (SOC), or SecOps). The responsibility of the security operation team is
 to rapidly detect, prioritize, and triage potential attacks. The team also monitors
 security-related telemetry data and investigates security breaches.
 However, you also have a responsibility to protect your workload. It's important that any
 communication, investigation, and hunting activities are a collaborative effort between
 workload team and SecOps team.
 This guide provides recommendations for you and your workload team to help you
 rapidly detect, triage, and investigate attacks.
 Definitions
Term   Definition
 Alert   A notification that contains information about an incident.
 Alert fidelity   The accuracy of the data that determines an alert. High-fidelity alerts contain the
 security context that's needed to take immediate actions. Low-fidelity alerts lack
 information or contain noise.
 False
 positive
 An alert that indicates an incident that didn't happen.
 Incident   An event that indicates unauthorized access to a system.
 Incident
 response
 A process that detects, responds to, and mitigates risks that are associated with an
 incident.
 Triage   An incident response operation that analyzes security issues and prioritizes their
 mitigation.
 You and your team perform incident response operations when there's a signal or alert
 for a potential compromise. High-fidelity alerts contain ample security context that
 makes it easy for analysts to make decisions. High-fidelity alerts result in a low number
 of false positives. This guide assumes that an alerting system filters low-fidelity signals
 and focuses on high-fidelity alerts that might indicate a real incident.
 Security alerts need to reach the appropriate people on your team and in your
 organization. Establish a designated point of contact on your workload team to receive
 incident notifications. These notifications should include as much information as
 possible about the resource that's compromised and the system. The alert must include
 the next steps, so your team can expedite actions.
 We recommend that you log and manage incident notifications and actions by using
 specialized tooling that keeps an audit trail. By using standard tools, you can preserve
 evidence that might be required for potential legal investigations. Look for
 opportunities to implement automation that can send notifications based on the
 responsibilities of accountable parties. Keep a clear chain of communication and
 reporting during an incident.
 Take advantage of security information event management (SIEM) solutions and security
 orchestration automated response (SOAR) solutions that your organization provides.
 Key design strategies
 Assign incident notification
Alternatively, you can procure incident management tools and encourage your
 organization to standardize them for all workload teams.
 The team member that receives an incident notification is responsible for setting up a
 triage process that involves the appropriate people based on the available data. The
 triage team, often called the   bridge team , must agree on the mode and process of
 communication. Does this incident require asynchronous discussions or bridge calls?
 How should the team track and communicate the progress of investigations? Where can
 the team access incident assets?
 Incident response is a crucial reason to keep documentation up to date, like the
 architectural layout of the system, information at a component level, privacy or security
 classification, owners, and key points of contact. If the information is inaccurate or
 outdated, the bridge team wastes valuable time trying to understand how the system
 works, who's responsible for each area, and what the effect of the event might be.
 For further investigations, involve the appropriate people. You might include an incident
 manager, security officer, or workload-centric leads. To keep the triage focused, exclude
 people that are outside of the scope of the problem. Sometimes separate teams
 investigate the incident. There might be a team that initially investigates the issue and
 tries to mitigate the incident, and another specialized team that might perform forensics
 for a deep investigation to ascertain wide issues. You can quarantine the workload
 environment to enable the forensics team to do their investigations. In some cases, the
 same team might handle the entire investigation.
 In the initial phase, the triage team is responsible for determining the potential vector
 and its effect on the confidentiality, integrity, and availability (also called the   CIA ) of the
 system.
 Within the categories of CIA, assign an initial severity level that indicates the depth of
 the damage and the urgency of remediation. This level is expected to change over time
 as more information is discovered in the levels of triage.
 In the discovery phase, it's important to determine an immediate course of action and
 communication plans. Are there any changes to the running state of the system? How
 can the attack be contained to stop further exploitation? Does the team need to send
 out internal or external communication, such as a responsible disclosure? Consider
 detection and response time. You might be legally obligated to report some types of
 breaches to a regulatory authority within a specific time period, which is often hours or
 days.
 Investigate with a triage team
If you decide to shut down the system, the next steps lead to the workload's disaster
 recovery (DR) process.
 If you don't shut down the system, determine how to remediate the incident without
 affecting the functionality of the system.
 Treat a security incident like a disaster. If the remediation requires complete recovery,
 use proper DR mechanisms from a security perspective. The recovery process must
 prevent chances of recurrence. Otherwise, recovery from a corrupted backup
 reintroduces the issue. Redeploying a system with the same vulnerability leads to the
 same incident. Validate failover and failback steps and processes.
 If the system remains functioning, assess the effect on the running parts of the system.
 Continue to monitor the system to ensure that other reliability and performance targets
 are met or readjusted by implementing proper degradation processes. Don't
 compromise privacy due to mitigation.
 Diagnosis is an interactive process until the vector, and a potential fix and fallback, is
 identified. After diagnosis, the team works on remediation, which identifies and applies
 the required fix within an acceptable period.
 Recovery metrics measure how long it takes to fix an issue. In the event of a shutdown,
 there might be an urgency regarding the remediation times. To stabilize the system, it
 takes time to apply fixes, patches, and tests, and deploy updates. Determine
 containment strategies to prevent further damage and the spread of the incident.
 Develop eradication procedures to completely remove the threat from the environment.
 Tradeoff : There's a tradeoff between reliability targets and remediation times.
 During an incident, it's likely that you don't meet other nonfunctional or functional
 requirements. For example, you might need to disable parts of your system while
 you investigate the incident, or you might even need to take the entire system
 offline until you determine the scope of the incident. Business decision-makers need
 to explicitly decide what the acceptable targets are during the incident. Clearly
 specify the person that's accountable for that decision.
 An incident uncovers gaps or vulnerable points in a design or implementation. It's an
 improvement opportunity that's driven by lessons in technical design aspects,
 Recover from an incident
 Learn from an incident
automation, product development processes that include testing, and the effectiveness
 of the incident response process. Maintain detailed incident records, including actions
 taken, timelines, and findings.
 We highly recommended that you conduct structured post-incident reviews, such as
 root-cause analysis and retrospectives. Track and prioritize the outcome of those
 reviews, and consider using what you learn in future workload designs.
 Improvement plans should include updates to security drills and testing, like business
 continuity and disaster recovery (BCDR) drills. Use security compromise as a scenario for
 performing a BCDR drill. Drills can validate how the documented processes work. There
 shouldn't be multiple incident response playbooks. Use a single source that you can
 adjust based on the size of the incident and how widespread or localized the effect is.
 Drills are based on hypothetical situations. Conduct drills in a low-risk environment, and
 include the learning phase in the drills.
 Conduct post-incident reviews, or postmortems, to identify weaknesses in the response
 process and areas for improvement. Based on the lessons you learn from the incident,
 update the incident response plan (IRP) and the security controls.
 Implement a communication plan to notify users of a disruption and to inform internal
 stakeholders about the remediation and improvements. Other people in your
 organization need to be notified of any changes to the workload's security baseline to
 prevent future incidents.
 Generate incident reports for internal use and, if necessary, for regulatory compliance or
 legal purposes. Also, adopt a standard format report (a document template with defined
 sections) that the SOC team uses for all incidents. Ensure that every incident has a report
 associated with it before you close the investigation.
 Microsoft Sentinel   is an SIEM and SOAR solution. It's a single solution for alert
 detection, threat visibility, proactive hunting, and threat response. For more information,
 see   What's Microsoft Sentinel?
 Ensure that the Azure enrollment portal includes administrator contact information so
 security operations can be notified directly via an internal process. For more information,
 see   Update notification settings .
 Send the necessary communication
 Azure facilitation
To learn more about establishing a designated point of contact that receives Azure
 incident notifications from Microsoft Defender for Cloud, see   Configure email
 notifications for security alerts .
 Cloud Adoption Framework for Azure provides guidance about incident response
 planning and security operations. For more information, see   Security operations .
 Automatically create incidents from Microsoft security alerts
 Conduct end-to-end threat hunting by using the hunts feature
 Configure email notifications for security alerts
 Incident response overview
 Microsoft Azure incident readiness
 Navigate and investigate incidents in Microsoft Sentinel
 Security control: Incident response
 SOAR solutions in Microsoft Sentinel
 Training: Introduction to Azure incident readiness
 Update Azure portal notification settings
 What's an SOC?
 What's Microsoft Sentinel?
 Refer to the complete set of recommendations.
 Organizational alignment
 Related links
 Security checklist
 Security checklist
Cost optimization quick links
 Apply cost optimization guidance in your architecture to sustain and improve your return on
 investment (ROI).
 Learn key points
 ｆ   QUICKSTART
 Design principles
 Checklist
 Tradeoffs
 Maturity model
 Cost optimization patterns
 Azure Well-Architected Review assessment
 ｄ   TRAINING
 Cost optimization
 ｑ   VIDEO
 What tradeoffs have you made to optimize for cost?
 Review design principles
 ｐ   CONCEPT
 Develop cost-management discipline
 Design with a cost-efficiency mindset
 Design for usage optimization
 Design for rate optimization
 Monitor and optimize over time
 Set, measure, and protect financial targets
ｃ   HOW-TO GUIDE
 Create a culture of financial responsibility
 Create a cost model
 Collect and review cost data
 Set spending guardrails
 Take cost optimization actions
 ｃ   HOW-TO GUIDE
 Get the best rates
 Align usage to billing increments
 Optimize component costs
 Consolidate
 Optimize
 ｃ   HOW-TO GUIDE
 Environments
 Flows
 Data
 Application code
 Scaling
 Personnel time
 Explore related resources
 ｉ   REFERENCE
 Azure Advisor: Cost recommendations
 Azure Pricing Calculator
Microsoft Cost Management
 Visualize cost reports
Cost Optimization design principles
 05/29/2025
 Architecture design is always driven by business goals and must   factor in return on investment
 (ROI) and financial constraints . Typical questions to consider include:
 Do the allocated budgets enable you to meet your goals?
 What's the spending pattern for the application and its operations? What are priority
 areas?
 How will you maximize the investment in resources, by better utilization or by reduction?
 A cost-optimized workload isn't necessarily a low-cost workload. There are significant
 tradeoffs. Tactical approaches are reactive and can reduce costs only in the short term. To
 achieve long-term financial responsibility, you need to   create a strategy with prioritization,
 continuous monitoring, and repeatable processes   that focuses on optimization.
 The design principles are intended to provide optimization strategies that you need to consider
 when you design and implement your workload architecture. Start with the recommended
 approaches and   justify the benefits for a set of business requirements . After you set your
 strategy, drive actions by using the   Cost Optimization checklist   as your next step.
 As you prioritize business requirements to align with technology needs, expect the initial cost
 allocation to change. However, you should expect a series of tradeoffs in areas in which you
 want to optimize cost, such as security, scalability, resilience, and operability. If the cost of
 addressing the challenges in those areas is high and these principles aren't applied properly,
 you might make risky choices in favor of a cheaper solution, ultimately affecting your
 organization's business goals and reputation.
 Build a team culture that has awareness of budget, expenses, reporting, and cost tracking.
 Cost optimization is conducted at various levels of the organization. It's important to
 understand how your workload cost is aligned with organizational FinOps practices. A view into
 the business units, resource organization, and centralized audit policies allows you to adopt a
 standardized financial system.
 Develop cost-management discipline
 ﾉ   Expand table
 ﾉ   Expand table
Approach   Benefit
 Develop a cost model. This
 fundamental exercise is a prerequisite
 to setting up a financial tracking
 system.
 A cost model helps segment expenses and estimate and
 forecast the total cost of ownership, including infrastructure,
 support, and implementation. It enables you to identify cost
 drivers early and predict how any change, growth, or shrinkage
 will affect overall spending in your projected business model.
 Have an effective but flexible
 accountability model that's governed
 and implemented with properly
 assigned roles and responsibilities.
 Clear accountability helps enforce the functional expectations
 of each role (given a scope), drive clarity, and generate reports
 with transparency at desired levels.
 Proactive governance can help you avoid actions that might
 lead to unnecessary expenditure that's beyond the budget.
 Estimate realistic budgets that cover all
 non-negotiable functional and
 nonfunctional requirements, personnel,
 and processes that provide for
 anticipated growth.
 You'll be able to set financial boundaries and establish ways to
 check your spending against the allocated budget. You'll also
 get notifications when certain thresholds are exceeded, which
 prevents overspending at the tenant scope, resource scope,
 and other scopes that are applied to the budget.
 For workloads governed by service-
 level agreements (SLAs), evaluate
 whether to allocate budget toward
 potential penalties or toward
 implementation efforts.
 A well-implemented solution can help you avoid penalties
 altogether, making proactive investment.
 Setting aside a customer compensation budget is a pragmatic
 approach to reduce the risk of future liability. Collaborate with
 your product owner to negotiate realistic cost compensation
 budget.
 Plan on training costs, hiring expenses,
 and the cost of infrastructure needed
 to augment skills as the workload
 matures.
 Investing in staffing complements existing skills through full-
 time or vendor support.
 Communicate cost implications of
 design changes that are driven by
 insights gained from production.
 The organization is able to make practical budget adjustment
 based on production feedback, which should be considered as
 meaningful as numeric data.
 Spend only on what you need to achieve the highest return on your investments.
 Every architectural decision has direct and indirect financial implications. Understand the costs
 associated with build versus buy options, technology choices, the billing model and licensing,
 Design with a cost-efficiency mindset
 ﾉ   Expand table
training, operations, and so on.
 Given a set of requirements, optimize, and make tradeoff decisions, in relation to costs, that
 still effectively address the cross-cutting concerns of the workload.
 Approach   Benefit
 Establish a cost baseline, including the
 projected growth. Ensure design choices
 work within the allocated budget to meet
 the functional and nonfunctional
 requirements.
 Factor in expenses related to technology
 choices, automation, acquisition, training,
 and change management as part of that
 total cost.
 Cost estimates enable you to forecast expenses against the
 budget and pinpoint key cost drivers. They also help reveal
 hidden costs that might otherwise go unnoticed,
 supporting a balanced approach that avoids
 overengineering.
 This process will also generate decision trees for technology
 options based on cost considerations. By eliminating high-
 cost alternatives that lack strong business justification, you
 can free up budget capacity to invest in higher-value
 opportunities.
 We don't recommend that you design beyond planned
 growth as it may result in a lower ROI.
 Design and enforce cost guardrails in your
 architecture that keep the resources within
 the upper and lower limits.
 Enforcement can prevent incidental or unapproved charges
 and ensure that only budgeted quantity of resources are
 provisioned.
 Treat different SDLC environments
 differently, and deploy the right number of
 environments.
 You can save money by understanding that not all
 environments need to simulate production. Nonproduction
 environments can have different features, SKUs, instance
 counts, and even logging.
 You also can save costs by creating preproduction
 environments on-demand and removing them when you no
 longer need them.
 Maximize the use of resources and operations. Apply them to the negotiated functional and
 nonfunctional requirements of the solution.
 Services and offerings provide various capabilities and pricing tiers. After you purchase a set of
 features, avoid underutilizing them. Find ways to maximize your investment in the tier.
 ﾉ   Expand table
 Design for usage optimization
 ﾉ   Expand table
Likewise, continuously evaluate billing models to find those that better align to your usage,
 based on current production workloads.
 Approach   Benefit
 Take advantage of the full capabilities of
 your selected resource SKUs to meet
 performance, security, reliability, and
 operational goals.
 You can maximize the use of what you paid for. Avoid
 selecting SKUs with features you don't need, as they can
 lead to unnecessary costs without added benefit.
 Evaluate opportunities to dynamically adjust
 capacity, scaling up when demand increases
 and scaling down when it's no longer
 needed.
 Without this approach, you may need to pre-provision
 more capacity than necessary. By contrast, dynamic scaling
 enables you to maintain a minimum baseline and expand
 only when required, aligning resource consumption with
 actual usage patterns.
 Prioritize deployment of active-active
 models over active-passive models, as part
 of your recovery plan, if you already paid for
 the resources.
 If your design defaults to using active-passive models, you
 might have idle resources that could otherwise be used.
 Converting to active-active might enable you to meet your
 load leveling and scale bursting requirements without
 overspending.
 Prioritize the use of commitment-based
 discounted resources when developing new
 features, setting up additional
 environments, or optimizing for
 nonfunctional requirements.
 Finding opportunities to use committed plans can
 significantly reduce the cost of implementing new
 functionality.
 Make the most of your investment in a
 support plan.
 Keep allowance for training to ensure the
 team are using relevant tools and
 technologies.
 Using your support plan to handle production problems
 or for proactive reviews will help you get your money's
 worth. Fully engage with your Microsoft support model.
 Increase efficiency without redesigning, renegotiating, or sacrificing functional or
 nonfunctional requirements.
 Take advantage of opportunities to optimize the utility and costs of your existing resources and
 operations. If you don't, you unnecessarily spend money without any added ROI.
 ﾉ   Expand table
 Design for rate optimization
 ﾉ   Expand table
Approach   Benefit
 Identify resources that have stable or
 predictable usage patterns over time.
 Optimize costs by prepurchasing these
 resources to take advantage of available
 discounts.
 Collaborate with your licensing team to
 influence future purchasing agreements
 and renewal strategies.
 Microsoft offers discounted rates for predictable, long-term
 commitments to specific resources or resource categories.
 These resources incur lower costs during the usage period
 and can be amortized over time.
 By keeping your licensing team informed about current and
 projected resource investments, you can help them right-size
 commitments during agreement negotiations. In some cases,
 these forecasts can influence your organization's price sheet,
 benefiting not only your workload's cost efficiency but also
 other teams using the same technologies.
 Explore alternatives that don't require
 additional licensing. Consider options like
 hybrid use and preproduction
 subscription pricing.
 You'll be able to reduce licensing costs by taking advantage
 of options that give you usage rights to the same or
 comparable technologies at a lower cost.
 Use consumption-based pricing when it's
 more cost effective.
 You'll pay for what you use. This option might be more
 expensive than a fully utilized prepaid option. However, if you
 don't expect to fully utilize pre-purchased compute, pay-as-
 you-go might be a better choice.
 Use fixed-price billing instead of
 consumption-based billing for a resource
 when its utilization is high and
 predictable and a comparable SKU or
 billing option is available.
 When utilization is high and predictable, the fixed-price
 model usually costs less and often supports more features.
 Where possible, co-locate usage with
 other workloads, resources, and teams to
 reduce financial and operational costs.
 Shared resources are managed centrally and provisioned with
 higher capacity to support multiple workloads, allowing costs
 to be distributed across teams.
 Deploy to lower-cost regions, provided
 there are no compromises to functional
 or nonfunctional requirements.
 Evaluate regional options for each
 environment individually. While
 production may require specific regions,
 consider leveraging more cost-effective
 regions for preproduction environments
 where feasible.
 Use premium regions only where necessary can lead to
 significant savings. Also, savings from non-production
 environments can be reallocated to other priorities.
 Prefer services that make it easier to
 achieve higher density.
 As density increases, the amount of resources that you need
 to run a workload decreases. This decrease reduces cost per
 unit and the cost of management.
 ﾉ   Expand table
Approach   Benefit
 Consider the potential tradeoffs,
 especially on security boundaries.
 Continuously right-size investment as your workload evolves with the ecosystem.
 What was important yesterday might not be important today. As you learn through evaluation
 of production workloads, expect changes in architecture, business requirements, processes,
 and even team structure. Your software development lifecycle (SDLC) practices might need to
 evolve. External factors might also change, like the cloud platform, its resources, and your
 agreements.
 You should carefully assess the impact of all changes on cost. Monitor changes and the ROI
 trend on a regular cadence, and evaluate whether you need to adjust functional and
 nonfunctional requirements.
 Approach   Benefit
 Build capabilities in the system that
 capture and classify expense.
 You'll be able to calculate the costs that reveal technical and
 business perspectives at different billing boundaries.
 You'll also be able to conduct regular reviews and drive
 showback and chargeback processes.
 Implement cost alerts when spending
 approaches predefined budget
 thresholds.
 Regularly review and adjust these
 alerts to ensure they remain aligned
 with evolving usage patterns.
 Proactive notifications help prevent budget overruns and
 support timely decision-making.
 Continuously evaluate and adjust
 architecture design decisions around
 cost of resources, operations, and
 paid support.
 Regular reviews of metrics, performance data, billing reports, and
 feature usage might lead to fine-tuning that can reduce costs.
 You might also be able to save some costs by evaluating the use
 of your support contract and right-sizing it.
 Monitor and optimize over time
 ﾉ   Expand table
 ﾉ   Expand table
Approach   Benefit
 Decommission resources that are
 underutilized, unused, obsolete, or
 can be replaced with more efficient
 alternatives.
 Regularly delete unnecessary data.
 By resizing or removing underutilized resources, or even
 changing SKUs, you can reduce costs. Shutting down unused
 resources and deleting data when you no longer need it reduces
 waste and frees up funds so you can invest them elsewhere.
 Next steps
 Cost Optimization checklist
Design review checklist for Cost
 Optimization
 Article   •   11/14/2023
 This checklist presents a set of recommendations about cost optimization for your
 workload to help you achieve a high return on investment (ROI) based on the business
 value that your workload delivers. Cost optimization balances actual costs versus
 perceived value, team efficiency, focus, and effort, while meeting the defined functional
 and nonfunctional requirements of your workload.
 Every workload has direct and indirect costs, and every workload is designed to deliver
 value. If you don't incorporate the recommendations in this article and consider the
 tradeoffs, your design might not make the best use of your time and money. Carefully
 consider the points covered in the following checklist to instill confidence in your
 design's success.
 Cost optimization is a continuous process in which you optimize workload costs and
 align your workload with the broader governance discipline of cost management.
 What's important today might not be important tomorrow. Technology choices or
 options and features that your platform offers today might be different. Learn from
 production and nonproduction environments, be aware of platform changes, and apply
 your findings to your workload and your workload's dependencies.
 Code   Recommendation
 ☐   CO:01   Create a culture of financial responsibility.   Regularly train personnel so technical
 skills remain sharp. Foster creativity and spending accountability in the work
 environment. Invest in tooling and implementing automation.
 ☐   CO:02   Create and maintain a cost model.   A cost model should estimate the initial cost, run
 rates, and ongoing costs. Negotiate a budget that covers a cost model and has a
 buffer for unplanned spending.
 ☐   CO:03   Collect and review cost data.   Data collection should capture daily costs. In cost
 reports, include incurred costs (metered), prepaid costs (amortized), trends, and
 forecasts. Stakeholders should regularly review spending against the budget and
 cost model. Automate alerts to trigger notifications at key thresholds and detect
 anomalies to indicate deviations from trend baselines.
 ☐   CO:04   Set spending guardrails.   Guardrails should include release gates, governance
 policies, resource limits, and access controls. Prioritize platform automation over
 Checklist
Code   Recommendation
 manual processes.
 ☐   CO:05   Get the best rates from providers.   You should find and use the best rates for cloud
 resources and licenses. Regularly review cost savings. Cost reviews should include
 regional pricing, pricing tiers, pricing models (consumption or commitment-based),
 license portability, corporate purchasing plans, and price sheets.
 ☐   CO:06   Align usage to billing increments.   You should understand billing increments
 (meters) and align resource usage to those increments. Modify the service to align
 with billing increments, or modify resource usage to align with billing increments.
 Consider using a proof-of-concept to validate billing knowledge and design choices
 for major cost drivers and to reveal ways to align billing and resource usage.
 ☐   CO:07   Optimize component costs.   Regularly remove or optimize legacy, unneeded, and
 underutilized workload components, including application features, platform
 features, and resources.
 ☐   CO:08   Optimize environment costs.   Align spending to prioritize preproduction, production,
 operations, and disaster recovery environments. For each environment, consider the
 required availability, licensing, operating hours and conditions, and security.
 Nonproduction environments should emulate the production environment.
 Implement strategic tradeoffs into nonproduction environments.
 ☐   CO:09   Optimize flow costs.   Align the cost of each flow with flow priority. When you
 prioritize flows, consider the features, functionality, and nonfunctional requirements
 of each flow. Optimizing flow spend often requires strategic compromises.
 ☐   CO:10   Optimize data costs.   Data spending with data priority. Data optimization should
 include improvements to data management (tiering and retention), volume,
 replication, backups, file formats, and storage solutions.
 ☐   CO:11   Optimize code costs.   Evaluate and modify code to meet functional and
 nonfunctional requirements with fewer or cheaper resources.
 ☐   CO:12   Optimize scaling costs.   Evaluate alternative scaling within your scale units. Consider
 alternative scaling configurations, and align with the cost model. Considerations
 should include utilization against the inherit limits of every instance, resource, and
 scale unit boundary. Use strategies for controlling demand and supply.
 ☐   CO:13   Optimize personnel time.   Align the time personnel spends on tasks with the priority
 of the task. The goal is to reduce the time spent on tasks without degrading the
 outcome. Optimization efforts should include minimizing noise, reducing build times,
 high fidelity debugging, and production mocking.
 ☐   CO:14   Consolidate resources and responsibility.   Look within the workload for ways to
 consolidate resources and increase density. Outside the workload, use existing
 centralized resources and services that enable you to consolidate workload
 responsibilities.
We recommend that you review the Cost Optimization tradeoffs to explore other
 concepts.
 Next steps
 Cost Optimization tradeoffs
Cost Optimization tradeoffs
 Article   •   10/10/2024
 When you design a workload to maximize return on investment (ROI) under financial
 constraints, you first need clearly defined functional and nonfunctional requirements. A
 work and effort prioritization strategy is essential. The foundation is a team that has a
 strong sense of financial responsibility. The team should have a strong understanding of
 available technologies and their billing models.
 After you understand the ROI of a workload, you can start improving it. To improve the
 ROI, consider how decisions based on the   Cost Optimization design principles   and the
 recommendations in the   design review checklist for Cost Optimization   might influence
 the goals and optimizations of other Azure Well-Architected Framework pillars. For cost
 optimization, it's important to avoid focusing on a cheaper solution. Choices that focus
 only on minimizing spending can increase the risk of undermining your workload's
 business goals and reputation. This article describes example tradeoffs that a workload
 team might encounter when considering the target setting, design, and operations for
 cost optimization.
 The cost of a service disruption must be measured against the cost of preventing or
 recovering from one. If the cost of disruptions exceeds the cost of reliability design, you
 should invest more to prevent or mitigate disruptions. Conversely, the cost of the
 reliability efforts might be more than the cost of a disruption, including factors like
 compliance requirements and reputation. You should consider strategic divestment in
 reliability design only in this scenario.
 Tradeoff: Reduced resiliency.   A workload incorporates resiliency measures to
 attempt to avoid and withstand specific types and quantities of malfunction.
 To save money, the workload team might underprovision a component or
 overconstrain its scaling, making the component more likely to fail during sudden
 spikes in demand.
 Consolidating workload resources ( increasing density ) for cost optimization makes
 individual components more likely to fail during spikes in demand and during
 maintenance operations like updates.
 Cost Optimization tradeoffs with Reliability
Removing components that support resiliency design patterns, like a message bus,
 and creating a direct dependency reduces self-preservation capabilities.
 Saving money by reducing redundancy can limit a workload's ability to handle
 concurrent malfunctions.
 Using budget SKUs might limit the maximum service-level objective (SLO) that the
 workload can reach.
 Setting hard spending limits can prevent a workload from scaling to meet
 legitimate demand.
 Without reliability testing tools or tests, the reliability of a workload is unknown,
 and it's less likely to meet reliability targets.
 Tradeoff: Limited recovery strategy.   A workload that's reliable has a tested
 incident response and recovery plan for disaster scenarios.
 Reduced testing or drilling of a workload's disaster recovery plan might affect the
 speed and effectiveness of recovery operations.
 Creating or retaining fewer backups decreases possible recovery points and
 increases the chance of losing data.
 Choosing a less expensive support contract with technology partners might
 increase workload recovery time due to potential delays in technical assistance.
 Tradeoff: Increased complexity.   A workload that uses straightforward
 approaches and avoids unnecessary or overengineered complexity is generally
 easier to manage in terms of reliability.
 Using cost-optimization cloud patterns can add new components, like a content
 delivery network (CDN), or shift duties to edge and client devices that a workload
 must provide reliability targets for.
 Event-based scaling can be more complicated to tune and validate than resource-
 based scaling.
 Reducing data volume and tiering data through data lifecycle actions, possibly in
 conjunction with implementing aggregated data points before a lifecycle event,
 introduces reliability factors to consider in the workload.
Using different regions to optimize cost can make management, networking, and
 monitoring more difficult.
 The cost of a compromise to confidentiality, integrity, and availability in a workload
 must always be balanced against the cost of the effort to prevent that compromise. A
 security incident can have a wide range of financial and legal impacts and harm a
 company's reputation. Investing in security is a risk mitigation activity. The cost of
 experiencing the risks must be balanced against the investment. As a rule, don't
 compromise on security to gain cost optimizations that are below the point of
 responsible and agreed upon risk mitigation. Optimizing security costs by rightsizing
 solutions is an important optimization practice, but be aware of tradeoffs like the
 following when doing so.
 Tradeoff: Reduced security controls.   Security controls are established across
 multiple layers, sometimes redundantly, to provide defense in depth.
 One cost optimization tactic is to look for ways to remove components or processes
 that accrue unit or operational costs. Removing security components like the following
 examples for the sake of saving money impacts security. You need to carefully perform a
 risk analysis on this impact.
 Reducing or simplifying authentication and authorization techniques compromises
 the   verify explicitly   principle of zero-trust architecture. Examples of these
 simplifications include using a basic authentication scheme like preshared keys
 rather than investing time to learn industry OAuth approaches, or using simplified
 role-based access control assignments to reduce management overhead.
 Removing encryption in transit or at rest to reduce costs on certificates and their
 operational processes exposes data to potential integrity or confidentiality
 breaches.
 Removing or reducing security scanning or inspection tooling or security testing
 because of the associated cost and time investment can directly impact the
 confidentiality, integrity, or availability that the tooling and testing is intended to
 protect.
 Reducing the frequency of security patching because of the operational time
 invested in cataloging and performing the patching affects a workload's ability to
 address evolving threats.
 Cost Optimization tradeoffs with Security
Removing network controls like firewalls might lead to a failure to block malicious
 inbound and outbound traffic.
 Tradeoff: Increased workload surface area.   The Security pillar prioritizes a
 reduced and contained surface area to minimize attack vectors and the
 management of security controls.
 Cloud design patterns that optimize costs sometimes necessitate the introduction of
 additional components. These additional components increase the surface area of the
 workload. The components and the data within them must be secured, possibly in ways
 that aren't already used in the system. These components and data are often subject to
 compliance. Examples of patterns that can introduce components include:
 Using the Static Content Hosting pattern to offload data to a new CDN
 component.
 Using the Valet Key pattern to offload processing and secure resource access to
 client compute.
 Using the Queue-Based Load Leveling pattern to smooth costs by introducing a
 message bus.
 Tradeoff: Removed segmentation.   The Security pillar prioritizes strong
 segmentation to support the application of targeted security controls and to control
 the blast radius.
 Sharing resources, for example in multitenancy situations or co-locating multiple
 applications on a shared application platform, is an approach for reducing costs by
 increasing density and reducing the management surface. This increased density can
 lead to security concerns like these:
 Lateral movement between components that share resources is easier. A security
 event that compromises the availability of the application platform host or an
 individual application also has a larger blast radius.
 Co-located resources might share a workload identity and have less meaningful
 audit trails in access logs.
 Network security controls must be broad enough to cover all co-located resources.
 This configuration potentially violates the principle of least privilege for some
 resources.
Co-locating disparate applications or data on a shared host can lead to extending
 compliance requirements and security controls to applications or data that would
 otherwise be out of scope. This broadening of scope necessitates additional
 security scrutiny and auditing effort on the co-located components.
 Tradeoff: Compromised software development lifecycle (SDLC) capacities.   A
 workload's SDLC process provides rigor, consistency, specificity, and prioritization to
 change management in a workload.
 Reducing testing efforts to save time and the cost associated with test personnel,
 resources, and tooling can result in more bugs in production.
 Delaying paying back technical debt to focus personnel efforts on new features
 can lead to slower development cycles and overall reduced agility.
 Deprioritizing documentation to focus personnel efforts on product development
 can lead to longer onboarding time for new employees, impact the effectiveness of
 incident response, and compromise compliance requirements.
 A lack of investment in training leads to stagnated skills, reducing the team's ability
 to adopt newer technologies and practices.
 Removing automation tooling to save money can result in personnel spending
 more time on the tasks that are no longer automated. It also increases the risk of
 errors and inconsistencies.
 Reducing planning efforts, like scoping and activity prioritization, to cut expenses
 can increase the likelihood of rework due to vague specifications and poor
 implementation.
 Avoiding or reducing continuous improvement activities, like retrospectives and
 after-incident reports, to keep the workload team focused on delivery can create
 missed opportunities to optimize routine, unplanned, and emergency processes.
 Tradeoff: Reduced observability.   Observability is necessary to help ensure that
 a workload has meaningful alerting and successful incident response.
 Cost Optimization tradeoffs with Operational
 Excellence
Decreasing log and metric volume to save on storage and transfer costs reduces
 system observability and can lead to:
 Fewer data points for creating alerts related to reliability, security, and
 performance.
 Coverage gaps in incident response activities.
 Limited observability into interactions or boundaries related to security or
 compliance.
 Cost optimization design patterns can add components to a workload, increasing
 its complexity. The workload monitoring strategy must include those new
 components. For example, some patterns might introduce flows that span multiple
 components or shift processes from the server to the client. These changes can
 increase the complexity of correlating and tracking information.
 Reduced investment in observability tooling and the maintenance of effective
 dashboards can decrease the ability to learn from production, validate design
 choices, and inform product design. This reduction can also hamper incident
 response activities and make it harder to meet the recovery time objective and
 SLO.
 Tradeoff: Deferred maintenance.   Workload teams are expected to keep code,
 tooling, software packages, and operating systems patched and up to date in a
 timely and orderly way.
 Letting maintenance contracts with tooling vendors expire can result in missed
 optimization features, bug resolutions, and security updates.
 Increasing the time between system patches to save time can lead to missed bug
 fixes or a lack of protection against evolving security threats.
 The Cost Optimization and Performance Efficiency pillars both prioritize maximizing a
 workload's value. Performance Efficiency emphasizes meeting performance targets
 without spending more than necessary. Cost Optimization emphasizes maximizing the
 value produced by a workload's resources without exceeding performance targets. As a
 result, Cost Optimization often improves Performance Efficiency. However, there are
 Performance Efficiency tradeoffs associated with Cost Optimization. These tradeoffs can
 Cost Optimization tradeoffs with Performance
 Efficiency
make it harder to reach performance targets and hinder ongoing performance
 optimization.
 Tradeoff: Underprovisioned or underscaled resources.   A performance-
 efficient workload has enough resources to serve demand but doesn't have
 excessive unused overhead, even when usage patterns fluctuate.
 Reducing costs by downsizing resources can deprive applications of resources. The
 application might not be able to handle significant usage pattern fluctuations.
 Limiting or delaying scaling to cap or reduce costs might result in insufficient
 supply to meet demand.
 Autoscale settings that scale down aggressively to reduce costs might leave a
 service unprepared for sudden spikes in demand or cause frequent scaling
 fluctuations (flapping).
 Tradeoff: Lack of optimization over time.   Evaluating the effects of changes in
 functionality, changes in usage patterns, new technologies, and different
 approaches on the workload is one way to try to increase efficiency.
 Limiting the focus on developing expertise in performance optimization in order to
 prioritize delivery can cause missed opportunities for improving resource usage
 efficiency.
 Removing access performance testing or monitoring tools increases the risk of
 undetected performance issues. It also limits the ability for a workload team to
 execute on measure/improve cycles.
 Neglecting areas prone to performance degradation, like data stores, can gradually
 deteriorate query performance and elevate overall system usage.
 Explore the tradeoffs for the other pillars:
 Reliability tradeoffs
 Security tradeoffs
 Operational Excellence tradeoffs
 Performance Efficiency tradeoffs
 Related links
Feedback
 Was this page helpful?      Yes      No
Cost Optimization maturity model
 07/14/2025
 This maturity model takes you on a journey from basic cost awareness to advanced
 optimization mastery.
 Beginning with foundational practices like transparency and accountability, you'll gradually
 build sophisticated capabilities including systematic analysis, user-driven insights, production
 learnings, and ultimately advanced efficiency techniques. The progression is designed to
 transform your approach from simply reacting to cost surprises to proactively shaping financial
 outcomes that align with your business objectives.
 The model is structured into five distinct maturity levels, each with a primary goal and a set of
 core strategies. Use the tabbed views below to explore each level. Be sure to also review the
 highlighted tradeoffs and associated risks as you progress.
 Establish team accountability and foundational processes for managing workload
 costs throughout its lifecycle.
 Level 1 of the maturity model helps workload teams understand their budget and set up
 processes and tools to manage their costs during the workload lifecycle. Before you set up
 more mature processes, like building a cost model, you should focus on basic cost
 management best practices to get your workload started without causing problems with
 the budget.
 The following recommendations can help you manage costs wisely while building your
 workload efficiently.
 Key strategies
 Level 1: Cost ownership
 Share financial goals, budget details, and workload spending with all team members,
 managers, and decision-makers
 ＂
 Define processes and tools to share cost-saving ideas and knowledge ＂
 Gather detailed cost data from all sources, including invoiced and metered data ＂
 Determine cost drivers ＂
 Decide whether to build or buy ＂
 Invest in your team's skills ＂
Provide stakeholders with detailed information about the allocated budget, cost
 breakdowns, and financial goals for your workload. Share detailed insights into various
 expenses, such as infrastructure costs, software licenses, and operational expenses. This
 practice is   not often thought of but is important . It helps build trust between the
 workload team and leadership teams and shows that the workload team is thinking ahead
 about managing expenses. This collaboration also helps motivate the workload team to
 remain diligent in their cost management because of their commitments to leadership
 teams.
 Use collaboration tools to encourage team members to share cost optimization ideas and
 insights. Provide mechanisms for the team to collaborate on their ideas and insights. This
 approach empowers team members to offer suggestions across all disciplines of the
 workload team. When you foster a culture of collaboration on cost optimization, you
 reinforce the mindset that managing workload costs relies on every team member equally.
 To motivate a cost optimization mindset, consider acknowledging individuals and teams
 who demonstrate financial responsibility and contribute to cost optimization. You could
 use performance evaluations, incentives, or other recognition programs.
 Invoiced data represents actual billed amounts, and metered data is predictive based on
 billing plans. To get a fully detailed picture of your workload's costs, explore all available
 tools and methods that your service provider offers. The monthly bill might not give
 stakeholders enough details about spending. Compile data to save time investigating
 unclear charges and explaining obscure terms. After you gather usage data, centralize that
 data into a unified system.
 Take advantage of billing dashboards that have filters for different views. Stakeholders and
 workload team members can use the filters to easily see the information that's most
 relevant to them.
 ✓   Share financial goals, budget details, and workload spending with
 all team members, managers, and decision-makers
 ✓   Define processes and tools to share cost-saving ideas and
 knowledge
 ✓   Gather detailed cost data from all sources, including invoiced and
 metered data
 ✓   Determine cost drivers
To identify how different workload components contribute to overall costs, use the tools
 that you adopted to gather billing data. Pay special attention to costs related to processes,
 like data transfers or transactions, and how they contribute to overall costs. These costs
 are often overlooked during initial resource cost estimations before deployment.
 You should also understand how factors that aren't directly related to your cloud resources
 can affect your budget. These factors can include training for team members and software
 licensing that your cloud provider doesn't manage.
 One of the first decisions the workload team needs to make is whether they should use
 off-the-shelf solutions or build solutions in-house. Generally, the Well-Architected
 Framework favors   keeping things simple . Using off-the-shelf solutions follows that
 philosophy. Well-supported solutions relieve your team of operational burden and
 decrease the time needed for development so that developers can focus on core
 functionality of the application instead.
 Trade-off:   Consider costs when you decide whether to build or buy a solution.
 Building solutions in-house usually means an up-front investment for the
 development time and any resources needed to complete the development. But you
 have fewer recurring costs because you don't have to maintain support contracts or
 licensing.
 To help you make the right decision for your team, evaluate the following points.
 The desired level of control:   Decide how much control you need over the functionality
 of a solution.
 The necessary amount of customization:   Determine the level of customization suitable
 for your evolving workload.
 The expected time to market:   Understand stakeholders' expectations for bringing your
 workload to market and how you can best meet that timeline.
 The required technical expertise:   Determine how much expertise that you need to
 retain to build and operate a solution.
 The expected operational burden:   Estimate how much time and effort operations
 teams need to support a solution.
 These evaluations help you understand the total costs of each option so that you can
 weigh them against each other. The total cost might not be the sole deciding factor. But if
 options have significant differences, choose the lower-cost option to speed up your
 workload development.
 ✓   Decide whether to build or buy
Invest in upskilling in areas where your team lacks knowledge. Strong cloud skills facilitate
 good long-term decision-making and optimize your daily productivity. Consider training
 or certifications that your cloud provider or other partners offer. Enhancing the
 productivity of your workload team and other decision-makers saves you time and money
 by minimizing costly mistakes.
 Review the   Cost Optimization design review checklist   to get details on the
 recommendations.
 ✓   Invest in your team's skills
 Next steps
Architecture design patterns that support
 cost optimization
 08/29/2025
 When you design workload architectures, you should use industry patterns that address
 common challenges. Patterns can help you make intentional tradeoffs within workloads and
 optimize for your desired outcome. They can also help mitigate risks that originate from
 specific problems, which can affect reliability, security, performance, and operations. If not
 mitigated, risks will eventually increase costs. These patterns are backed by real-world
 experience, are designed for cloud scale and operating models, and are inherently vendor
 agnostic. Using well-known patterns as a way to standardize your workload design is a
 component of operational excellence.
 Many design patterns directly support one or more architecture pillars. Design patterns that
 support the Cost Optimization pillar align with implementing favorable billing models,
 reducing overprovisioning, changing scaling dimensions, and maximizing value during
 migrations.
 The following table summarizes Architecture design patterns that support the goals of cost
 optimization.
 Pattern   Summary
 Claim Check   Separates data from the messaging flow, providing a way to separately retrieve
 the data related to a message. Messaging systems often impose limits on
 message size, and increased size limits is often a premium feature. Reducing the
 size of message bodies might enable you to use a cheaper messaging solution.
 Competing
 Consumers
 Applies distributed and concurrent processing to efficiently handle items in a
 queue. This pattern can help you optimize costs by enabling scaling that's based
 on queue depth, down to zero when the queue is empty. It can also optimize
 costs by enabling you to limit the maximum number of concurrent consumer
 instances.
 Compute Resource
 Consolidation
 Optimizes and consolidates compute resources by increasing density. This
 pattern combines multiple applications or components of a workload on a
 shared infrastructure. Doing so maximizes the utilization of computing resources
 by avoiding unused provisioned capacity via aggregation of components or even
 whole workloads on a pooled infrastructure. Container orchestrators are a
 common example.
 Gateway Offloading   Offloads request processing to a gateway device before and after forwarding the
 request to a backend node. Adding an offloading gateway into the request
 ﾉ   Expand table
Pattern   Summary
 process enables you to redirect costs from resources that would be spent per-
 node into the gateway implementation. Costs in the centralized processing
 model are frequently lower than those of the distributed model.
 Messaging Bridge   Provides an intermediary to enable communication between messaging systems
 that are otherwise incompatible because of protocol or format. This intermediary
 can increase the longevity of your existing system while still allowing
 interoperability with systems that use a different messaging or eventing
 technology.
 Publisher/Subscriber   Decouples components of an architecture by replacing direct client-to-service or
 client-to-services communication with communication by using an intermediate
 message broker or event bus. This design can enable an event-driven approach
 in your architecture, which couples well with consumption-based billing to avoid
 overprovisioning.
 Queue-Based Load
 Leveling
 Controls the level of incoming requests or tasks by buffering them in a queue
 and letting the queue processor handle them at a controlled pace. Because load
 processing is decoupled from the request or task intake, you can use this
 approach to reduce the need to overprovision resources to handle peak load.
 Sharding   Directs load to a specific logical destination to handle the specific request,
 enabling colocation for optimization. A system that implements shards often
 benefits from using multiple instances of less expensive compute or storage
 resources rather than a single more expensive resource. In many cases, this
 configuration can save you money.
 Static Content
 Hosting
 Optimizes the delivery of static content to workload clients by using a hosting
 platform that's designed for that purpose. Dynamic application hosts are usually
 more expensive than static hosts because dynamic hosts can run your coded
 business logic. Using an application platform to deliver static content isn't cost-
 effective.
 Strangler Fig   Provides an approach for systematically replacing the components of a running
 system with new components, often during a migration or modernization of the
 system. The goal of this approach is to maximize the use of existing investments
 in the currently running system while modernizing incrementally. It enables you
 to perform high-ROI replacements before low-ROI replacements.
 Throttling   Imposes limits on the rate or throughput of incoming requests to a resource or
 component. The limits can inform cost modeling and can even be directly tied to
 the business model of your application. They also put clear upper bounds on
 utilization, which can be factored into resource sizing.
 Valet Key   Grants security-restricted access to a resource without using an intermediary
 resource to proxy the access. This design offloads processing as an exclusive
 relationship between the client and the resource without adding a component to
 directly handle all client requests. The benefit is most dramatic when client
Pattern   Summary
 requests are frequent or large enough to require significant proxy resources or
 the proxy does not add value as being part of the request.
 Review the Architecture design patterns that support the other Azure Well-Architected
 Framework pillars:
 Architecture design patterns that support reliability
 Architecture design patterns that support security
 Architecture design patterns that support operational excellence
 Architecture design patterns that support performance efficiency
 Next steps
Recommendations for creating a culture
 of financial responsibility
 Article   •   11/14/2023
 Applies to this Azure Well-Architected-Framework Cost Optimization checklist
 recommendation:
 CO:01   Create a culture of financial responsibility. Regularly train personnel so technical
 skills remain sharp. Foster creativity and spending accountability in the work
 environment. Invest in tooling and implementing automation.
 This guide describes the recommendations for creating a culture of financial
 responsibility in an organization. Creating a culture of financial responsibility is where
 the workload team is equipped and motivated to make prudent financial decisions. It
 drives the team to proactively seek out and implement strategies that enhance
 efficiency and reduce unnecessary expenses. Without this culture, there's often a
 disconnect between resource utilization and project goals. It can lead to budget
 overruns and diminished return on investment for the workload.
 Definitions
 Term   Definition
 Financial
 responsibility
 The sense of shared ownership of cost outcomes.
 Microsoft learning
 partner
 An organization that meets program requirements to teach training content
 developed by Microsoft and that employs Microsoft Certified Trainers to
 deliver content.
 Creating a culture of financial responsibility involves cost transparency, skill
 development, and clear communication. Be open about budgets and costs with the
 team. Hold regular workshops to teach cost-saving strategies. Invest in training for skills
 like budgeting and cloud cost management. Finally, set clear financial goals and
 encourage open communication for sharing ideas on cost optimization.
 Key design strategies
 Make budgets and costs transparent
Making budgets and costs transparent requires openly communicating financial
 information about a workload or project with stakeholders. It helps cultivate an
 environment of trust and accountability, where everyone understands the financial
 implications of their actions and works collaboratively towards cost optimization. To
 make costs transparent, consider these strategies:
 Involve everyone : Ensure that everyone involved in the project or workload has
 access to budget information. Include team members, managers, and decision-
 makers. Sharing the budget information makes everyone feel accountable for their
 actions and decisions by fostering a sense of ownership.
 Share budget details : Consider sharing the allocated budget, cost breakdowns, and
 financial goals for the workload or project with stakeholders.
 Share workload costs : Strive for maximum transparency in the cost of the workload.
 Consider providing detailed information about the expenses for various aspects of
 the project, such as infrastructure costs, software licenses, and operational
 expenses. The more transparent the cost information is, the better it is for
 facilitating cost optimization efforts.
 A benefit of sharing cost details is early detection of overspending. Transparent budgets
 provide a clear threshold for spending. If a team is approaching or exceeding a budget,
 it can take corrective actions early to avoid overspending.
 Encouraging a culture of continuous improvement is about fostering an environment
 where the workload team is empowered to explore and propose cost-saving measures.
 It requires open dialog, training, and team-building focused on cost optimization. With
 this mindset, the workload team is more likely to be proactive in identifying and
 implementing cost optimization strategies. To encourage continuous improvement,
 consider these suggestions:
 Cost workshops : Conduct workshops or training sessions to help leaders enhance
 their understanding of financial responsibility and its importance. These workshops
 can cover topics such as budgeting, cost management, and financial decision-
 making.
 Evaluate the current financial practices and culture in the organization. Identify
 areas that require improvement to determine the specific interventions that
 address those areas. Collaborate with subject matter experts or external
 consultants, if necessary, to design and develop engaging and informative
 workshop content.
 Encourage continuous improvement
Team-building activities : Organize team-building activities that focus on financial
 responsibility. These activities can include group exercises, case studies, or
 simulations that encourage collaboration and problem-solving in financial matters.
 Foster a culture of knowledge sharing. Encourage the workload team to share its
 expertise and best practices with colleagues through internal forums,
 presentations, or mentoring programs.
 Open dialog : Create an environment where personnel feel comfortable speaking up
 about cost optimization ideas. Encourage open discussions, provide a platform for
 feedback, and welcome alternative suggestions. This environment helps create a
 culture of continuous improvement and innovation.
 Empowerment:   Give the workload team the authority and responsibility to evaluate
 and propose the adoption of new technologies. The workload team should assess
 the suitability of new tools and technologies for their specific workload. They
 should consider factors such as compatibility, scalability, ease of integration, and
 potential cost savings.
 Developing skills in-house means investing in training the workload team. The goal is
 for the team to gain the necessary expertise to optimize costs within a workload.
 This effort involves providing training programs, resources, and support to enhance the
 skills and capabilities of employees in the organization. It allows you to use the existing
 talent pool and empower employees to take ownership of cost optimization initiatives.
 Consider following these strategies:
 Assess skills : Evaluate the existing skills and knowledge of the workload team to
 identify areas that need improvement in terms of workload cost optimization.
 Define training objectives : Determine the specific skills and expertise that are
 required to optimize costs within the workload. Include topics such as cloud cost
 management, resource optimization techniques, budgeting, and data analysis.
 Provide training and resources : Offer training programs, workshops, and resources
 to enhance skills in the identified areas. Include both internal training sessions and
 external training programs provided by vendors or industry experts.
 Gather or create learning resources such as documentation, tutorials, videos, and
 case studies to support the training. These resources should provide step-by-step
 guidance on optimizing costs in the workload.
 Develop skills in-house
Give hands-on experience : Provide opportunities for employees to apply their
 newly acquired skills in real-world scenarios. Assign them to cost optimization
 projects, or give them responsibilities that allow them to refine their skills.
 Create a workspace or sandbox where employees can explore, practice, and learn
 new concepts related to cost optimization. Allocate a budget for experimentation
 to encourage employees to think about the financial effects of their actions.
 Set aside time (a day or a week) for people to explore new technologies, build new
 tools, and express their creative thinking. Employees are closest to the challenges
 they face daily. They often find ways to optimize their time when they're given
 space to think about it.
 Encourage continuous learning : Encourage employees to attend conferences,
 webinars, and industry events, and to participate in online communities and
 forums. Arrange opportunities for employees to shadow and learn from
 experienced individuals who have a deep understanding of cost optimization
 practices. This practical experience can provide valuable insights and guidance.
 Communicating financial expectations to a workload team involves conveying financial
 goals and establishing open channels for exchanging cost-saving ideas and knowledge.
 This process includes reshaping organizational values to emphasize financial
 responsibility, clear goals, and cross-functional communication. Consider these
 recommendations:
 Reshape values : Review and update values and mission statements to include
 financial responsibility. Ensure that these values are communicated and reinforced
 throughout the organization, and that they're aligned with the overall business
 objectives.
 Recognize and reward individuals and teams who demonstrate financial
 responsibility and contribute to cost optimization efforts. Use performance
 evaluations, incentives, or other recognition programs.
 Establish expectations : Set clear expectations and goals for all stakeholders who are
 aligned with the mission. Encourage accountability and responsibility for all actions
 taken. Establish and promote success metrics that are aligned with individual
 teams' goals.
 Establish communication channels : Use email groups, chat platforms, or dedicated
 collaboration tools as communication channels. Encourage team members to share
 Communicate financial expectations
their ideas and insights about cost optimization. Promote diverse perspectives.
 Make sure everyone is aware of the channels and how to access them.
 Extend communication channels : Make the communication channels available to
 the broader organization or department to encourage cross-functional
 collaboration and knowledge sharing. Identify power users or people in the
 organization who can act as champions for cost optimization. These individuals can
 help drive the adoption of cost-saving practices and help others understand the
 importance of cost optimization.
 Use internal knowledge-sharing sessions, conferences, or industry forums.
 Employees can learn from others and contribute to the collective knowledge in the
 organization.
 Making budgets and costs transparent : For your Azure related budgets and costs, you
 can   create and management budgets   and provide read access to make these details
 available to the broader team. You can also create daily reports and   export cost data   to
 make cost data accessible to stakeholders.
 Encouraging continuous improvement : Azure regularly updates its services and
 introduces new features to improve efficiency and cost optimization. You can benefit
 from the latest advancements in cloud technology and take advantage of automation,
 advanced deployment strategies, and infrastructure as code (IaaS) practices.
 Azure offers   Visual Studio subscriptions   with credits to try new features and learn new
 skills. Azure also provides role-based access control (RBAC), which allows read access to
 billing data through Microsoft Entra Privileged Identity Management.
 Azure has a partner ecosystem that includes   training partners   who can provide
 expertise and guidance. Organizational leaders can talk to Microsoft and engage Cloud
 Solution Architects to get help and guidance in creating a culture of financial
 responsibility.
 Developing skills in-house : Azure provides a wide range of learning resources. These
 resources include documentation, video series, training modules, tutorials, and learning
 paths. These resources help personnel enhance their skills and knowledge. Azure also
 offers certifications that validate expertise in Azure services and technologies.
 Microsoft offers the   Cloud Skills Challenge , which allows individuals to test and improve
 their Azure skills. It's a fun, free, and interactive skilling program that gives you access to
 Microsoft skilling resources for your specific solution area. Gain access to Microsoft
 Azure facilitation
learning paths, virtual training days, and a virtual leaderboard to compete with peers in
 the industry.
 Azure publishes   blogs   ,   announcements   , and marketing materials that provide
 information on cost optimization and cost-optimized resources. They often contain
 information about upcoming or preview technology that you can experiment with.
 Find an Azure partner
 Refer to the complete set of recommendations.
 Related links
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for creating a cost
 model
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:02   Create and maintain a cost model. A cost model should estimate the initial cost, run
 rates, and ongoing costs. Negotiate a budget that covers a cost model and has a
 buffer for unplanned spending.
 This guide describes the best practices for creating a cost model for your workload. A
 cost model is an estimate that predicts the combined costs of services and their
 associated expenses. It's foundational for expense forecasting and budget planning. A
 cost model provides scenario analysis, which allows you to assess the cost implications
 of potential workload changes. Without a cost model, you risk unforeseen expenses,
 budget overruns, and missed opportunities for cost optimization.
 Definitions
 Term   Definition
 Chargeback   An accounting model in which you charge departments for their workload usage
 and receive payments from them.
 Cost model   The estimated cost of a workload. It captures all the dimensions of billing, including
 operations.
 Cost meter   A tracking mechanism that you use to measure the usage of resources over time. It
 tracks usage, such as compute hours, data transfer, and input-output operations. It
 emits the records that are used to calculate the bill for each resource based on its
 associated meter.
 Showback   An accounting model in which you show departments the cost of their workload
 usage, and you don't receive payment from them.
 A cost model provides a projection of the workload cost based on existing data. The
 purpose of a cost model isn't to gain visibility into expenses or control them. The goal is
 to forecast the predicted expenses, considering all available known factors. From that
 prediction, you determine the best solution for your workload. The best solution aligns
 Key design strategies
spending to workload priorities. A cost model enables you to establish a workload
 budget, ensure alignment with this budget, and allocate funds for cloud resources.
 Conducting a workload assessment involves systematically evaluating and analyzing the
 workload. A workload assessment helps identify workload characteristics that can inform
 cost optimization strategies, such as choosing the most suitable discount options based
 on usage patterns. You need to assess the workload characteristics to determine which
 available discounts are most suitable for your workload. For example, if your workload
 has predictable usage patterns, you might consider using a commitment-based model
 (reservations) to optimize costs. When you assess a workload, consider these
 recommendations:
 Analyze key components : Analyze the key components of your workload, including
 essential resources such as servers, databases, networks, and licenses. This
 identification allows for precise cost allocation within the model.
 Understand characteristics : Understand the workload's stability, predictability, and
 sensitivity to external factors like downtime and degraded performance. Such
 insights help anticipate fluctuating costs based on workload behavior.
 Understand requirements : Assess the specific requirements of your workload like
 performance, scalability, observability, backup, and disaster recovery. Recognizing
 these requirements ensures the model accounts for all potential expenses.
 Understand supporting services.   Services that support observability, security, and
 governance incur costs and play a pivotal role in the operation of your workload.
 Observability solutions, such as monitoring tools and logging mechanisms, offer
 insights into workload usage and performance. Robust security measures, like
 encryption or access controls and regular security audits, safeguard your workload
 and ensure regulation compliance. Governance practices and policies ensure
 compliance and efficient resource utilization. Incorporate the expenses for these
 supporting services into your budget.
 If you include these often-forgotten factors in your budgeting early on, your cost
 modeling will be thorough, effective, and prevent future unexpected expenses.
 Estimating workload costs involves assessing all potential expenditures and savings
 linked to the workload. It encompasses direct vendor costs, operational maintenance
 Conduct workload assessment
 Estimate workload costs
expenses, billing model choices, and potential savings from customer or enterprise
 agreements. By evaluating these factors, you can create a robust cost model, enabling
 precise forecasting and budgeting. To estimate workload costs, consider the following
 strategies:
 Select the best billing model.   A billing model determines how the cloud service
 provider charges for their services. Billing models include consumption-based (pay-as-
 you-go), commitment-based plans (reservations), and spot pricing. Identify the most
 suitable and cost-effective billing model by understanding the specific requirements and
 usage patterns of each model. Each billing model has advantages and disadvantages of
 cost structure and flexibility. For example, pay-as-you-go might provide flexibility but
 might be more expensive over time compared to commitment-base plans instances.
 Use customer agreements.   Cloud service providers offer customer agreements or
 enterprise agreements for customers. Some agreements offer discounts through
 available programs or allow you to use your existing licenses to save money. Implement
 these cost optimization strategies to maximize the value of your resources and reduce
 your overall expenses.
 Estimate license costs.   Calculate estimates for license costs to create an accurate cost
 model. To find the best deal, contact the software provider or the software reseller. If
 you're an existing customer, use existing licensing benefits and discounts.
 Estimate service costs.   Cloud service providers provide many services to support your
 workload. Choose services that help you meet your short-term and long-term cost
 objectives. For example, you might want to move an on-premises workload to the cloud
 with minimal changes to your workload. Choose a cloud service that supports your
 workload goals and provides the greatest return on your investment. Use the cloud
 platform's cost calculator to estimate your workload's resource costs. These tools help
 you understand the different cost meters in a resource and the billing model cost
 implications.
 Consider the cost advantages and disadvantages of each service. Service-level objectives
 (SLOs) and platform features have cost implications. For example, downtime might cost
 your organization a considerable amount of money. If you invest more money into
 reaching higher SLOs, you can generate revenue by avoiding downtime and increasing
 customer satisfaction. Use built-in features as a cost-efficient alternative to building
 custom features that you need to develop and maintain.
 Estimate resiliency costs.   To estimate resiliency costs, consider factors such as
 infrastructure, maintenance, data replication, data storage, disaster recovery, and
 performance. Consider the specific requirements and goals of your application or
 system. It could include the required level of resiliency, the desired SLOs, and the
availability goals for each dependency on the critical path. The costs vary based on the
 cloud services and technologies that you choose.
 Estimate operational costs.   To estimate the cost of workload maintenance, consider the
 ongoing operational expenses for monitoring, testing, and maintenance of the
 infrastructure. These costs include monitoring the performance and health of the
 infrastructure. It should include monitoring tools and services to help track system
 metrics, detect issues, and ensure availability.
 You should estimate the cost of regular testing activities such as load testing, security
 testing, and performance testing. These tests are essential for maintaining the integrity
 of your workload. Include the resources and tools that are required for testing the
 system's resilience, scalability, and security. You also need to include Regular
 maintenance tasks, such as applying software patches, updates, and security fixes, are
 necessary to keep the system up to date. Routine tasks like data backup, system
 optimization, and configuration management contribute to ongoing maintenance costs.
 The cost model is an estimate of all costs associated with the workload. These costs
 include infrastructure, software licenses, personnel, maintenance, and support costs.
 Cost drivers are specific factors or variables that influence the overall cost. It includes
 any factors that have a direct impact on the cost of resources, services, or operations
 within the workload. These drivers can include variables such as usage volume, the
 number of customers served, storage capacity.
 Assign quantitative values to the identified cost drivers, such as estimating usage
 volumes or determining the number of customers or resources. Quantify the effect of
 each cost driver by using methods such as estimating usage volumes or determining the
 number of customers or resources. Based on the cost categories and drivers, establish
 mathematical models or formulas that relate the cost drivers to the associated costs.
 These models can include simple linear relationships or complex calculations, depending
 on the cost category.
 Associating costs with business metrics means linking workload expenses to specific
 business indicators, like cost per customer served or cost per transaction processed. This
 Develop the cost model
 Align estimates to cost drivers
 Associate costs with business metrics
practice provides a clearer understanding of how the workload consumes resources. It
 allows you to anticipate costs related to workload fluctuations and ensures efficient
 resource utilization based on demand. For example, if you expect the number of
 customers to grow, you can estimate how much it costs to support those customers.
 You should emphasize clear visibility in the workload cost models. While it can make the
 model more intricate, it also allows for adaptability. Such a flexible cost model aids in
 scenario analysis, helping to predict expenses tied to workload or business shifts. To
 estimate the cost associated with each customer, divide the total workload cost by the
 number of customers. For a precise cost per customer, account for specific resources
 and services they utilize, like cloud services or software licenses.
 Document the cost categories, drivers, and mathematical relationships that are used to
 calculate the costs. Create comprehensive and easily understood documentation for
 stakeholders. Ensure that the cost model is accessible to all relevant stakeholders.
 Publish the cost model in a format or on a platform that allows for seamless data
 exchange and enables efficient collaboration between stakeholders.
 The cost model provides a foundation for negotiating your workload budget. The cost
 model is an estimate. The budget is a reality. Sometimes you have to negotiate to align
 the two. It's important that everyone understands how the workload supports business
 objectives. Present the cost model in alignment with business objectives to help clarify
 the value of the workload.
 Share the cost model : When you share the cost model with stakeholders, make sure
 the estimates are clear. Stakeholders should be able to see the cost distribution,
 cost variables, and optimization efforts.
 Modify the cost model to fit the budget : Stakeholders might not agree to the
 proposed budget and they might offer a budget that's less than the cost model.
 It's important that stakeholders know how the budget affects the workload. Create
 a second cost model that fits the budget and includes a buffer. Explain any
 functionality loss with the reduced budget.
 The resulting budget should be realistic, but include a buffer for predicted usage
 changes over the budget period. The cost model helps predict these changes. A
 budget should also include a small and reasonable buffer for unplanned overages
 that result from a mistake or an unplanned business change.
 Publish the cost model
 Set a budget
Set budget caps and quotas : Define budget caps and quotas to control costs and
 limit spending. This practice ensures that you don't exceed the allocated budget
 for your workload. By setting budget caps and quotas, you can monitor and
 manage your spending effectively.
 Set budget alerts : Implement alerts for cost management. Set up alerts to notify
 you when spending reaches certain thresholds. This practice allows you to take
 immediate action and make necessary adjustments to stay within the budget.
 Monitor usage and set alerts to help identify trends, peak usage times, and
 opportunities for cost optimization.
 A cost model isn't just an analytical tool. It's a decision-making aid. Use the cost model
 for budgeting, scenario analysis, and resource optimization. To maximize the use of the
 cost model, consider these strategies:
 Use the cost model for budgeting : Use the cost model to project future expenses,
 allocate funds effectively, and avoid financial pitfalls. Regularly compare actual
 expenses against the budget and make adjustments if there are deviations.
 Use cost model for scenario analysis : Using the cost model for scenario analysis
 involves considering different scenarios and the associated costs with each one.
 Scenario analysis can help stakeholders understand the financial implications of
 business model changes, such as modifications to pricing, product offerings, or
 revenue streams. Scenario analysis also enables you to anticipate how changes in
 customer acquisition, retention, or churn rates might affect costs. You can forecast
 increased expenses and plan for scaling.
 Use cost model for resource optimization : Use the cost model to help identify areas
 where cloud resources are underutilized and make adjustments for significant cost
 savings. The cost model can also forecast the financial implications of scaling up
 resources in response to increased customer traffic or processing needs. It also
 helps compare the costs that are associated with cloud providers’ billing models,
 which allows you to choose the most economical option.
 It's important to regularly update the cost model to reflect the latest data, business
 conditions, and any changes in the external environment. You should engage
 stakeholders, including product owners and the technical team, in discussions around
 the cost model to ensure its relevance and alignment with different teams' needs. Run
 Use the cost model
 Maintain the cost model
simulations and review the findings to inform decision-making. Educate all team
 members on how to use the cost model to foster a culture of data-driven decision-
 making. Consider the following recommendations:
 Track resource usage.   Monitor the usage of resources in your workload. Tracking
 resource usage is critical for adjusting cost models and identifying opportunities for cost
 optimization. Conduct utilization audits to identify underutilized resources and adjust
 cost estimates accordingly.
 Generate and review forecasts.   Utilize usage data to generate forecasts and project the
 cost of the workload. Update forecasts regularly and view them often. Investigate any
 forecasts that deviate significantly from the current cost model. When you find an issue,
 update the cost model accordingly. The definition of a significant deviation from the
 cost model is different for each workload. The deviation might be due to changes in
 workload usage patterns, resource requirements, or pricing changes. By using a forecast,
 you can foresee exceeding your budget and make changes to the budget or workload
 design.
 Update the cost model.   Review the cost model periodically to ensure that the workload
 receives the budget it needs. Use the metrics from the workload in production to inform
 budget reviews. The potential effect of services or technology changes can create the
 need for review. As services and technologies evolve, you might need to make changes
 to the workload design to optimize costs or take advantage of new features. Regular
 review ensures that the cost model remains aligned with the changing landscape.
 Review the cost model before and after workload design changes.
 Update the cost model whenever you change services. Use the cloud platform's
 calculator to estimate the cost of the cloud resources that your workload needs. For new
 workloads, some of the cost variables, such as data transfer and storage amount, can be
 difficult to estimate. A business target can help you generate estimates. For example, to
 create a customer-based estimation, divide the daily revenue target ($100,000) by the
 average purchase per visitor ($100) to get the estimated number of daily visitors that
 you need to support (1,000).
 Estimating workload costs and developing a cost model : The Azure   pricing overview
 provides pricing information for all Azure services. It shows a comprehensive view of the
 costs that are associated with different Azure services.
 The Azure   pricing calculator   is a tool that allows you to estimate the hourly or
 monthly costs of your workload. Input the services that you plan to use to generate an
 Azure facilitation
estimate of the associated costs. This estimate helps you plan and budget for your
 Azure usage.
 The   total cost of ownership (TCO) calculator   helps you estimate the cost savings of
 migrating your workload to Azure. It takes into account factors such as infrastructure,
 management, and labor costs to provide an estimate of the total cost of ownership. This
 estimate helps you make informed decisions about the financial aspects of your Azure
 migration.
 Azure Hybrid Benefit   is a program that cloud service providers, like Azure, offer. It
 allows customers to use their own licenses for certain software products on the cloud.
 Use your own license to take advantage of discounted pricing for using that software on
 the cloud platform. Sometimes Azure Hybrid Benefit is part of the customer agreement
 between the cloud service provider and the customer. This agreement outlines the
 terms and conditions for utilizing the benefit and the eligible software products that are
 covered under it.
 When you extend your existing investments in software licenses to the cloud, you save
 on costs. Instead of paying the full price for using the software on the cloud, you benefit
 from the discounted pricing that Azure Hybrid Benefit offers.
 Setting a budget : Azure provides tools that allow you to   create and manage budgets .
 Budgets help you proactively inform others about their spending, manage costs, and
 monitor spending over time. You can set budget thresholds, receive alerts, and track
 expenses to ensure cost control and optimization.
 Maintaining a cost model : Azure automatically provides   cost forecasts , which enable
 you to plan and budget for your Azure usage. These forecasts help you understand the
 projected costs based on your current usage patterns and allow you to make proactive
 decisions to optimize costs.
 Azure allows you to use tag inheritance to   group and allocate costs . Tags are metadata
 that you can assign to Azure resources. With tag inheritance, you can track and manage
 costs for different teams or projects within your organization to help with cost allocation
 and analysis.
 Measure unit costs
 View and download Azure usage and charges
 Related links
 Cost Optimization checklist
Refer to the complete set of recommendations.
 Cost Optimization checklist
Recommendations for collecting and
 reviewing cost data
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:03   Collect and review cost data. Data collection should capture daily costs. In cost
 reports, include incurred costs (metered), prepaid costs (amortized), trends, and
 forecasts. Stakeholders should regularly review spending against the budget and
 cost model. Automate alerts to trigger notifications at key thresholds and detect
 anomalies to indicate deviations from trend baselines.
 This guide describes the recommendations for collecting and reviewing cost data for
 your workload. Gather cost data to paint a holistic picture of your workload and ensure
 spending is optimized. Data collection includes all indicators of cost optimization, like
 billing data, resource utilization, and usage patterns.
 Collected data allows you to understand the cost of architecture decisions and business
 drivers like costs per user or unit. This data gives you a clearer understanding of where
 money goes and how to optimize spending. Failure to collect and review cost data can
 lead to budget overruns, no baseline for spending, and a lack of understanding of the
 financial health of your cloud workloads.
 Definitions
 Term   Definition
 Billing
 boundary
 The scope of what a bill includes.
 Chargeback   An accounting model in which you charge departments for their workload
 usage and receive payments from them.
 Resource
 utilization
 The amount of resource capacity a workload uses.
 Showback   An accounting model in which you show departments the cost of their
 workload usage, and you don't receive payment from them.
 Key design strategies
Data collection is essential for identifying cost-saving opportunities, accounting
 ( showback   and   chargeback ), and for efficient resource usage. You must prioritize the
 collection and review of cost data from all relevant sources. You should centralize the
 collected data for streamlined analysis and regular review, assign resource owners, and
 automate alerts where possible.
 Effective cost management of cloud workloads requires a comprehensive grasp of
 associated expenses, from computing to network usage. Data collected provides a
 granular view of where and how resources are being consumed. It allows you to identify
 inefficiencies, make informed decisions about resource allocation, and ultimately
 optimize costs to ensure you're getting the best value for your investment.
 Enable data collection . Data collection should include all sources of workload cost, such
 as compute, storage, network usage, and any other services or features the workload
 uses. The data should include invoiced and metered data. Invoiced data is   real . It reflects
 actual billed expenses. Metered data is a predictive form of data based on the billing
 plans for services. While still valuable, daily slices of metered data are considered   good
 estimates   rather than precise figures. Recognizing the distinctions between invoiced and
 metered data in these components can provide more accuracy in financial planning and
 analysis.
 Use all available collection methods . To collect cost data, use all available tools and
 methods at your disposal like service provider's cost monitoring and utilities to monitor
 workload expenses. While these tools typically offer detailed insights into cost
 breakdowns, usage trends, and optimization suggestions, they might not capture
 everything. Understand their default capabilities, like data dictionaries and taxonomies.
 Design custom views if they're required for your specific workload. Beyond native tools,
 if your service provider offers APIs, tap into them to programmatically retrieve cost data.
 APIs facilitate automated cost reporting and seamlessly integrate with your existing
 management systems. Remember, the goal is to gather cost details from every possible
 source. Whether that means pulling data via an API, manually entering costs, or syncing
 with your financial systems, it's vital to ensure a centralized and comprehensive cost
 overview.
 Centralize cost data . Centralized cost data allows for easier management and analysis of
 that data. It ensures you have a unified view, through a common data schema, of all
 workload costs and enables better cost optimization strategies. You need to combine
 usage data, and the data should flow into a central analytical sink. You can use a cost
 management tool provided by your cloud provider or integrate the data with third-party
 Collect cost data
cost management solutions. The goal is to have a low-cost solution that's easily
 accessible by authorized stakeholders and provides robust data analysis capabilities.
 Tradeoff : Retaining cost data for longer periods enables historical analysis and
 trend identification. However, storing data can be costly. To minimize cost, store
 older data as aggregated data points without the granularity of newer data. Also,
 determine the best retention period based on your analysis needs.
 Grouping data allows you to gain better insights to manage costs effectively. You can
 break down costs based on different dimensions, such as departments or projects,
 allowing you to accurately allocate costs to the respective stakeholders. Grouping data
 promotes transparency, accountability, and cost awareness.
 Group cost data into meaningful categories such as resources, services, environments,
 regions, departments, projects, or teams. For example, understanding the cost
 breakdown at the resource and service level can help you make informed decisions
 about resource allocation, scaling, or even decommissioning. When you group cost data
 by environment, such as production, disaster recovery, or quality assurance, it can help
 you identify cost discrepancies and optimize resource usage based on the specific needs
 of each environment. When you group workload data, consider the following
 recommendations:
 Collect usage and component data.   Collect detailed information about the usage
 and cost of each component in your workload. You can analyze costs from
 different angles and gain insights into the cost breakdown by capturing this data.
 See different dimensions.   Break down your daily expenses by technical dimensions
 (for example, resource types or service categories), resource organization
 dimensions (for example, departments or teams), and business model dimensions
 (for example, projects or cost centers). This breakdown allows you to analyze costs
 based on the dimensions that matter the most to your specific problem or
 scenario.
 Apply metadata.   Metadata can be used to group data and help generate
 meaningful cost reports. It enables you to identify areas of high cost and
 implement accountability measures or cost optimization strategies at the
 department or project level. Using metadata, you can design a mechanism to
 group costs in a way that reflects your application's core business model. For
 example, tagging resources with tenant identifiers instead of shared resources in a
 Group data
multitenant solution. The ability to pivot cost data based on your application's
 pricing model can deliver key insights.
 After collecting cost data, you need to use it to generate cost reports. Cost reports
 provide visibility into spending and facilitate the analysis of your workload spending
 patterns. You can identify areas where cost optimization is needed and make informed
 decisions to optimize your spending. Cost reports enable you to allocate costs to
 different teams, departments, or projects. This allocation helps in understanding
 distribution and facilitates accurate chargeback or showback.
 Address common scenarios . When generating cost reports for workload costs, you want
 to be able to address common cost concerns. Gathering data in common concern areas
 helps ensure that the necessary data sets, such as costs, metrics, and usage, are
 interpreted cooperatively. Common concern areas include:
 Granular costs : Cost reports should provide information on the amount allocated
 per user and the cost per device.
 Resource utilization : Cost reports should help assess if current resources are fully
 utilized and identify potential savings.
 Alternative solutions : Cost reports should compare the costs and potential savings
 of transitioning to a new solution. They should also evaluate the feasibility of
 switching to a dynamic solution.
 Return on investment : Cost reports should help determine what percentage of
 revenue goes into system operation. If the system doesn't boost revenue, other
 ROI metrics should be measured.
 Spending patterns : Cost reports should analyze spending patterns to identify trends
 and patterns in costs over time. Spending patterns help in making informed
 decisions about cost optimization and budget planning.
 Align to accounting standards . Cost reports should accommodate your internal
 accounting standards. Common systems are showback and chargeback. Showback is
 about visibility, and chargeback is about accountability.
 Showback   refers to providing cost visibility throughout an organization without
 charging individual teams or departments for their cloud costs. You can use cost
 reports to generate showback statements that showcase the costs incurred by each
 team or department. For example, the marketing team utilized $15,000, while the
 Generate cost reports
engineering department incurred costs of $25,000 for a combined workload
 expenditure of $40,000. Showback provides each department with a breakdown of
 costs, allowing each team to review and optimize their resource consumption.
 These reports provide transparency and enable stakeholders to understand their
 usage and associated costs.
 Chargeback   involves billing internal teams or departments for their respective
 cloud costs based on their actual usage. Chargeback is dual-faceted. You can
 charge others and others can charge you based on resource consumption and
 services rendered. For example, your workload uses centralized security services.
 For one month, the security team billed you $10,000 for their services. But you
 charged the sales and marketing departments $7,000 and $8,000, respectively, for
 using your workload. All chargeback transactions, both credits and debits, are
 integrated into your centralized cost data sink. Chargeback ensures every expense
 is accounted for and incorporated into your organization's financial management.
 It provides a holistic view and promoting optimization of interdepartmental costs.
 Provide comprehensive reports . Cost reports should include the cost of cloud services
 and vendors. The report should include costs incurred (invoiced), prepaid costs
 (amortized), trends, forecasts, credits, and cost variance. In both showback and
 chargeback systems, cost reports should include the following elements:
 Incurred costs : Incurred costs refer to the actual costs accrued based on metered
 usage. These costs are calculated based on the consumption of resources or
 services within a specific billing period.
 Prepaid costs : Prepaid costs are expenses paid in advance and are spread out over
 a specific period of time. These costs are typically amortized or allocated evenly
 over the duration of the prepaid period.
 Trends : Analyzing cost trends involves examining the historical data to identify
 patterns and changes in spending over time. This analysis helps you understand
 how costs fluctuate and identify any underlying factors.
 Forecasts : Cost forecasts predict future spending based on historical data and
 trends, allowing you to estimate future costs and plan accordingly. Forecasts can
 be generated using various techniques such as machine learning algorithms.
 Credits : Service providers often provide credits (free utilization) on services. Cost
 reports should include credit balances and usage to properly understand spending
 needs.
Cost variance : Cost variance in a cost report refers to the difference between the
 actual costs incurred and the expected or budgeted costs. It helps you identify
 deviations from the planned costs and understand the reasons behind them.
 Each cost item should have a directly responsible individual (DRI) as the   resource owner .
 Assigning a resource owner to each cost item ensures clear accountability for the
 associated costs. It helps identify who is responsible for managing and optimizing the
 usage and cost of specific resources or services. Resource owners are important for:
 Cost allocation : Having a resource owner assigned to each cost item enables
 accurate cost allocation. Resource owners ensure cost attribution to the
 appropriate teams, departments, or projects, facilitating financial transparency and
 budget management.
 Communication : Assigning resource owners promotes effective communication
 and collaboration within a workload team and organization. It facilitates
 discussions about cost management, encourages sharing of best practices, and
 enables resource owners to work together to optimize costs collectively.
 Decision-making : Resource owners play a crucial role in decision-making related to
 resource provisioning, scaling, and optimization. They have the necessary insights
 and ownership to make informed decisions that align with business objectives and
 cost optimization goals. Resource owners can actively monitor and analyze the
 costs associated with their resources. They can identify cost-saving opportunities,
 optimize resource usage, and make decisions to control and reduce costs.
 Regularly review spending against the budget and cost model with stakeholders.
 Regular reviews help in identifying cost trends, outliers, and areas for optimization. It's
 important to involve stakeholders such as finance teams, operations teams, and
 decision-makers in these reviews to drive cost optimization initiatives. Reviews ensure
 that costs are aligned with expectations and allow for adjustments if necessary. Monitor
 changes in usage patterns, adjust resource allocations as needed, and implement cost-
 saving measures based on ongoing analysis of cost data.
 Assign resource owners
 Review cost data
 Analyze cost data
Review the cost data collected from your workload to gain insights into your spending
 patterns. Reviews can include analyzing resource utilization, identifying cost drivers, and
 understanding the distribution of costs across different components of your workload.
 You should also notice increases and decreases in costs, for example, in compute usage
 and network transfer costs. Look for areas where you can optimize costs without
 sacrificing performance or functionality. For example, identify underutilized resources,
 rightsizing instances, or cost-saving features provided by your cloud provider.
 When examining the architectural decisions of your workload, it's essential to focus on
 cost implications. Utilizing alternative patterns or cloud-native offerings can lead to
 significant cost savings. Opting for platform as a service (PaaS) or software as a service
 (SaaS) over infrastructure as a service (IaaS) can be more economical. With PaaS, not
 only are infrastructure expenses part of the service's pricing, but the platform also
 simplifies the provisioning and management of these resources under a unified cost. For
 instance, deploying a lower tier virtual machine as a jump box might introduce extra
 costs for storage, server management, and public IP configuration. In contrast, PaaS
 handles these complexities, offering a consolidated cost that often encompasses
 enhanced security.
 Implementing automated alerts can trigger budget notifications at key thresholds. These
 alerts can be set up to notify stakeholders and DRIs when costs exceed predefined limits
 or when there are significant deviations from expected spending patterns. Budget alerts
 and forecast alerts are two different types of cost alerts used for automating cost alerts.
 Use budget alerts.   Budget alerts allow you to set a budget amount and define
 thresholds for actual costs. When the actual costs exceed the specified thresholds,
 budget alerts are triggered. These alerts help you monitor your spending and notify you
 when you're approaching or exceeding your budget. Budget alerts are based on the
 actual costs you accrued. Workload spend tends to vary. You should, at minimum, set
 alerts for the target budget at the anticipated costs (100 percent), ideal spend (90
 percent), and less than ideal spend (110 percent).
 Use forecast alerts.   Forecast alerts provide advanced notification when your spending
 trends are likely to exceed your budget. These alerts are generated based on forecasted
 cost predictions. When the forecasted cost exceeds the set threshold, forecast alerts are
 triggered. Forecast alerts help you anticipate potential cost overruns so you can take
 Review architectural choices
 Automate cost alerts
proactive measures to control your spending. You should set the forecast alert at 110
 percent of the target budget.
 Use anomaly detection.   Anomaly detection helps identify unexpected or abnormal
 patterns in cost data, allowing you to detect and address cost anomalies promptly.
 Utilize anomaly detection techniques to identify deviations from trend baselines, such as
 unexpected spikes or drops in costs, and take appropriate action. You should tune
 anomaly detection to catch fluctuations that your spending guardrails can't or
 intermittently don't prevent.
 Based on the analysis of cost anomalies, determine the necessary actions to address the
 situation. Action plans might involve optimizing resource utilization, resizing virtual
 machines, implementing Azure Policy controls, or adjusting budgets. It's important to
 align cost control measures with business values and obtain the necessary approvals for
 budget adjustments.
 Implement automated processes to identify and address cost variances in real-time.
 Options include automatically scaling resources, automating shutdowns, or establishing
 workflows for investigation and mitigation of cost anomalies. Establish key performance
 indicators (KPIs) to measure the accuracy of cost forecasts, cost versus budget, the
 number of unexpected anomalies, and the time to react to forecast alerts. Regularly
 review forecasts, track variance, and ensure alignment with budget expectations.
 Risk : Automating the collection and review of cost data can save time and
 effort. However, relying solely on automation might overlook certain cost
 optimization opportunities that require manual review and analysis. Finding the
 right balance between automation and manual review is crucial.
 Collecting and grouping cost data : Azure provides services like   Cost analysis   and Azure
 Advisor that help track and analyze your Azure spending and usage. These services
 capture the necessary data to calculate costs accurately. Use Azure tags to group costs
 to align with different business units, engineering environments, and cost departments.
 Tags provide the visibility needed for businesses to manage and allocate costs across
 different groups.
 Generating cost reports :   Cost analysis   offers customizable reports that provide insights
 into your incurred costs, prepaid costs, trends, and forecasts. These reports can be
 tailored to your specific requirements and provide a comprehensive view of your costs.
 Azure facilitation
Reviewing cost data :   Microsoft Power BI   can help with collecting and reviewing cost
 data. Power BI provides a comprehensive solution for collecting, reviewing, and
 analyzing cost data. It enables you to gain insights, track trends, and optimize costs
 effectively. It integrates with Cost Management and allows you to import cost data into
 Power BI.
 For smaller cost data sets, you can use   Usage Details API   to get programmatic retrieval
 of raw, unaggregated cost data that corresponds to your Azure bill.
 Reviewing architecture design choices : Azure provides a wide range of PaaS resources.
 Here are some examples of when you might consider PaaS options:
 Task   Use
 Host a web server   Azure App Service   instead of setting up IIS servers.
 Indexing and querying
 heterogenous data
 Azure Cognitive Search   instead of ElasticSearch.
 Host a database server   Azure offers many SQL and no-SQL options such as Azure SQL
 Database and Azure Cosmos DB.
 Secure access to virtual
 machine
 Azure Bastion   instead of virtual machines as jump boxes.
 Network security   Azure Firewall   instead of virtual network appliances.
 Automating alerts : Cost Management enables you to set up   automated alerts and
 actions   based on spending thresholds or budgets. These alerts can trigger notifications
 to stakeholders when costs exceed predefined limits or deviate from expected patterns.
 You should use   Cost analysis   to view and respond to cost anomalies. This feature can
 highlight unexpected spikes or drops in costs, allowing for timely investigation and
 action.
 Group and filter options in cost analysis and budgets
 Monitor usage and spending with cost alerts in Cost Management
 Azure billing and cost management budget scenario
 Group and allocate costs using tag inheritance .
 Allocate Azure costs
 Related links
 Cost Optimization checklist
Refer to the complete set of recommendations.
 Cost Optimization checklist
Recommendations for setting spending
 guardrails
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:04   Set spending guardrails. Guardrails should include release gates, governance
 policies, resource limits, and access controls. Prioritize platform automation over
 manual processes.
 This guide describes the recommendations for setting spending guardrails. Spending
 guardrails are measures to control and manage costs within a specified budget. They
 help prevent unexpected or excessive spending and promote cost-effective utilization of
 resources. Without spending guardrails, your workload costs might exceed your budget,
 leading to unplanned expenses that can strain your financial resources.
 Definitions
 Term   Definition
 Governance
 policies
 A set of rules that enforce compliance and enable auditing of workload
 resources.
 Governance   A set of policies, processes, and controls that help ensure that the workload
 is managed effectively, securely, and in compliance with organizational and
 regulatory requirements.
 Infrastructure as
 code (IaC)
 A descriptive model for defining and deploying infrastructure, including
 networks, virtual machines, load balancers, and connection topologies.
 Release gate   A condition or checkpoint in a release pipeline that must be satisfied before
 the deployment can proceed. A release gate helps to ensure that specific
 criteria are met before software is released.
 Set spending guardrails by implementing measures to control and manage your costs
 within a specified budget. These measures include governance policies, access controls,
 release gates, budget thresholds, and alerts. Automation reduces the risk of human
 error, improves efficiency, and assists the consistent application of spending guardrails.
 Prioritize platform automation over manual processes. Automation tools and services
 Key design strategies
the platform provides can streamline resource provisioning, configuration, and
 management.
 Governance policies can act as spending guardrails on various aspects of resources such
 as resource types, configurations, tags, location, and data management. Many cloud
 platforms have a service that automates the enforcement of governance policies. Use
 automated policies to control resource usage, enforce accountability, and eliminate
 spending on restricted resource types. Here are some of the policies you should
 consider enforcing:
 Restricted resource types : Policies can specify which types of resources are allowed
 or disallowed within an organization. For example, an organization might have a
 policy that restricts the use of certain expensive resource types to control costs.
 Resource limits : Set resource limits to controls costs and prevent overprovisioning.
 Include limits on the number of resources that can be provisioned, the size of
 resources, and the duration of resource usage in your policy. These limits can help
 you to prevent excessive spending and optimize resource utilization. For example,
 resource limits can minimize the effects of an unauthorized account breach related
 to crypto mining.
 Defined resource configurations : Policies can define specific configurations for
 resources. You can enforce settings on resources that promote cost optimization
 such as automatic scaling and data archiving
 Restricted locations : You can use policies to restrict the deployment of resources to
 specific regions or locations. Consider restricting locations to avoid costly data
 transfer fees and to maintain compliance with data sovereignty regulations.
 Managed data : Use policies to enforce data management practices that help
 optimize costs. For example, you can implement policies that require the use of
 lower-cost storage tiers for less frequently accessed data or policies that define
 expiration rules for data retention.
 Enforced metadata : Establish policies that mandate the use of specific metadata for
 better tracking and cost allocation. You can also use metadata in your automation
 or manual review. For example, use metadata to automate resources backups by
 using a backup tag. A consistent metadata policy helps to align costs with
 spending guardrails.
 Use governance policies
Limited idle resources : Use policies to identify idle resources so you can delete or
 repurpose them. Consider setting policies that automatically shut down instances
 during the hours they’re not in use.
 Risk : If you implement automatic scaling, set a maximum scaling threshold
 based on testing. Maximum thresholds can help you avoid massive scaling spikes
 that cause cost overruns, but a threshold that’s set too low might negatively affect
 performance. For more information, see   Recommendations for optimizing scaling
 costs .
 Configure access controls to set restrictions that prevent overspending and to help
 ensure that only authorized individuals can consume resources. Access controls can help
 reduce the risk of accidental or unnecessary changes that negatively affect cost
 optimization. To implement access controls for cost optimization, follow these steps:
 1.   Identify necessary control.   Identify the resources and services that need access
 controls.
 2.   Define access policies.   Define access policies based on the principle of least-
 privilege access, granting users only the necessary permissions to perform their
 tasks. For example, some users might need only read access, while others might
 also require write or delete permissions.
 3.   Implement authentication.   Implement authentication methods, like
 username/password, multifactor authentication, or integration with identity
 providers, to help ensure that only authorized users can access resources.
 4.   Use role-based access control (RBAC).   Set up RBAC to assign roles and permissions
 to users based on their job responsibilities. Using RBAC can help you manage
 resource access effectively.
 5.   Review and update controls.   Regularly review and update access controls to ensure
 that they align with the changing needs of the organization. Remove unnecessary
 access permissions and adjust access levels as needed.
 Release gates are checkpoints or conditions that must be met before a release or
 deployment can proceed. Use release gates to help ensure that the release is cost-
 effective and aligns with optimization goals. Release gates offer a structured approach
 Configure access controls
 Use release gates
to the identification and implementation of cost-saving measures. To implement release
 gates for workload cost optimization, consider the following steps:
 1.   Establish release gate criteria.   Establish the conditions or criteria that must be met
 before resources are released or deployed. Include factors such as spending limits,
 resource utilization thresholds, or project milestones.
 2.   Incorporate release gates.   Incorporate the release gates into the deployment
 pipeline. You can use automation tools or custom scripts to ensure that resource
 deployments are subject to the defined criteria.
 3.   Monitor spending.   Continuously monitor spending and resource usage against the
 defined criteria. If the organization exceeds spending thresholds, the release gates
 should prevent further deployments until the issue is addressed.
 It's important to set alerts for budgets, cost anomalies, and commitment-based plan
 utilization to optimize costs. These alerts provide visibility into your cloud spending and
 enable proactive cost management. Be careful to manage notification recipients for
 alerts and keep the recipient list up to date with current responsibilities and access.
 Some alerts that you might create to optimize costs include:
 Budget alerts : Set alerts on budgets to track your spending against predefined
 thresholds. You can monitor your costs and receive notifications when you
 approach or exceed the budgeted amount by creating a monthly budget, billing
 account, or resource group. Budget alerts help you to stay informed on your
 spending and take preventative actions to control costs.
 Cost anomaly alerts : Anomaly alerts notify you about unexpected cost variations
 that might indicate inefficiencies or abnormal spending patterns. You can
 configure these alerts to identify anomalies in the actual or forecasted costs. Use
 cost anomaly alerts to investigate the underlying cause of a cost variation and take
 corrective actions when necessary.
 Commitment-based plan utilization alerts : Implement commitment-based plan
 utilization alerts to monitor your plan usage. If you have commitment-based plans,
 setting alerts on plan utilization can help you effectively manage and maximize the
 value of these commitments. You can configure these alerts to notify stakeholders
 if the utilization of commitment-based resources drops below a desired threshold.
 Optimize your commitment-based resources and ensure that you use the benefits
 of your commitments.
 Configure cost alerts
Infrastructure as code is the practice of managing and provisioning infrastructure
 resources by using code, typically in the form of configuration files. Implement this
 strategy to define and automate the deployment and configuration of infrastructure
 resources, such as virtual machines, networks, and storage, by using code-based
 templates.
 IaC strategies provide a structured and repeatable approach to managing and
 controlling infrastructure resources. IaC can help you to deploy resources as-needed,
 delete resources without running them continuously, and optimize costs by ensuring
 you deploy and configure resources according to predefined rules. Follow these steps to
 use IaC for cost optimization:
 1.   Create IaC templates.   Create a code-based template language to define your
 infrastructure resources and their configurations. These templates let you specify
 the desired state of your infrastructure resources in a declarative manner.
 Implement best practices for cost optimization in your infrastructure code.
 Consider right-sizing your resources by using reserved instances or savings plans.
 Use cost-effective storage options and apply resource metadata for cost allocation
 and tracking.
 2.   Store templates.   Store IaC templates in a version control system to track changes
 and manage different versions. You can use version control to maintain a history of
 your infrastructure configurations and foster collaboration among team members.
 3.   Use parameters.   Use parameters in your templates to make them reusable and
 configurable. By using parameters, you can easily customize your infrastructure
 deployments for different environments or scenarios.
 4.   Use ephemeral environments.   Use ephemeral environments for development,
 testing, and staging purposes to optimize costs. Ephemeral environments should
 only be run when necessary. Create these environments by using IaC tools and
 delete the environment when you're finished.
 5.   Use IaC tools.   Use IaC tools and frameworks to automate the deployment and
 configuration of your infrastructure resources. Use automation to consistently and
 reliably deploy resources according to your defined policies.
 6.   Monitor deployed resources.   Regularly monitor your resources and their costs to
 ensure compliance with your spending policies. Use monitoring and alerting tools
 to identify any deviations from the defined guardrails and take corrective actions
 Use IaC
as needed. Check for unused resources and delete them, preferably with
 automation.
 Using governance policies : Use   Azure Policy   to define and enforce governance policies
 that align with your cost optimization goals. You can use Azure Policy to set rules on
 management groups, subscriptions, and resource groups. These policies can regulate
 resource provisioning, usage limits, and cost allocation. Use policies to promote
 rightsizing of resources, identify and eliminate idle or underutilized resources, and
 encourage the use of cost-effective services and architectures.
 Azure allows you to set limits or quotas to prevent unexpected costs. You can define
 limits on the number of resources that can be provisioned, in addition to the size and
 duration of resource usage. Set these limits to help prevent overprovisioning and to
 control costs.
 Identify underused or idle resources.   Use   Azure Advisor   to optimize and reduce your
 overall Azure costs by identifying idle and under-utilized resources. Receive cost
 recommendations from the   cost   section in the   advisor   dashboard.
 Add resource metadata.   Use Azure governance to implement resource tagging and
 categorization. Tag resources using relevant metadata to track and allocate costs
 to different departments, projects, or cost centers. Visibility into cost attribution
 can help you identify areas of high spending, optimize resource allocation, and
 facilitate better cost management.
 Configuring access controls : Use Azure RBAC to manage access to resources. You can
 use RBAC to grant permissions to users, groups, or applications based on their roles.
 Implement RBAC to help ensure that only authorized users have access to resources,
 reducing the risk of unauthorized resource usage and potential cost implications.
 Using release gates : Use   Azure Pipelines   release management to define and enforce
 your release gates. You can set up manual or automated checkpoints to help ensure that
 you meet specific criteria, such as security checks, compliance requirements, and cost
 thresholds.
 Using infrastructure as code.   You can use Azure tools and services to deploy and
 manage infrastructure resources by using code. By using tools like Azure Resource
 Manager (ARM) templates, Azure Bicep, and Azure DevOps, you can define and deploy
 your infrastructure resources in a declarative manner. Azure has   Bicep, Azure Resource
 Manager, and Terraform templates   for every Azure resource.
 Azure facilitation
Use   Azure Pipelines   or other continuous integration and continuous delivery (CI/CD)
 tools to automate the build, test, and deployment processes. Teams can use pipelines to
 define a series of steps and actions that run automatically whenever changes are made
 to the codebase. Automate these processes to reduce manual effort, ensure consistency,
 and accelerate the delivery of software.
 Consider using lower-cost resources for your ephemeral or nonproduction
 environments to optimize costs. Azure provides various pricing tiers for resources. Azure
 DevTest Labs pricing and Azure Reservations are cost-saving methods that you can
 explore for ephemeral environments.
 Git repositories, such as   Azure Repos   and   GitHub   , provide version control capabilities
 for managing code and infrastructure configurations. Teams and developers can use
 automated repositories to collaborate, track changes, and maintain a history of their
 codebase.
 Azure Deployment Environments   empowers development teams to quickly and easily
 create app infrastructure by using project-based templates that establish consistency
 and best practices while maximizing security. On-demand access to secure
 environments accelerates the stages of the software development lifecycle in a
 compliant and cost-efficient way.
 The   Azure Developer CLI   is an open-source tool that accelerates the time it takes for you
 to get your application from a local development environment to Azure. The Azure
 Developer CLI offers developer-friendly commands that map to key stages in your
 workflow, whether you're working in the terminal, an integrated development
 environment (IDE), or CI/CD.
 Configuring cost alerts : Use   Microsoft Cost Management   to optimize costs and enforce
 spending guardrails. You can use cost management features to set budgets and alerts,
 visualize cost information by using tools like Power BI, and analyze cost patterns and
 performance bottlenecks.
 Central teams should use the Cloud Adoption Framework guidance to set up spending
 guardrails across the organization so workload teams understand what the central team
 can offer.
 For more information, see   Cost Management policy compliance processes   and   Develop
 cost governance policy statements . We encourage the organization to   Adopt policy-
 driven guardrails   for implementation.
 Organizational alignment
Assign access to Cost Management data
 Cost Management tools in Azure
 Create and manage budgets
 Identify anomalies and unexpected changes in cost
 Monitor usage and spending with cost alerts
 Refer to the complete set of recommendations.
 Related links
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for getting the best
 rates from providers
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:05   Get the best rates from providers. You should find and use the best rates for cloud
 resources and licenses. Regularly review cost savings. Cost reviews should include
 regional pricing, pricing tiers, pricing models (consumption or commitment-based),
 license portability, corporate purchasing plans, and price sheets.
 This guide describes the recommendations for getting the best rates from providers for
 your workload. Getting the best rates is the practice of finding and securing the most
 cost-efficient pricing options for cloud and software resources without modifying
 architecture, resources, or functionality. By optimizing rates, you can reduce cloud costs
 without changing the workload. A small rate reduction on services you use a lot
 provides significant cost savings. Without rate optimization, you end up paying more for
 your resources, services, and licenses than necessary.
 Definitions
 Term   Definition
 Consumption-based
 billing model
 A pricing model where you're charged based on the actual usage of the
 service. Examples include the number of virtual machines deployed, the
 amount of storage used, and the amount of data transferred.
 Commitment-based
 billing model
 A pricing model where you reserve and pay for a specific amount of usage
 in advance and can often get a discounted rate compared to consumption
 pricing.
 Rate   The unit price for using a service or license.
 Getting the best rates requires actively searching for the most cost-effective pricing
 models for all workload components. It takes into consideration price differences across
 regions, the benefits of different billing models, such as consumption (pay-as-you-go)
 versus commitment-based billing. It also involves software licenses and corporate
 discount plans.
 Key design strategies
To get the best rates on the resources and licenses in your workload, you should start
 with identifying and reducing costs in the most expensive areas. Evaluate the discounts
 available from providers, and choose the right discounts based on workload needs.
 Regularly check for discounts and reduce licensing fees where possible. Determine if it's
 more cost effective to build or buy new workload solutions.
 Understanding the workload is the first step to finding and using the best rates on
 infrastructure, resources, licenses, and third-party services. It prepares you to make
 informed decisions and implement cost optimization strategies that are specific to the
 needs of the workload.
 Here are actions that you can take to understand the workload rates:
 Take inventory.   List all the components of your workload, including infrastructure,
 cloud resources, licenses, third-party services, and any other expenses related to
 the workload.
 Understand spending.   Gain a clear understanding of the current spending for each
 item in the inventory list. Identify what you're paying for and where most of your
 expenses lie.
 Create an ordered list of workload expenses.   List the most expensive components
 and work your way down to the least expensive. This exercise helps you prioritize
 your optimization efforts and focus on the areas that have the highest effects on
 cost.
 For your billing model, you choose between consumption (pay-as-you-go) and
 commitment-based billing models. You base the selection of consumption versus
 commitment-based pricing on the predictability, duration, and usage consistency of
 workload components. When you make this decision, you must collaborate with
 development and purchasing teams to evaluate resource needs, usage patterns, and
 potential cost optimization ideas.
 Selecting the right billing model is crucial for cost-effectiveness. It helps align the
 workload with business objectives and get the best rates for the specific requirements of
 a workload. To determine the right billing model, consider the following strategies:
 Create an ordered list of expenses
 Determine the right billing model
 Understand the consumption-based billing model
Consumption-based billing model (pay-as-you-go) is a flexible pricing model that allows
 you to pay for services as you use them. Cost variables for consumption pricing include
 how long a resource is running. Service meters have various billing increments, such as
 per hour or per second. This model provides flexibility and cost control, because you
 pay for only what you consume.
 The consumption-based billing model is best suited for the following scenarios:
 Variable workload : A variable workload has unpredictable spikes or seasonal
 variations in usage. Consumption-based billing allows you to scale resources up or
 down to meet the fluctuations in demand. It helps you to provide the required
 performance and not overpay during times of low usage.
 Preproduction environments : Consumption-based billing is preferred for
 development and test environments that are ephemeral. It offers the advantage of
 paying only during the project. Ensure that you provide resources aligned with the
 development effort. Resources cost less when development is scaled down.
 Short-term projects : Short-term projects often have specific resource requirements.
 Consumption-based billing allows you to pay for the resources only during the
 project.
 Tradeoff : Many on-premises environments are always on and always available.
 Being intentional about services might lower rates, but you must account for some
 creation time and operational overhead.
 Commitment-based pricing allows you to reserve a specific amount for a specific
 duration and pay for it in advance. By reserving the usage up front, you can get a
 discounted rate compared to consumption-based billing.
 The amount you save with commitment-based pricing depends on factors such as the
 duration of the reservation, the reserved capacity, and the service. Commitment-based
 pricing is best suited for the following scenarios:
 Predictable workloads : If your workload has a consistent usage pattern, you can
 commit to a certain capacity over time and get a significant discount over
 consumption-based billing. Those instances incur charges whether you use them
 or not.
 Production environments : Commitment-based billing is suitable for production
 environments where you have a good understanding of the workload's resource
 Understand the commitment-based billing model
needs.
 Long-term projects : Commitment-based billing can be cost-effective for projects
 that have long-term resource requirements, even if they aren't highly predictable.
 To ensure effective optimization of workload costs, the development team (or architect)
 and the purchasing team must work together. Combining their expertise enables you to
 identify opportunities to optimize costs and make informed decisions.
 Here's a suggested process for collaborating on rate reduction efforts:
 1.   Identify opportunities for cost optimization : Together, the teams should identify
 potential areas for cost optimization, such as infrastructure, cloud resources,
 licenses, and third-party services. Consider factors like usage patterns, scalability,
 and workload requirements.
 2.   Assess resource requirements : Determine the resources needed to support the
 component or workload. Consider factors such as infrastructure, maintenance, and
 ongoing support. Understanding these requirements can help you gauge the long-
 term commitment involved.
 3.   Evaluate options : Assess your options for cost optimization, such as pay-as-you-go
 versus commitment-based plans. Evaluate the pros and cons of each option in
 terms of cost savings and effect on performance. Evaluate the performance tiers in
 each service and the pricing differences between them.
 It's important to assess how long you need a particular component to determine if
 committing to a commitment-based plan makes sense. If the expected usage duration is
 less than a year, don't commit to a commitment-based plan. Consider the flexibility of
 pay-as-you-go options for shorter-term requirements.
 To determine the duration of component usage, you can follow this process:
 1.   Gather usage data : Collect data on the historical usage of the component or
 workload. This data can include how long the component has been in operation
 and the frequency of usage.
 2.   Analyze usage patterns : Analyze the collected usage data to identify patterns and
 trends. Look for consistent usage over a specific period of time or recurring usage
 Discuss options with the workload team
 Determine component permanence
patterns. This analysis helps you understand the typical duration of component
 usage.
 3.   Consider future requirements : Consider any future requirements or changes in your
 component or workload. Evaluate whether any upcoming changes might affect its
 usage duration.
 4.   Assess business needs : Evaluate the business needs and objectives associated with
 the component or workload. Consider factors such as project timelines, budget
 constraints, and the overall strategy of your organization.
 Anticipating future developments can help you assess the long-term commitment
 required and whether it aligns with your objectives. This assessment helps you
 determine the appropriate duration for component usage.
 When you're considering a commitment-based plan, commit to the maximum
 consistent usage of a component. By committing to the maximum consistent usage, you
 can maximize the potential savings and cost optimization. However, there are a few
 factors to consider:
 Usage patterns : Analyze the historical usage patterns of the component. If the
 usage is consistently high and stable, committing to the maximum consistent
 usage makes sense. But if the usage is highly variable or unpredictable, committing
 to the maximum consistent usage might not be feasible or cost-effective.
 Flexibility and scalability : Consider the flexibility and scalability of the component. If
 the component can easily scale up or down based on demand, it might be more
 suitable to opt for flexible pricing models that allow you to adjust resources
 dynamically. This way, you can align your costs with the actual usage of the
 component.
 Engagement with the provider : Communicate with the provider to gather
 information about its plans, roadmap, and commitment to the component or
 workload. This dialog provides valuable insights into the provider's long-term
 vision and commitment level.
 Cost analysis : Perform a cost analysis to assess whether the potential savings of
 committing to a higher usage level outweighs the risks of not fully utilizing the
 commitment.
 Determine usage consistency
 Select the right commitment-based plan
Strategic usage of commitment-based plan can significantly minimize costs for
 applicable resources. It allows you to effectively plan and allocate resources. To select
 the right commitment-based plan, consider the following strategies:
 Choose an appropriate commitment-based plan : Select a commitment-based plan
 that covers the minimum capacity that the workload requires. Starting with the
 minimum commitment gives you flexibility while you still benefit from cost savings.
 Having a clear understanding of the workload's minimum capacity requirements
 before you commit to a commitment-based plan minimizes risk and ensures that
 you optimize your savings. However, there are exceptions. A commitment that
 requires minimal upfront costs has a lower risk. The lower the commitment risk, the
 quicker you can commit to a commitment-based plan. As the cost and risk of a
 commitment grow, you need to understand your minimum consistent usage for
 each component you're committing to.
 Increment commitments : As the capacity of your workload grows, gradually
 increase your commitments. Start small and scale up. Increment scaling up based
 on the workload's actual usage.
 Renegotiate and consolidate : Regularly renegotiate and normalize commitment-
 based plans to align their ending time. This alignment allows you to consolidate
 them into a single line item on your bill, so it's easier to manage and optimize
 costs.
 Eliminate underutilization : You need to evaluate and optimize commitment-based
 contracts to ensure they deliver their full potential value. Regularly review and
 analyze your charges and usage data. Understand the breakdown between actual
 cost and amortized costs and reconcile the data to ensure accurate billing.
 Monitor utilization. Keep an eye on how much you're using your commitment-
 based plans. Set up alerts to tell you if you're not using all of your reserved
 resources. Check how you're using them over time and get rid of any you're not
 using. Make sure you're using the right size of virtual machines to get the most out
 of your plan. You can also adjust the sizes to fit what you already paid for.
 Modify the commitment-based plan. Consider changing the scope of the
 reservation to share, allowing it to apply more broadly across your resources. It can
 help increase utilization and maximize savings. If you find underused commitment-
 based plans, try exchanging unused quantity or canceling and refunding plans.
 Evaluate and commit to available discounts
Assess and analyze the potential discounts that can be applied to a specific workload.
 This process helps you identify opportunities for cost reduction and optimize the
 expenditure associated with the workload. It also helps you allocate resources more
 efficiently.
 Try these tasks:
 Ask about trial offers : Use a provider's trial periods or negotiate free or reduced
 rates to execute proofs of concept. This approach allows you to try out the services
 or products with limited financial risk, so you can assess their suitability for your
 workload before you commit to a purchase. Remember to review the terms and
 conditions of any trial periods or negotiated agreements.
 Review provider offerings : Understand the discounts and pricing models that
 providers offer. Explore volume-based discounts, promotional offers, or discounts
 for long-term commitments. Discuss the available options that can meet the
 variability and flexibility requirements of your workload. Include information about
 different pricing models, scaling options, or commitment-based agreements.
 Analyze usage and consumption : Assess the workload's usage and consumption
 patterns to determine if the workload meets the eligibility criteria for specific
 discount programs. This analysis helps you identify the most suitable discounts for
 your workload.
 Evaluate contract terms : Review the terms and conditions of existing contracts or
 agreements to identify any potential discount options. Consider the duration of
 the commitment, renewal terms, and the possibility of negotiating better rates.
 Communicate with providers : Know the actual and anticipated usage of a workload
 when you discuss discounts. Let the providers know what environment the
 discussion is about. For example, you can often get discounts on preproduction
 environments. Ask providers to discuss available discount options, such as product
 bundling. Ask specific questions about discount programs, eligibility criteria, and
 any negotiation possibilities.
 Understand reseller options : Consider engaging with resellers who can provide
 extra insights into available discounts or offer alternative pricing models. Resellers
 might have access to specialized programs or discounts that can benefit your
 workload.
 Committing to the right discount options is where you act on your evaluation. You're
 equipped with the available options. You communicated your needs and workload data
to the various providers. Now you need to lock in the discounted rates for a defined
 period, which can result in significant cost savings compared to pay-as-you-go pricing.
 Building a solution in-house allows for granular control over the features and
 configuration. This control can help you eliminate unnecessary functionality and
 optimize rates. However, building a solution in-house requires significant upfront
 investment in development time and maintenance.
 When you buy a solution, such as from a marketplace, it offers quicker deployment with
 potentially lower upfront costs. But buying a solution might involve ongoing
 subscription or licensing fees.
 Here are key considerations when you're deciding whether to build or buy a solution:
 Control and customization : Assess the specific functionality that you need for your
 product or solution. Determine whether buying a solution meets your
 requirements or whether building allows for the customization and flexibility that
 provide better rates.
 Building a solution offers greater control over component selection and
 configuration. You can add customization to fit business needs and minimize
 unneeded features that might incur charges. Buying solutions provides
 preconfigured options with limited customization capabilities.
 Time to market : Assess the urgency and time constraints for deploying the
 workload component or solution. Building a solution in-house might take longer
 because of development and testing, whereas buying a solution allows for quicker
 deployment.
 Technical expertise : Building might require greater technical expertise to ensure
 proper configuration and maintenance over time. A custom solution requires effort
 up front and over time. Buying a solution is often more user-friendly and requires
 less technical knowledge.
 Cost : Evaluate the total cost of building a solution, including development
 resources, infrastructure, ongoing maintenance, and support. Compare the cost of
 building a solution with the cost of buying a solution. Include any support plans,
 licensing, or subscription fees. Buying a solution might provide more predictable
 pricing and potential discounts due to economies of scale.
 Decide whether to build or buy a solution
Support and updates : Consider the availability of support and updates for both
 building and buying. Assess the level of technical expertise required for each
 option and the ease of accessing support resources.
 Updates for custom solutions add costs by requiring separate environments,
 testing, and backups. For purchased solutions, research the reputation and track
 record of the marketplace providers. Consider factors such as provider reliability,
 customer reviews, and the provided level of support.
 Also consider the billing cycles. For example, subscription billing cycles are
 incentivized to maintain the quality of the solution over time. One-time purchases
 don't have the same cost incentive to maintain the solution.
 Optimizing licensing costs means using various licensing programs and options to
 minimize expenses while maximizing value. This approach helps ensure you get the best
 rates from providers, preventing overpayment for software and services. It's important
 to review the license associated with its design, build, and deployment phases. This
 review should encompass tools used in its software development, security, monitoring,
 and design components. These licensing programs might include options for:
 Hybrid use and bundling : In addition to exploring licensing programs, consider
 using hybrid use and bundling options. These programs can provide extra cost
 savings by optimizing licensing for both on-premises and cloud environments.
 Negotiations : Don't hesitate to negotiate with your provider to secure better
 licensing terms. Negotiations can often lead to more favorable pricing and
 discounts.
 Dev/test pricing : Take advantage of dev/test pricing options that your provider
 offers. These programs typically provide discounted rates for nonproduction
 environments, so you can save costs during development and testing phases.
 Volume discounts : As your usage increases, you might become eligible for volume
 discounts. Cloud service providers often offer discounted rates based on the scale
 of usage, so it's important to monitor your usage and explore opportunities for
 cost optimization.
 Existing enterprise agreements : Check your existing enterprise agreements to see if
 any licensing benefits or cost-saving opportunities are available. Your procurement
 department or license reseller can provide valuable insights in this area.
 Optimize licensing costs
Microsoft Cost Management : Azure provides tools and features for managing and
 optimizing costs, such as Microsoft Cost Management. These tools allow you to track
 and analyze your cloud spending, set budgets, get cost alerts, and access detailed cost
 reports.
 Azure reservations and Azure savings plans : Reservations and savings plans allow you
 to commit to using specific resources for a term and get significant discounts on Azure
 services. Here are the details:
 Azure reservations   help you save money by committing to one-year or three-year
 plans for multiple products. Committing allows you to get a discount on the
 resources that you use.
 Reservations can significantly reduce your resource costs from pay-as-you-go
 prices. Reservations provide a billing discount and don't affect the runtime state of
 your resources. After you purchase a reservation, the discount automatically
 applies to matching resources.
 You should use reserved instances when you don't expect certain services,
 products, and locations to change over time. We highly recommend that you begin
 with a reservation for optimal cost savings.
 An   Azure savings plan   for compute is a flexible pricing model. It provides savings
 off pay-as-you-go pricing when you commit to spending a fixed hourly amount on
 compute services for one or three years.
 Committing to a savings plan allows you to get discounts, up to the hourly
 commitment amount, on the resources that you use. Savings plan commitments
 are priced in US dollars for Microsoft Customer Agreement and Cloud Solution
 Provider customers, and in local currency for Enterprise Agreement customers.
 Savings plan discounts vary by meter and by commitment term (one year or three
 years), not commitment amount.
 Savings plans provide a billing discount and don't affect the runtime state of your
 resources. You should use Azure savings plans for more flexibility in covering
 diverse compute expenses by committing to specific hourly spending.
 Eliminating unused reservations and savings plans : To eliminate unused reservations
 and savings plans, you can use the Microsoft Cost Management and Billing tools. They
 provide insights into your reservation and savings plan usage, allowing you to identify
 Azure facilitation
any unused or underutilized commitments and make adjustments accordingly.
 Utilization can be viewed in the Azure portal under the Reservations section.
 Azure dev/test :   Azure dev/test   is an offer that comes with Visual Studio subscription
 benefits. With this offer, you get some Azure monthly credits to try various Azure
 services at no cost. Credit amounts vary by subscription level. You can also benefit from
 discounted Azure dev/test rates for various Azure services, which enable cost-efficient
 development and testing.
 Azure services : Many Azure services offer both consumption and commitment-based
 billing models. You can switch to better align to your usage, potentially without
 sacrificing functionality.
 Azure Hybrid Benefit : With   Azure Hybrid Benefit   , you can reduce the overall cost of
 ownership by using your existing on-premises licenses to cover the cost of running
 resources in Azure. This benefit applies to both Windows and Linux virtual machines,
 along with SQL Server workloads. To take advantage of Azure Hybrid Benefit, you need
 to ensure that your licenses are eligible and meet the requirements.
 License Mobility : Azure supports   License Mobility   . You can bring your own licenses
 for certain software products and apply them to Azure resources. This ability can help
 reduce licensing costs and simplify license management.
 Licensing agreements : Microsoft offers commitment-based and transactional licensing
 options for organizations that want to purchase Microsoft cloud services subscriptions,
 on-premises software licenses, or   Software Assurance   . Use these offers for your
 workload as applicable. Microsoft offers various volume licensing programs and
 agreements based on your workload's needs, including:
 Microsoft Enterprise Agreement
 Microsoft Customer Agreement
 Microsoft Open Value program
 Microsoft Products and Services Agreement
 For more information, see the   Microsoft licensing resources   .
 Azure spot instances : Azure spot instances provide access to unused Azure compute
 capacity at discounted prices. By using spot instances, you can save money on
 workloads that are flexible and can handle interruptions.
 Azure reservations
 Related links
Azure savings plan
 Azure dev/test
 Azure Hybrid Benefit
 License Mobility
 Software Assurance
 Microsoft Enterprise Agreement
 Microsoft Customer Agreement
 Microsoft Open Value program
 Microsoft Products and Services Agreement
 Microsoft licensing resources
 Refer to the complete set of recommendations.
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for aligning usage to
 billing increments
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:06   Align usage to billing increments. You should understand billing increments
 (meters) and align resource usage to those increments. Modify the service to align
 with billing increments, or modify resource usage to align with billing increments.
 Consider using a proof of concept to validate billing knowledge and design choices
 for major cost drivers and to reveal ways to align billing and resource usage.
 This guide describes the recommendations for aligning resource usage to billing
 increments. Resources are billed at specific increments, such as per hour or per instance.
 To optimize costs, you need to align your usage to those increments. You must either
 adapt a resource to your workload usage or adapt your workload to the resource billing
 increments, also called   meters . Implement the following guidance so you can ensure
 that your workload derives the maximum value from each resource. If you fail to align
 billing and design, you might incur unnecessary charges.
 Definitions
 Term   Definition
 Billing
 increment
 A usage amount that incurs a cost ( meter ), such as a unit of time, number of
 instances, or size of data.
 Billing factor   The type of usage that incurs costs, such as time, storage amount, data transfer
 amount, or number of requests.
 Aligning resource usage to billing increments is about making sure that your resource
 consumption closely matches the intervals or quantities that you're charged for. For
 instance, if a service charges by the hour but you use it only for a fraction of that time,
 you can adjust operations to maximize the use of that hour.
 To save money, ensure that you understand how you're billed for a service. You need to
 understand specific increments like hourly rates, per gigabyte charges, or per request
 costs. Adjust the service's configuration or how you consume the service to fit the billing
 Key design strategies
increments and ensure that you don't incur unnecessary costs. Evaluate your workload's
 specific needs and understand how you're billed for various resources. Based on your
 findings, adjust the usage or the resource to optimize costs.
 Billing factors differ among services. Billing factors include the instance number, time,
 transaction rate, and transaction size. They also include availability zone, location,
 storage amount, ingress data, and egress data. Familiarize yourself with the pricing
 thresholds of the services that you use. You can align your usage to maximize the value
 of the resource and only run incur charges when necessary.
 Here are some common billing factors:
 Runtime:   The runtime refers to the duration that a resource actively runs or is
 utilized. Runtime is typically measured in hours, days, or months. The runtime
 helps you analyze the cost implications of resource usage over time. It's important
 for cost optimization because you can identify opportunities to minimize resource
 usage and associated costs.
 Data transfer:   Data transfer refers to the movement of data into and out of a
 resource. Data transfer costs can vary based on the volume of data. Understand
 data transfer costs, so you can optimize data transfer patterns, select appropriate
 network configurations, and minimize costs associated with data movement.
 Specialized services:   Specialized services are services or features that you use with
 other resources. These services can include specialized databases, AI services, or
 other advanced capabilities. Evaluate the cost implications of specialized services
 because they might have separate pricing models or incur extra charges.
 Virtual CPUs (vCPUs):   The utilization of vCPUs within a resource is the vCPU usage.
 Resources such as virtual machines are often billed based on the number of vCPUs
 allocated to them. Monitor and optimize vCPU usage, so you can ensure efficient
 utilization of resources and minimize unnecessary costs.
 Uptime guarantees:   Uptime guarantees refer to the service-level agreements (SLAs)
 that cloud providers offer on the availability and reliability of their services. Uptime
 guarantees aren't directly related to billing, but they're important to consider when
 you want to optimize costs. Higher uptime guarantees can coincide with higher
 costs. Evaluate the tradeoff between the cost and the service availability.
 Billing increments determine how resource usage is measured and billed. For each
 billing factor, there's a billing increment. Familiarize yourself with the billing increments
 Determine billing factors
 Determine billing increments
of each service, so you can align resource usage to these billing increments.
 Here are some common types of billing increments:
 Time: * Resources are billed based on the duration of usage, such as per second,
 hour, or day.
 Per request:   Some resources, particularly in serverless or event-driven architectures,
 are billed based on the number of requests or invocations. Minimize unnecessary
 requests and optimize the design of applications to reduce the number of billable
 requests.
 Data transfer increments:   Data transfer costs are measured in increments, such as
 gigabytes (GB) or terabytes (TB).
 Storage increments:   Storage costs are often measured in increments, such as GB or
 TB.
 Mapping usage to billing increments is an exercise to identify where resource
 consumption doesn't align with the billing increments. This mapping involves analyzing
 resource usage against billing increments in each billing factor to spot inefficiencies. At
 this step, you're only identifying areas where usage and billing increment aren't aligned.
 Later, you implement the changes. Consider the following guidance when mapping
 usage to billing increments:
 Create an inventory of resources . List the resources in the workload, such as
 compute, storage, and networking.
 Understand usage patterns . Use monitoring tools or past-usage data to identify the
 resource consumption patterns for the workload. Note periods of high and low
 usage.
 Use pricing calculators . Input the information that you gather into an online pricing
 calculator to get a detailed breakdown of costs, segmented by billing factors and
 increments.
 Analyze billing increments . If the calculator provides billing granularity for each
 component, align your actual or expected usage with the billing increments
 (hourly, daily, or per request).
 Simulate scenarios . Use the pricing calculator to simulate usage scenarios in order
 to understand how resource usage affects costs.
 Map usage to billing increments
 Consider building a proof of concept (POC)
A proof of concept is a concrete way to validate your understanding of billing factors
 and billing increments. A POC helps you see the effects of design decisions on cost. It
 can help you refine your workload design to align with billing increments. A POC is
 important for leading cost drivers, such as the application platform and resources that
 scale.
 If you're unsure about your billing knowledge or want to gain more confidence in
 understanding cost implications, a POC can provide a hands-on experience. You can
 validate your assumptions and test various scenarios to ensure that you have a clear
 understanding of the billing aspects. Consider the following guidance when you build a
 POC for cost optimization:
 Define POC scope:   Clearly define the scope of the POC, including the specific workload
 or application that you want to optimize for cost and the resources involved. Include
 factors such as usage time, usage patterns, per instance charges, data transfer, storage,
 compute, and any other cost-driving components. Consider billing increments when you
 delineate the scope to ensure that cost factors are thoroughly addressed.
 Emulate production:   Design the POC to emulate the production environment, ensuring
 realistic cost estimations. You should evaluate cost drivers, such as the effect of
 scalability, operational decisions (stopping and starting resources), and storage costs.
 Align the POC design with billing threshold knowledge to ensure that the simulated
 environment accurately reflects potential cost scenarios.
 Limit POC duration:   Limit the lifespan of the POC, so you can gather conclusive
 evidence, but you don't incur unnecessary costs. Extend the POC slightly beyond a
 billing threshold to guarantee a comprehensive understanding of costs. For instance, if a
 resource is billed hourly, the POC might run for just over an hour or however long it
 takes to capture how costs accrue at the threshold. After you have the corroborating
 evidence, you can confidently make decisions based on your findings. When the POC
 provides a clear picture of billing implications, use the findings to make informed
 financial decisions for the actual environment.
 Aligning usage to maximize resource value involves implementing the changes
 identified in the mapping exercise to realign resource usage with billing increments. This
 step is about making adjustments to how resources are consumed. There are two
 primary options for aligning usage to billing increments:
 Modify the service.   Modifying the services means using different configurations, service
 tiers, or services to align the workload to billing thresholds. For example, your workload
 Align usage to maximize resource value
might move 5 TB of data daily, but you’re charged in 4-TB increments. You can find a
 different service tier or configuration, so you can transfer the data at a cheaper or faster
 rate.
 Modify usage.   Modifying usage is about redesigning the usage pattern workload to
 align with a billing increment. For example, you can compress the 5-TB data to 4 TB
 before transferring. You can also extend the usage to the billing increment. For example,
 if you need to transfer 2 TB of data each day, you can modify the schedule to transfer 4
 TBs of data every other day.
 If neither option is feasible, you need to accept the extra cost. Rework the budgets as
 needed if the extra cost isn’t included in the budget.
 Risk : Cost optimization decisions shouldn't compromise security requirements
 or compliance regulations. If you opt for cheaper solutions without adequate
 security measures, you can expose the workload to potential vulnerabilities.
 Determining billing factors and increments : Azure has product pricing details for every
 Azure product   . Search for the products in your workload and catalog the different
 billing factors and increments for each billing factor. You can also use the   Azure pricing
 calculator   to estimate the cost of different increments.
 Mapping usage to billing increments : You can use your   Azure bill   to analyze resource
 usage patterns and identify areas of high consumption. You can   view and download
 your Azure invoice . These features help you understand how resources are utilized, so
 you can make informed decisions about optimizing their usage and minimizing
 unnecessary costs.
 You can get a quick overview of your   invoiced usage and charges   on the Subscriptions
 page in the Azure portal. It's important to   understand the terms in your Azure usage
 and charges file .
 Aligning usage to maximize value :   Microsoft Cost Management and Billing   and Azure
 Advisor provide optimization recommendations that are based on usage and cost data.
 These recommendations help you identify opportunities for cost savings. With this data,
 you can determine if resources are over-provisioned or underutilized, and right-size
 them to match the workload requirements. Right-sizing resources can help align to
 billing increments.
 Azure facilitation
Product SKUs represent the service tiers in Azure products. Azure offers various SKUs
 within each service. Switching SKUs can help you align billing increments with usage
 patterns. You can use the   Azure product pricing pages   to compare the different tiers
 for each product.
 With Azure, you can set up cost alerts and budgets.   Cost alerts   notify you when
 consumption reaches predefined thresholds, allowing you to proactively monitor
 spending.   Budgets   help you set limits and track the burn rate of your resources, which
 helps ensure cost control.
 Recommendations for collecting and reviewing cost data
 Recommendations for optimizing data costs
 Refer to the complete set of recommendations.
 Next steps
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for optimizing
 component costs
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:07   Optimize component costs. Regularly remove or optimize legacy, unneeded, and
 underutilized workload components, including application features, platform
 features, and resources.
 This guide describes the recommendations for optimizing workload component costs.
 Optimizing component costs refers to the process of evaluating and improving the cost-
 efficiency of individual elements within a workload. It emphasizes the continuous review
 and potential removal or improvement of outdated, unnecessary, or rarely used
 components, such as application features, platform features, and resources. It also
 covers cost optimization of disaster recovery environments and how to avoid
 introducing unoptimized components. The guidance in this article applies to existing
 workloads that aren't in the design phase. Neglecting regular component optimization
 can lead to inflated costs, resource waste, and inefficient workloads that drain both time
 and money.
 Definitions
 Term   Definition
 Application
 feature
 A distinct capability within the application software that enables users to perform
 specific tasks or access specific information.
 Platform
 feature
 A specific functionality or capability provided by a platform. It can vary depending
 on the platform, but generally, platform features are designed to enhance the
 user experience, improve productivity, or enable specific tasks or actions.
 Resource   A single entity or component that you can create, configure, and utilize within a
 cloud service provider.
 Optimizing workload components is about refining the various elements of a workload,
 including application features, platform capabilities, and resource. The goal is to ensure
 the workload uses all components efficiently and cost-effectively. Strategies include
 removing, modifying, and avoiding components that cause you to spend more than you
 Key design strategies
need. The component cost optimization process ensures you allocate resources to
 features and components that deliver the most value, avoiding unnecessary expenses.
 Optimizing application features is the process of either removing, reinvesting, or
 monetizing application features based on value. It ensures you allocate resources to
 application features that provide the most value to customers. Optimizing application
 features helps avoid investing in features that contribute to technical debt or don't yield
 enough return on investment.
 To determine the value of a feature, consider its effects on the overall application and
 the value it provides to the customers. Some factors to consider include:
 Customer needs : Assess how well the feature meets the needs and expectations of
 customers. Customer feedback, surveys, and usage data can be valuable in
 understanding the perceived value.
 Business goals : Evaluate how the feature aligns with the strategic objectives of the
 business. Consider how features support revenue generation, customer
 satisfaction, or competitive advantage.
 Effect on user experience : Determine the effect the feature has on enhancing the
 user experience and improving usability or productivity.
 Differentiation : Assess whether the feature provides a unique selling point or
 competitive advantage compared to other applications in the market.
 It's essential that you understand the cost associated with each feature for effective
 resource allocation and optimization. Consider various aspects when evaluating costs,
 such as:
 Development effort : Assess the time, resources, and expertise required to develop
 and maintain the feature or surrounding features. Underutilized features often
 become a key source of technical debt.
 Maintenance and support : Consider the ongoing costs associated with maintaining
 and supporting the feature, including bug fixes, security updates, and
 troubleshooting.
 Optimize application features
 Evaluate application feature value
 Evaluate application feature cost
Infrastructure and resource utilization : Evaluate the effect of the feature on
 infrastructure requirements, including server resources, storage, and bandwidth.
 Integration complexity : Assess the complexity and cost of integrating the feature
 with other systems or third-party services.
 Performance considerations : Evaluate the effect of the feature on the application's
 performance, including scalability, response time, and resource usage.
 Review the value of application features with stakeholders by engaging key personnel,
 such as product managers, software developers, and business analysts, to assess the
 value of specific features on business objectives. This collaboration is essential for cost
 optimization as it provides insights into maintenance efforts and identifies features that
 might hinder productivity or detract from developing new, valuable features. Your
 development team can give you important information about how much work it takes
 to maintain certain features. Encourage them to speak up about features that might be
 more trouble than they're worth, especially if these features distract the team from
 creating new ones.
 Based on your analysis and evaluation, determine the future of the application features.
 Remove, reinvest, or monetize any application feature that doesn't provide a return on
 investment:
 Removal : Consider the planned end of life of an application feature based on data.
 Reasons for feature removal might include low customer demand, high
 maintenance costs, complexity, or redundancy that’s not worth the effort to fix.
 Create a plan for the removal, which might involve refactoring the code, updating
 dependencies, or reorganizing the UI.
 Risk : You can inadvertently remove features that are critical for certain
 users or scenarios and might negatively affect performance, operations, and
 security in your application.
 Reinvest : Some application features might not add enough value in their current
 state but could add value if you reinvest in them. Reinvestment means reworking
 or promoting the application feature. Prioritize the identified improvements based
 on their value and feasibility. Determine the roadmap and timeline for
 Review application feature value with stakeholders
 Determine the future of the feature
implementing the changes. Consider factors such as development resources,
 dependencies, and the potential effect on the application.
 Monetize : Turn application features into a revenue-generating opportunity via
 monetization. Sometimes features provide value to users but aren’t worth the
 current investment. Explore opportunities to monetize these features, such as
 offering them as separate paid add-ons or licensing them to other companies.
 Optimizing workload resources involves removing any resources that unused and
 optimizing any underutilized resources that the workload needs. This effort can save
 money, avoid waste, and ensure that the workload only uses the resources that add
 value.
 Remove unused workload resources.   Unused resources are deployed services your
 workload or operations processes don't use. These resources might be long-term idled,
 orphaned, or forgotten. They provide no return on investment, and you should remove
 them. Common causes of unused resources include:
 Alerts.
 Demo builds.
 Environment decommissioning.
 Feature decommissioning.
 IP addresses.
 Network firewalls.
 Proof of concept.
 Snapshots.
 Storage accounts.
 Temporary testing environments.
 Temporary triage environments.
 To remove unused resources in a workload, consider these steps:
 1.   Take an inventory : Conduct a thorough inventory of all resources within the
 workload across environments.
 2.   Find orphaned resources : Resources can become orphaned when they're no longer
 needed or when their parent resources are removed. For example, you might
 remove a virtual machine, but its associated storage account isn't removed. Review
 your workload to identify unneeded or orphaned resources.
 Optimize workload resources
3.   Remove idle components : There’s typically a cost associated with a deployed
 resource. Even if the resource allows you to stop or reallocate, you might continue
 to pay for the resource. Consider removing idle resources. If you need the data,
 back it up first and then remove the resource. You’re better off redeploying the
 resource and restoring the data than allowing the resource to remain idle.
 Optimize underutilized resources.   Underutilized resources represent wasted
 expenditure as you pay for resource capacity that isn't fully utilized. Identify and
 optimize these resources to reduce costs and allocate resources more effectively. To
 evaluate and optimize the cost of underutilized resources, follow these steps:
 1.   Monitor resources : Use tools to monitor how much CPU, memory, and storage you
 actually use. Choose the best plan that matches your needs based on this
 information.
 2.   Analyze utilization : Look at the data to find out which resources you don't use. Pay
 attention to the resources that have low usage over time or large differences in
 usage between busy and slow times.
 3.   Right-sizing : Check if there are too many resources allocated to features that aren't
 in use. If so, adjust their size to better match what you actually need.
 4.   Automatic scaling : Use automatic scaling to adjust the resources you use based on
 how busy you are. Make sure that you set a maximum scaling limit to avoid
 sudden spikes that can be costly and unnecessary.
 After you make these adjustments, test to make sure everything still works as it should.
 Continuously monitor resource utilization and adjust resource allocation as workload
 demands change over time. Regularly review and optimize resource utilization to
 maintain cost efficiency and performance optimization.
 Optimize disaster recovery resources.   Optimizing disaster recovery environments is
 about ensuring the resources allocated for disaster recovery are used efficiently. A warm
 (active-passive) disaster recovery strategy is a common source of underutilization. In a
 warm disaster recovery strategy, one environment receives all the load while the other
 environment is idle until there's a disaster scenario. To optimize a disaster recovery
 environment, consider how a hot (active-active), cold (active-off), or active-redeploy
 approach can help avoid underutilized resources. Here's an overview of these three
 disaster recovery approaches:
 Hot plans : Both the primary and secondary environments serve traffic concurrently.
 Your workload can balance loads between these environments and respond to
 demands in real-time. Distributing the load between two active environments,
allows you to use cheaper resources, reduce single-point bottlenecks, and utilize
 capacities to the fullest. It can lead to reduced costs in terms of resource wastage
 or idling. A hot approach might demand more investment in synchronization and
 maintaining parity between the two environments.
 Cold plans : A cold disaster recovery model involves a standby environment that
 remains dormant until a disaster triggers the need for failover. Since the standby
 environment isn't actively running, costs related to compute, storage, and network
 operations are minimized. Your expenses revolve around storing backups, virtual
 machine (VM) images, or templates. Failover in the cold model can take longer
 because resources need to be booted up and data might need to be restored.
 Ensure that the recovery time aligns with your business's recovery time objectives
 (RTO) before committing to this approach.
 Active-redeploy : This strategy uses infrastructure as code. When a failover event
 occurs, you deploy the secondary environment, using predefined templates and
 scripts. With no predeployed compute resources in the disaster recovery
 environment, you save on the costs associated with maintaining idle resources. You
 only incur costs during the actual deployment in a failover scenario. Like the cold
 approach, this model might introduce longer recovery times, especially if the
 infrastructure's complexity is high. You should test and measure the recovery time
 to ensure it meets your recovery time objective.
 Optimizing platform features involves eliminating or updating platform features, such as
 performance tiers and configuration settings, to optimize costs. It helps align spending
 with the requirements of the workload and avoids unnecessary expenses on unneeded
 features. Here are some tips to optimize the cost of platform features:
 Know the capabilities of the things you purchase : Before you can optimize, you need
 a clear inventory of the services and their features across your cloud platforms.
 Understand the features and functionalities of the platforms or services in your
 workload. Be aware of the specific tier you chose and the features each tier offers.
 For example, if you don't require autoscaling or advanced networking, a lower-tier
 plan might suffice.
 Disable unused features : Identify and disable platform features that cost money.
 You might have unneeded storage snapshots, unused disks, redundant security
 features, or underutilized networking capabilities.
 Optimize platform features
Use the right versions : Newer versions of a service can provide similar performance
 for the same price. For example, a virtual machine with newer hardware can often
 provide the same performance for less money.
 Use the right configurations : You might be paying for more availability or
 performance than you need. Eliminate availability or performance guarantees that
 the workload doesn’t need.
 Eliminate unneeded automation : Evaluate your automation processes and eliminate
 any unused automation that might incur extra costs.
 Eliminate tool redundancy : Get rid of tools that you don't need or tools that
 provide the same function. Evaluate potential redundancy in the tools you use for
 building software, writing code, security, and monitoring. For example, if you use
 GitHub Actions to build your software, you don't need to buy another tool that
 builds software. Before you buy features or tools, check if there's already a tool in
 your workload that can do the job. Eliminate tool redundancy to avoid wasted
 money and make the most of what you already have.
 Preventing unoptimized components is about proactively ensuring components are
 essential and optimized before adding or modifying. The best way to get rid of waste is
 to avoid it in the first place. Use strategies that prevent unnecessary expenses by
 addressing inefficiencies at the root, ensuring a workload runs cost-effectively from the
 outset. To help prevent waste, consider these strategies:
 Find the root cause before changing solutions : Before you fix a problem, make sure
 you know what's actually causing it. For example, if your website is slow, don't
 immediately switch to a new system. First, figure out why it's slow. You might find
 out that the real issue is something else, like bad database queries. Fix the real
 problem to save time and money.
 Apply metadata : Apply metadata to organize and track resources. You can use
 metadata to categorize and group resources, making it easier to track, delete, and
 avoid orphaned resources. Create a consistent metadata strategy across resources.
 Consider adding owners, the anticipated resource duration (for example,   sunset-
 30d   ), or other tags.
 Document nonstandard changes : Document any changes made to your
 infrastructure or configurations performed outside the normal control process of
 your workload to cut unexpected costs. For example, you might increase a
 Prevent unoptimized components
resource’s scaling (up or out) capacities to meet a short-term demand or triage an
 issue but forget to scale it back down. Make a list of nonstandard changes and use
 it as a reminder to revert the changes when they're no longer necessary.
 Keep things simple : Simplify your infrastructure and minimize complexity to help
 reduce costs. Use only the necessary resources and services that meet your
 requirements.
 Optimizing application features : You can use   Azure Monitor   and   Application Insights   to
 monitor the usage of your application and identify areas that are or aren't used. Based
 on the insights gathered, you can make informed decisions to remove or optimize
 unused or underutilized features.
 Optimizing workload resources and platform features : Azure Advisor provides   cost
 recommendations   provides recommendations to identify and eliminate unused
 resources. You can use Advisor to analyze your resource usage and receive suggestions
 about resources to remove or scale down. The   Cost Optimization workbook   in Azure
 Advisor serves as a centralized hub for some of the most commonly used tools that can
 help you drive utilization and efficiency goals. It offers a range of recommendations,
 including Azure Advisor cost recommendations. It also helps identify idle resources and
 manage of improperly deallocated virtual machines.
 Azure Monitor supports   workbooks . With Azure Monitor workbooks, you can find or
 create a workbook that finds and reports orphaned resources across a defined scope.
 You can use   Azure Automation   to shut down virtual machines during periods of
 inactivity. Resource shutdowns help reduce costs by minimizing the use of idle
 resources.
 You can use the   autoscale feature   in Azure to automatically scale your application based
 on predefined conditions, so you don’t have to overprovision capacity. Automatic
 scaling can help you allocate resources efficiently and cost-effectively.
 From a design perspective,   Azure load balancers   can distribute loads across availability
 zones and regions. These load balancers can help eliminate idle resources, for example,
 in disaster recovery approaches.
 Recommendations for continuous performance optimization
 Recommendations for defining reliability targets
 Azure facilitation
 Related links
Recommendations for highly available multi-region design
 Recommendations for optimizing scaling and partitioning
 Recommendations for setting spending guardrails
 Refer to the complete set of recommendations.
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for optimizing
 environment costs
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:08   Optimize environment costs. Align spending to prioritize preproduction,
 production, operations, and disaster recovery environments. For each environment,
 consider the required availability, licensing, operating hours and conditions, and
 security. Nonproduction environments should emulate the production
 environment. Implement strategic tradeoffs into nonproduction environments.
 This guide describes the recommendations for cost optimizing workload environments.
 Each environment should be tailored for its specific purpose and optimized for cost
 effectiveness. It's important to make strategic tradeoffs and allocate resources where
 they matter the most, without compromising on critical components. By treating
 environments differently and optimizing them accordingly, you can achieve a balance
 between cost optimization and meeting the required objectives.
 Definitions
 Term   Definition
 Recovery point
 objective (RPO)
 The maximum acceptable duration of data loss during an incident.
 Recovery time
 objective (RTO)
 The maximum acceptable time that an application can be unavailable after an
 incident.
 Service-level
 agreement (SLA)
 A contractual agreement between the service provider and the service
 customer. The agreement defines the service-level objectives (SLOs). Failure to
 meet the agreement might have financial consequences for the service
 provider.
 The goal of optimizing environment costs is to find the right balance of value, cost, and
 risk for each environment, including production, preproduction, and disaster recovery
 (DR) environments. Customize each environment for its particular use to save money
 and efficiently use resources. Determine the benefits of each environment, like efficiency
 or customer satisfaction. You want to evaluate the return on investment (ROI) for the
 Key design strategies
environment, even if it doesn't make a direct profit. Spend more money on high-risk
 environments to reduce issues and save money on low-risk environments. Aim to
 balance value, cost, and risk in each environment.
 Assessing the value of each environment means understanding its broader effect on
 business, gauging user satisfaction, and determining how it aligns with overarching
 organizational goals. This assessment helps you make informed decisions about
 resource allocation and align cost with environmental priorities. The essence of value
 extends beyond how much revenue an environment generates. When evaluating an
 environment's value, you need to prioritize spending in a manner that resonates with
 the goals of the workload. To assess the value of each environment, consider the
 following factors:
 Consider the user : Consider who uses each environment and what they need from
 it. For example, customers use the production environment, which must be reliable
 and meet specific SLAs for performance and uptime.
 On the other hand, the development environment is mainly for the workload team,
 such as developers and testers. This environment doesn't have to meet customer-
 facing SLAs, but it should have the necessary tools and resources for the team to
 work effectively.
 When you understand the unique needs of users in each environment, you can
 better allocate resources and avoid extra costs. This avoidance helps ensure each
 environment is functional and cost effective.
 Align with organizational measures of value : Align your cost-cutting efforts with
 your organization's priorities, like profit or employee satisfaction. For each
 environment, understand how success is defined, so you can keep your actions on
 target. For example, if your organization focuses on profit maximization or
 employee satisfaction, align your spending decisions with those metrics.
 Determining environment costs is about knowing the costs of infrastructure, services,
 licenses, and operational expenses in each workload environment. Cost management
 tools are key to gaining insights into spending patterns and trends across environments.
 To determine environment costs, consider these strategies:
 Assess environment value
 Determine environment costs
Identify cost drivers : Identify the key factors that drive costs in each environment.
 These factors can include resource utilization, storage usage, data retention, data
 transfer, and specific services.
 Evaluate risks : Assess the risks that are associated with spending decisions and
 their potential effect on the environment and business operations. Consider factors
 such as data security, compliance, performance, audits, and SLA requirements.
 Monitor and adjust your spending : Continuously monitor and analyze spending
 patterns, value delivery, and risk factors. Regularly review and adjust your spending
 optimization strategies as the needs of the environment and business evolve.
 Optimizing costs in the production environment involves implementing strategies to
 reduce unnecessary expenses and improve operational efficiencies. Focus on
 differentiating production deployments and meeting the needs of users. Here are
 recommendations for optimizing the production environment:
 Differentiate regions : Spend less on regions that serve fewer customers. For
 example, you should invest more in a region that serves 90 percent of your users
 than in a region that serves 10 percent of your users. Adjust your deployment
 strategy to meet the requirements of each region and user segment.
 Differentiate scaling : Implement horizontal and vertical scaling strategies. Scale
 resources efficiently to meet demand without over-provisioning.
 Differentiate infrastructure : Choose cost-effective hardware and infrastructure
 solutions that meet the required performance and scalability. Consider factors such
 as performance, cost, reliability, and scalability.
 Tune tenant models : Customize the environment based on the tenant model. For
 example, spend more on services and features for paid tenants and spend less for
 nonpaying tenants.
 A DR environment refers to infrastructure and processes that a workload uses to recover
 after a disruptive event. Disruptive events include natural disasters, cyber attacks, and
 hardware failures. Balance the cost of maintaining a DR environment and the potential
 affects of a disruptive event. Consider the following strategies:
 Optimize the production environment
 Optimize the DR environment
Evaluate the criticality of systems and data : Assess the importance of systems and
 data to determine the required level of protection and resources for each
 component.
 Determine RTOs and RPOs : To help determine the design of the DR environment,
 define the acceptable downtime and data loss limits for each system or
 application.
 Optimize a cold DR environment : A cold DR environment has little or no
 infrastructure or running services. You can use infrastructure as code (IaC) to
 quickly deploy infrastructure during a disruptive event. Your backup and storage
 policies need to meet the RPOs and RTOs of the environment. Ensure that the
 amount and frequency of data backups isn't more robust than needed.
 Tradeoff : A cold DR environment is a cost-effective option, but you might
 have long recovery times.
 Optimize a hot DR environment : All infrastructure and services run in a hot DR
 environment. The data mirrors the primary site in real time. It provides near-
 instantaneous failover and minimal data loss if there's a disaster. Consider an
 active-active deployment to optimize costs.
 Optimize a warm DR environment : A warm DR approach is a middle ground
 between a cold DR environment and a hot DR environment. A warm environment
 is partially active and periodically syncs with the primary site. It offers a balance
 between cost and recovery time. However, it’s the least cost-optimized approach.
 Consider a cold or hot approach to optimize costs.
 Optimizing preproduction environments involves strategically managing resources
 within development, testing, and staging areas to closely simulate production while
 reducing unnecessary costs. Preproduction environments don't require the full scale and
 availability of production environments. The most opportunities lie in tailoring these
 environments to specific testing and development needs without duplicating production
 exactly. Areas of cost reduction include using lower-cost resources, turning off
 unneeded services, and applying discounts offered for preproduction usage. Consider
 the following strategies to optimize preproduction environments:
 Optimize preproduction environments
 Evaluate preproduction environments
Insufficient or improper allocation of preproduction environments might lead to over-
 provisioning or under-provisioning of resources. To evaluate your preproduction
 environments for your workload, consider the following guidance:
 Understand the environment types : Identify the types of preproduction
 environments, such as development, testing, and staging, that you need for your
 workload. Each environment should have a defined role and specific function to
 ensure efficient resource allocation.
 Align with users' requirements : Before you set up preproduction environments,
 understand the requirements and expectations of your users. Tailor the features
 and specifications based on their needs to avoid unnecessary expenses of features
 or resources.
 Consolidate the environment : Determine if you can combine environments without
 compromising their functionality. Combine environments that have functions that
 don’t overlap. For instance, you can merge a user acceptance environment with a
 quality assurance environment. The functions are distinct, and one environment is
 usually idle when the other is in use.
 Risk : Be cautious when you combine environments to ensure that you
 don't introduce conflicts or compromise the testing or development processes.
 The following table provides examples of common preproduction environments.
 Preproduction
 environment example
 Description
 Development
 environment
 Developers use this environment to write and test code. It provides a
 sandbox space, so developers can experiment, build, and integrate
 code changes.
 Quality assurance
 environment
 This environment is dedicated to quality assurance activities. It for
 testing to identify and fix bugs or issues before deploying to the
 production environment.
 Security environment   This environment is for security testing. It's for ensuring an application
 is secure against threats and vulnerabilities.
 User acceptance testing
 environment
 In this environment, end users and stakeholders test an application to
 validate its functionality and ensure that it meets requirements and
 expectations.
 Staging environment   This environment closely resembles the production environment. It's
 for final testing and validation before deploying to production.
Applying governance is about limiting deployment options in preproduction
 environments to control expenses and mitigate risks. In preproduction, you have
 flexibility to tailor configurations and deploy resources. The more the preproduction
 environment deviates from the production environment, the greater the potential risk.
 Use governance to constrain preproduction environments. Consider the following
 guidelines:
 Limit performance tiers : Evaluate the performance requirements of your
 preproduction environments. Choose performance tiers that balance cost and
 performance. A service often has different performance tiers, and some of these
 tiers are more suitable for testing. Some services have tiers that offer production-
 like features but don't come with an SLA. These services reduce costs but still
 provide the necessary functionality for testing and development.
 Understand preproduction SKUs : Some SKUs are designed for development
 environments. To optimize costs, evaluate services and tiers. Opt for low-
 performance tiers if the workload doesn't require high performance.
 Control the number of instances and CPUs : Determine the optimal number of
 instances and CPU resources that your preproduction environment needs based on
 workload demands. Avoid over-provisioning resources to minimize costs.
 Limit retention and logging : Define retention policies for logs and data in
 preproduction environments. Consider the necessary duration for retaining logs
 and data based on compliance requirements and cost considerations. Avoid
 excessive logging and retention to reduce storage costs.
 Use a consistent CPU architecture : Use the same CPU architecture in preproduction
 and production. For example, x86 applications don't run natively on Azure
 Resource Manager, and vice versa. Use the same CPU architecture as your
 production environment to ensure compatibility and minimize potential issues.
 Use the same operating system : Avoid changing the operating system (for example
 from Windows to Linux) or kernel in preproduction environments. Software built
 for Windows often doesn't run natively on Linux without a compatibility layer, and
 vice versa. The file systems and directory structures are different, which can cause
 application patching issues. Consistent environments help reduce the risk of
 compatibility issues and ensure smooth deployments.
 Constrain scaling : To optimize cost, you can constrain automation to mitigate
 runaway automation. For example, set a maximum scaling limit at three in the
 Apply governance
development environment, and set it at 10 in the production environment.
 Constrain scaling to help control the resource usage and automation cost.
 Turn off unneeded resources : Turn off resources when they aren't actively used, such
 as during off hours and weekends. You can use automation tools or scripts to
 schedule the shutdown and startup of resources. Some vendors provide APIs that
 you can use to programmatically stop and start the resources. Consider using IaC
 to create ephemeral environments that you can remove when you no longer need
 them.
 It's often unnecessary and expensive for preproduction environments to mirror the
 production environment exactly. The goal is to ensure each preproduction environment
 is appropriately different from production to avoid unnecessary costs. However, when
 preproduction and production are different, there's a risk of deploying a bug into
 production. The more different these environments are, the more risk there is. Tailoring
 the preproduction environment to meet your needs can help you manage risks while
 optimizing cost. To balance the similarity with production, consider the following
 recommendations:
 Avoid exact replicas : Avoid making the preproduction environment an exact copy
 of production. It can unnecessarily increase costs. Create a preproduction
 environment that's cost-effective but enable you to uncover and address potential
 risks before deployment.
 Avoid extreme deviations : Avoid excessive deviation from production, like the use
 of different services. Different services might not accurately simulate real-world
 risks. Determine a risk threshold, and don't cross the threshold solely to save
 money.
 Shorten runtimes : Consider shortening the runtimes of processes in the
 preproduction stage to save money. Be cautious of new vulnerabilities that might
 arise, such as undetected memory leaks.
 Review licenses : Review the licensing plans for your security tools. If the number of
 nodes vary significantly between your production and preproduction setups,
 reassess your needs to fine-tune costs without compromising security.
 Balance similarity with production
 Optimize development environments
Development environments are designed for development, testing, and debugging
 purposes. They have shorter lifecycles and are often created as needed and exist for a
 short time. Development environments typically have lower requirements for reliability,
 capacity, and security compared to other preproduction and production environments.
 They might have fewer capabilities and can accept lower resource utilization. To
 optimize your development environment:
 Evaluate tooling : Regularly assess the cost-effectiveness of your current tooling
 setup, including integrated development environments (IDEs), licenses, and related
 tools. Consider free or open-source alternatives that offer similar functionality
 without compromising quality. Continuously reevaluate the necessity and
 efficiency of these tools as the development landscape evolves.
 Consider hardware : Evaluate the cost and performance of your current hardware
 setups. Investing in better and more efficient hardware can enhance productivity
 and reduce long-term costs. Instead of frequent hardware replacements, consider
 upgrading existing systems to prolong their lifespan and improve performance.
 Optimize the number of environments : Analyze the advantages and disadvantages
 of individualized development environments versus a shared environment.
 Individual environments can mimic production setups, prevent interference among
 developers, and offer customized setups. However, scaling becomes more costly as
 the number of developers increases. Shared environments can save costs, but
 reliability concerns might arise if issues affect the entire development team
 simultaneously. Find the right balance based on cost, risk mitigation, efficiency,
 and developer satisfaction.
 Regularly clean up : Routinely clean up and optimize your development
 environment to avoid the accumulation of orphaned resources, unused data, and
 proof-of-concept experiments. Implement clean-up processes or automated tools
 to identify and remove unused resources. Keep only essential and active
 components. Regular clean-up helps reduce storage costs and ensures efficient
 resource utilization.
 Implement sampled scaling : Instead of scaling all components to their maximum
 capacity, consider a sampled approach in which you selectively scale vital
 components. This approach can be cost-effective while minimizing risks. Evaluate
 the risk-to-benefit ratio of not scaling certain elements and consider the potential
 effect on the environment.
 Optimize data management : Development environments might have low needs for
 data retention and backup frequency.
You can optimize costs in a preproduction environment by using endpoint emulation or
 mock endpoints, particularly for expensive resources like GPUs. Identify components or
 services in your preproduction environment that are the most expensive or resource-
 intensive. Use mock endpoints to simulate the responses of these costly components
 without invoking them. To simulate API responses, you can use tools like WireMock,
 Postman's mock server, or custom implementations.
 Emulation and mock endpoints help save costs, but you must ensure that they represent
 the production environment to a sufficient degree for testing. Strike a balance between
 accuracy and cost to help avoid future issues in production. For example, if GPUs are a
 major cost factor, consider GPU emulation for tasks that don't require real GPU
 processing power in preproduction stages. Emulation might not fully represent the
 performance or quirks of real GPUs, so use it when exact GPU behavior isn't critical for
 preproduction testing.
 Determining and optimizing environment costs:   Microsoft Cost Management   is a suite
 of tools that help organizations monitor, allocate, and optimize the cost of their
 Microsoft Cloud workloads. Cost Management is available to anyone with access to a
 billing or resource management scope.
 Azure Advisor   is a tool that provides cost optimization recommendations, including
 identifying areas of virtual machine usage that need optimization. Use Advisor to help
 you make informed decisions and optimize costs in your Azure environment. Azure
 provides cost management tools and features that help prioritize spending. You can use
 these tools to track and analyze costs across environments, set budgets, and receive
 cost optimization recommendations.
 Applying governance : With Azure Policy, you can limit resource types, SKUs, and
 instances by defining policy rules that enforce restrictions on the types of resources that
 you can deploy in your Azure environment. You can maintain control over the
 provisioned resources and ensure compliance with your organization's policies and best
 practices.
 To limit resource types by using Azure Policy, you can define policy rules that specify the
 allowed resource types. Apply those rules to the relevant Azure subscriptions or
 resource groups. Azure Policy prevents users from deploying resources that aren't
 allowed.
 Consider endpoint emulation
 Azure facilitation
Use Azure Resource Manager to define and manage resources in a declarative manner.
 You can tune resources that are allocated to each environment based on their specific
 requirements. Use templates and parameterize resource configurations to optimize
 costs.
 Optimizing preproduction environments:   Azure offers dev/test pricing options that
 provide discounted rates for nonproduction environments. You can allocate more
 resources and budget to critical production environments, which optimizes costs in
 nonproduction environments. You can also use the Azure licensing offer, Azure Hybrid
 Benefit.
 You can use   Azure API Management   for API mocking. API Management acts as a facade
 to back-end services, which allows API providers to abstract API implementations and
 evolve back-end architecture without affecting API consumers.
 Cloud Adoption Framework provides guidance to stress the importance of optimizing
 environment costs across the organization.
 For more information, see   Best practices for costing and sizing Azure resources .
 Refer to the complete set of recommendations.
 Organizational alignment
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for optimizing flow
 costs
 Article   •   12/20/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:09   Optimize flow costs. Align the cost of each flow with flow priority. When you
 prioritize flows, consider the features, functionality, and nonfunctional
 requirements of each flow. Optimizing flow spend often requires strategic
 compromises.
 This guide describes the recommendations for optimizing the cost of each of the flows
 in your workload. Cost-optimizing the flows in a workload involves strategically
 allocating and managing resources to minimize expenses while maintaining
 performance. This optimization is crucial because it ensures efficient utilization of
 invested resources, reduces unnecessary expenditures, and improves the overall return
 on investment for the infrastructure. If you don't cost-optimize the flows in a workload,
 you risk overspending on resources, which results in inflated operational costs and
 diminished profitability.
 Definitions
 Term   Definition
 Decouple   The strategy of removing a flow from a resource that contains multiple flows and
 placing it into a separate resource.
 Flow   In a workload, the sequence of actions that performs a specific function. A flow
 involves the movement of data and the running of processes between components
 of the workload.
 System
 flow
 The flow of information and processes within a system. The system automatically
 follows this flow to enable user flows or workload functionality.
 User flow   The paths or sequences of actions that users take within an application or system.
 ﾉ   Expand table
 ﾉ   Expand table
 Key design strategies
Invest more in high-priority flows than in lower-priority flows. Aligning flow priority and
 spending can involve decoupling flows that currently share the same resource. It can
 also involve combining flows that have similar requirements but are run on separate
 resources. For example, suppose you have a web application that includes multiple
 flows, like user registration, sign-in, and data processing. These flows run on a single
 server, even though they have different resource needs. To optimize both costs and
 performance, you might separate flows or combine flows:
 Separate flows . For example, you might decouple the user registration flow from
 the others and move it to a dedicated, lower-cost server. This flow is important but
 not resource-intensive, so it's a good candidate for a less expensive server.
 Combine flows . For example, you might combine the sign-in and data processing
 flows, which both have higher resource requirements, and run them together on a
 high-performance server. Combining these flows enables the server to efficiently
 handle the resource-intensive needs of both flows. It optimizes performance and
 costs.
 In a workload, there can be different types of flows or paths that you need to consider.
 This guide focuses on the following flow types:
 System flows . Optimizing system flows involves streamlining the communication
 and interaction between system components, minimizing bottlenecks, and
 ensuring efficient resource utilization.
 User flows . Optimizing user flows involves improving the user experience, reducing
 friction points, and ensuring smooth navigation and interaction within the
 application or system.
 A flow inventory is a comprehensive list and description of all the sequences of actions,
 data transitions, and system interactions within a workload. A flow inventory is the first
 step to ensuring investments align with the priority of flows. You should only optimize
 flows when you fully understand their purpose and dependencies. Here are steps for
 creating an inventory of workload flows:
 1.   Document flows . Start by documenting and listing all existing flows in your
 workload to get an understanding of the comprehensive state of the system.
 Include every sequence of actions, data transitions, and system interactions.
 Familiarize yourself with every component, like external services, databases,
 middleware, and third-party integrations. Additionally, track or estimate the
 volume of requests over time.
 Create an inventory of flows
2.   Visualize flows . To get a clearer perspective, represent your findings visually,
 possibly in flowcharts or diagrams. Visualizations help you see the
 interdependencies between components. Consider using a tool like Visio to help
 you with the visualizations.
 3.   Categorize flows . Bundle similar flows, taking into account attributes like their
 functionality (for example, authentication, data retrieval, and transaction
 processing), criticality to business, or the resources they use (CPU, memory, or
 bandwidth).
 Flow prioritization is the process of classifying flows based on their influence on
 business outcomes, implications on user experience, and the resources they consume.
 Critical flows often require higher levels of availability, faster recovery times, and better
 performance to meet workload objectives. By prioritizing flows, you can better align
 spending to flow priority. To prioritize flows, consider the following steps:
 Identify flow value . When you optimize workload flow costs, you need to identify
 the flow that provides the most value. You don't want to spend more than a flow is
 worth. Instead of simply cutting costs, consider shifting costs to prioritize the more
 valuable flows. For example, your checkout flow is critical for business, but the
 purchase history isn't. You should allocate more resources and budget to the
 checkout flow.
 Low-priority flows have lower expectations for availability, recovery, and
 performance. You can reduce costs by using cheaper configurations to reduce
 performance, availability, or business continuity spending.
 Consider flow metrics . If you're struggling to prioritize your flows, consider the
 availability and recovery goals that you assigned to them. Critical flows often have
 high availability requirements and service-level agreements (SLAs). Flows
 associated with a lower RPO and RTO are more important than flows that have a
 higher RPO and RTO.
 Sometimes your flows are already running on different resources. In these cases, you
 can more easily evaluate and optimize spending. Evaluate the components and
 processes involved in each independent flow to determine whether there are ways to
 optimize or simplify them. To optimize independent flows, you can follow these steps:
 Prioritize flows
 Optimize independent flows
Eliminate unnecessary components . Remove any extraneous elements that don't
 contribute to the flow's core functionality, thereby reducing complexity and cost.
 Redesign the flow . Consider redesigning the flow's architecture to enhance its
 efficiency. You might change the sequence of operations, reduce latency, or
 improve data transfer speeds, for example.
 Choose an appropriate performance tier . Different flows might have varying
 demands in terms of processing speed, memory, or other resource metrics. Make
 sure to choose a resource tier that aligns well with each flow's specific
 requirements.
 Adjust scaling settings . If a flow experiences variable demand, consider
 implementing autoscaling to dynamically adjust resources according to real-time
 needs, thus optimizing costs.
 Fine-tune configurations . Fine-tune other settings, like networking or data storage
 options, to better align with the flow's performance and budget requirements.
 Separating dissimilar flows onto different resources is a process of allocating distinct
 tasks with varying computational needs to dedicated resources. Dissimilar flows are
 flows that have different attributes. These attributes can include computational
 requirements, data dependencies, I/O operations, latency sensitivity, security needs, and
 compliance requirements. It's often more cost efficient to run different types of flows on
 separate resources. Doing so enables precise resource allocation to each flow, which
 reduces unnecessary expenditures and ensures maximum efficiency.
 Consider separating dissimilar flows that are currently combined. This separation boosts
 scalability, fault tolerance, and adaptability and also streamlines costs. By ensuring that
 each flow operates independently, you reduce interference risks and can allocate
 resources more cost-effectively based on each flow's priority. For example, assume that
 you colocate CRM (user flow) with a data engine (data flow). User traffic to the CRM
 system during office hours might slow down the data engine. When you decouple flows,
 the data engine can scale each component or service independently based on workload
 demand. This decoupling optimizes resource allocation and reduces costs.
 Combining similar flows onto a single resource is a process of consolidating tasks or
 processes with comparable attributes and using shared resources for them. This strategy
 Separate dissimilar flows
 Combine similar flows
eliminates redundancies and ensures more efficient use of resources, leading to
 significant cost savings. Similar types of flows share similar attributes. You might
 consider the same attributes that you look at when you separate dissimilar flows:
 computational requirements, data dependencies, I/O operations, latency sensitivity,
 security needs, and compliance requirements. Here are some examples where
 combining similar workload flows to use the same resource can lead to substantial
 savings:
 Web servers . Instead of dedicating separate web servers for each application,
 consider consolidating them, especially if their traffic isn't consistently high. A
 shared web server, paired with a reverse proxy, can effectively manage and route
 traffic to multiple applications.
 API gateways . Rather than maintaining individual API gateways for separate
 microservices or applications, you can use a centralized API gateway to streamline
 requests and direct them to the relevant service. Doing so makes management
 easier and also reduces costs.
 Log processing . Instead of having multiple applications or services that each
 operate their own log processing instances, consider directing them all to a shared
 log processing tool. This approach minimizes the number of active instances,
 which translates to direct cost savings.
 Authentication services . If multiple applications deploy their own distinct
 authentication mechanisms, redundancy is introduced. Integrating a single sign-on
 (SSO) solution or a communal authentication service reduces this duplication and
 optimizes resource usage, which reduces costs.
 Risk : Don't mistake coincidence with design. Two flows that look similar don't
 necessarily serve the same purpose. You need to understand the function and
 design of each flow before merging or changing them. Misinterpreting a flow by
 focusing solely on its appearance can lead to unintended consequences and disrupt
 the service or process that it supports. If multiple flows serve the same function and
 there are no discernible differences in their design or intent, consider consolidating
 them.
 The nature of flows and workloads can change over time, so you need to review flow
 spending to ensure that costs align with priorities. Evaluate the resource utilization of
 each flow by analyzing the compute, storage, and network usage associated with each
 flow. Identify any inefficiencies or areas where resources are underutilized. This analysis
 Continuously monitor flows
helps you pinpoint opportunities for cost optimization. Here are some considerations to
 take into account when you review flow utilization:
 Analyze usage patterns . Analyze the usage patterns of the flows. Some flows might
 be more active during certain times of the day or month, while others might have a
 consistent load. By understanding these patterns, you can predict resource needs
 and adjust allocation to avoid bottlenecks and overprovisioning.
 Monitor relevant metrics . Determine the metrics that can help you assess the
 efficiency and cost-effectiveness of each flow. Consider CPU utilization, data
 transfer costs, transaction costs, and storage footprint. Use monitoring tools to
 gather detailed metrics about resource usage and performance.
 Consider ongoing maintenance . Consider the cost of maintenance, especially when
 you use infrastructure-as-a-service solutions like virtual machines. You need to
 account for activities like patching, upgrades, backups, monitoring, and security.
 During your analysis, identify any inefficiencies or areas where resources aren't utilized
 effectively. Consider idle compute instances, unused data, and low network bandwidth.
 These inefficiencies can indicate opportunities for cost optimization.
 Prioritizing, optimizing, and monitoring flows:   The   User Flow tool   in Application
 Insights provides a visual representation of user navigation across your site’s pages and
 features. This tool aids in identifying areas where users frequently leave, repeat actions,
 or follow specific paths. By comparing actual user behavior with your anticipated
 outcomes and objectives, you can identify critical flows. It also allows you to optimize
 potential issues such as high churn rates, repetitive actions, or design flaws. The tool
 also allows for custom property filtering through dimensions, offering a more tailored
 analysis.
 Azure Monitor   helps you gain insights into the performance and health of your
 applications. It provides monitoring and diagnostics capabilities. These capabilities
 enable you to identify performance bottlenecks, optimize resource utilization, and
 detect and troubleshoot issues that might affect costs.
 Log Analytics   is a tool that enables you to collect, analyze, and visualize log data from
 various sources. By using Log Analytics, you can gain insights into your application and
 infrastructure logs, identify trends, and optimize costs by managing usage and data
 retention. Consider colocating logs and using dedicated solutions instead of shared
 ones to better manage costs.
 Azure facilitation
User Flow tool
 Azure Monitor
 Refer to the complete set of recommendations.
 Related links
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for optimizing data
 costs
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:10   Optimize data costs. Data spending with data priority. Data optimization should
 include improvements to data management (tiering and retention), volume,
 replication, backups, file formats, and storage solutions.
 This guide describes the recommendations for optimizing data costs for a workload.
 Optimizing data costs involves minimizing the expenses related to the storage and
 management of data according to its significance and access frequency. Appropriate
 data management can significantly reduce overhead costs and align spending with data
 utility. Neglecting to optimize data costs can lead to inflated expenses, inefficient
 resource allocation, and financial waste due to misaligned storage solutions and
 unnecessary data retention.
 Definitions
 Term   Definition
 Data lifecycle
 management
 The process of managing data throughout its entire lifecycle, from creation to
 deletion. This process involves organizing, storing, protecting, and archiving
 data based on its value and usage patterns.
 Data redundancy   The practice of storing duplicate copies of data across multiple storage
 systems or locations. The purpose of data redundancy is to improve data
 availability and fault tolerance.
 Data tiering   A storage strategy that involves categorizing data based on its access
 frequency and storing it on storage tiers accordingly.
 Retention policy   The duration for which data should be retained before it can be deleted. It
 specifies the time period during which data must be preserved to meet legal,
 regulatory, or business requirements.
 Within a specific workload, you optimize data costs by reducing the expenses associated
 with storing and managing data. There are various strategies and best practices to
 minimize data storage and processing costs. The goal is to align data costs with data
 Key design strategies
priority. You need to assign cost tiers to types of data based on their importance or
 frequency of access.
 The primary drivers for the cost of workload data are access frequency, access latency,
 and storage amount. The following guidance contains strategies for optimizing costs
 across these cost drivers.
 Before you can optimize the cost of your data, you need to generate an inventory of
 data. Examine data access and determine its importance within your workload and its
 operations. Identify which data is accessed frequently and which data is accessed less
 frequently. The following inventory actions can help you allocate storage resources
 effectively:
 Collect data access information:   Conduct a data audit to identify and catalog all
 data stores. Determine the value of data sets based on their importance to
 business operations, return on investment, and frequency of use. Gather access
 logs, usage metrics, or analytics from your data storage solutions.
 Identify data types:   Categorize data based on its type, such as personal data,
 financial data, intellectual property, or operational data. Understand the sensitivity
 and criticality of each data type.
 Identify access patterns:   Identify the patterns in data access, such as daily, weekly,
 or monthly usage patterns. You should understand latency, file sizes, and data
 freshness requirements for that data.
 Data prioritization is the process of categorizing and assigning importance levels to
 types of data based on sensitivity and criticality. Data priority should align with the
 importance of the environment. For example, production data is more important than
 preproduction data.
 Assess the importance of various types of data to your workload by using these steps:
 1.   Define priority levels:   Establish priority levels for data (such as high, medium, and
 low) based on its value to the organization, regulatory requirements, and potential
 effect of data loss. The goal is to align data priority to the appropriate data
 solution.
 Take an inventory of data
 Prioritize data
2.   Assign labels:   Label each data set with its sensitivity and criticality. You can apply
 labels at the row, column, or file level, depending on the data structure and usage.
 For databases, you can use a special tool to label and relate the sensitivity and
 criticality of data to specific rows and columns. This approach provides granular
 control over the management and access of data.
 Data management is the process of storing, moving, and securing workload data. By
 optimizing data management, you can align spending to data priority and derive more
 value from your data. Consider the following strategies for data management.
 It's important to manage data throughout its lifecycle. Stages of the lifecycle include
 data creation (or acquisition), storage, usage, sharing, retention, and disposal (deletion
 or archiving). The goal of data lifecycle management is to optimize data storage
 solutions while complying with relevant regulations and policies.
 Data storage has three critical cost components:
 Storage cost : The expense associated with storing data, such as per gigabyte.
 Transaction cost : Costs linked to data operations, such as write operations, read
 operations, and data retrieval (per gigabyte). Reading and writing data might have
 different costs.
 Latency cost : The expense associated with the speed or delay in accessing the data.
 The following considerations are foundational to data lifecycle management:
 Use data tiering:   The goal of data tiering is to align access and retention with the
 most cost-effective storage tier. Storage tiers range from frequent/immediate
 access (hot) to infrequent/delayed access (cold).
 It costs more to use a tier that doesn't align with data access and retention needs.
 For example, data that your application accesses frequently should be in hot
 storage. Data that your application accesses infrequently should be in cold storage.
 Effectively managing these aspects helps ensure efficient data storage.
 Consider compliance requirements:   Implementing data tiering requires careful
 consideration of compliance requirements and data governance policies.
 Compliance and legal requirements often drive data access and retention. Establish
 Optimize data management
 Optimize data lifecycle management
data retention policies to ensure compliance with legal, regulatory, and business
 requirements.
 Define data lifecycle policies . Data lifecycle policies specify when and how data
 should be moved between storage tiers based on predefined criteria. These
 policies ensure that you keep data in the appropriate tier for the required duration.
 For example, a policy can state that data must be retained in the hot tier for 30
 days, in the cool tier for 90 days, and in the archive tier for one year. Set the
 retention period based on factors such as legal requirements, industry regulations,
 or internal policies.
 Use automation : Retention policies can trigger the movement of data between
 tiers. You should automate policies by using platform features before you build any
 custom solution.
 When the retention period for a particular tier expires, the policy can automatically
 move the data to the next lower-cost tier. For example, when the retention period
 for the hot tier ends, the policy can move the data to the cool tier. The policy
 ensures that data is continuously optimized based on its access patterns and cost
 requirements.
 Tradeoff : Managing data retention policies requires ongoing monitoring and
 maintenance. It can introduce more overhead for data management processes. It
 might also affect storage costs. Longer retention periods or the use of higher-cost
 storage tiers can increase storage expenses.
 Risk : A poor implementation of data lifecycle management could lead to data
 loss or limited access to critical data. You should have proper backup and recovery
 mechanisms in place to mitigate the risk of data loss.
 Optimizing data segmentation involves strategically organizing data into distinct
 segments and consolidate similar data types to efficiently allocate storage resources. It
 allows you to tailor allocation of storage resources to data priority.
 To effectively optimize data segmentation, you categorize data by type and usage
 pattern. Then you place the data segments on the most-effective solution depending on
 their operational similarities and requirements. For example, you place data that
 requires high-performance storage on resources with faster retrieval time. Archival data
 uses a lower-cost resource with slower retrieval time.
 Optimize data segmentation
This approach ensures that high-demand data uses faster storage for optimal
 performance and less accessed data uses cheaper storage. Similarly, when data types
 share usage patterns, you should group them together on a single resource to reduce
 overhead, simplify management, and improve data handling.
 Minimizing data transfer refers to the reduction of data movement across networks to
 decrease data transfer costs. It reduces the volume of data that the workload moves and
 lowers network usage fees. To minimize data transfer, consider the following
 recommendations:
 Use the right location.   place data geographically closer to its users. Data proximity
 reduces network travel, which speeds up access and optimizes costs.
 Use caching.   Consider the benefits of caching to minimize data transfer.
 Use a content delivery network.   A content delivery network can store frequently
 read static data closer to users. It reduces data movement across the network and
 helps offload bandwidth usage.
 Certain production data demands higher security and compliance requirements. These
 measures might impose extra costs related to data protection, encryption, backup,
 retention, and auditing.
 You must ensure that changes in data storage solutions adhere to these requirements.
 Data that has lower security and compliance requirements often presents an
 opportunity to optimize cost.
 Finding strategies to decrease the amount of data that you store can help reduce costs.
 By changing the accessibility of the data and implementing the following techniques,
 you can effectively optimize the volume of your stored data:
 Capture less data : Take a closer look at the data you're capturing. Determine if any
 of it's unnecessary for your purposes. Modify your process, settings, or
 configurations to capture only the essential data.
 Compress data : Compression saves money by reducing the size of data. It's most
 effective in write-once, read-never or read-rarely scenarios. It's more suitable for
 colder storage.
 Minimize data transfer
 Optimize security and compliance
 Optimize data volume
Tradeoff : Both compression and decompression of data increase CPU time.
 Delete unneeded data : Implement policies to streamline the process of storing
 relevant information. Evaluate the retention period for backups and snapshots, and
 delete data that you no longer need. You might want to have a process that leads
 up to eventual data deletion, such as first archiving data and enabling a soft-delete
 period. Always consider recoverability before deleting data.
 Deduplicate data : Implement data deduplication techniques to eliminate redundant
 data. Deduplication reduces storage requirements by ensuring that you store only
 unique data blocks, so you save costs. Use hashing algorithms and comparison of
 data chunks. Regularly run deduplication processes to identify and eliminate
 duplicate data.
 Optimize user behavior : In workloads that collect user-generated data, educate
 users on the importance of efficient data storage. Encourage them to regularly
 review and delete unnecessary files and data. Implement storage quotas or pricing
 models that discourage excessive data storage.
 Data replication involves creating multiple copies of data and storing them in other
 geographic locations or zones for reliability. Replication ensures that if one location or
 zone experiences a failure or outage, you can still access the data from the replicated
 copies in other locations.
 This redundancy helps improve the availability and resilience of data. It minimizes the
 risk of data loss and downtime.
 To optimize data replication for cost optimization, consider the following guidelines:
 Evaluate data replication requirements : Assess the specific needs of your workload
 and determine the level of data replication that it requires. Consider factors such as
 data criticality, recovery time objectives (RTOs), and recovery point objectives
 (RPOs).
 Choose the right replication strategy : Select a replication technology that aligns
 with your goals for cost optimization. Consider the service-level agreement (SLA)
 requirements for your workload.
 Evaluate options such as synchronous replication, asynchronous replication, or a
 combination of both. Base the decision on factors like data consistency
 requirements and network bandwidth considerations. Assess the level of
 Optimize data replication
availability that you need for your workload, and evaluate the need for zonal
 versus regional redundancy.
 Optimize network bandwidth : Minimize the usage of network bandwidth by
 implementing compression and data deduplication techniques. These techniques
 can reduce the amount of data transferred during replication, which can save costs.
 Monitor and optimize replication frequency : Regularly review and adjust the
 replication frequency based on the changing needs of your workload. Fine-tuning
 the replication frequency can help optimize costs by reducing unnecessary
 replication overhead.
 A backup is a periodic snapshot or copy of data that you can create and store separately
 from the primary storage. If there's data corruption, accidental deletion, or system
 failure, you can use backups to restore the data to its previous state.
 Here are some techniques for optimizing backups:
 Data classification : Classify your data based on its importance and prioritization for
 backup. Classification helps you to focus resources on backing up critical data
 while minimizing backup costs for data that's less important.
 Incremental backups : Instead of performing full backups every time, consider
 implementing incremental backups. Incremental backups capture only changes
 made since the last backup, which can reduce storage and network bandwidth
 requirements.
 Tradeoff : Incremental backups require more steps and time to restore
 data. You need to restore the full backup first and then apply each incremental
 backup in sequence until you reach the desired restore point.
 Backup compression : Enable compression during the backup process to reduce the
 size of backup files. Compressed backups require less storage space, so you can
 save costs.
 Backup storage tiers : Evaluate your backup retention policies and consider moving
 older backups to lower-cost storage tiers, such as cold storage or archive storage.
 Storing less frequently accessed backups in cost-effective storage options helps
 optimize costs.
 Optimize backups
Backup retention period : Review and adjust the retention periods for your backups
 based on business requirements and compliance regulations. Maintaining backups
 for longer durations might lead to extra storage costs.
 Backup frequency : Analyze the backup frequency for various types of data. Adjust
 the backup schedule based on the frequency of data changes and the importance
 of the data. These practices help eliminate unnecessary backups and reduce
 storage costs.
 File formats influence cost optimization by optimizing input/output (I/O) patterns and
 query patterns of your data. Some file formats cater to particular scenarios. Aligning the
 file format with your workload requirements can improve the workload's performance.
 Here are considerations for common formats:
 Avro : The Avro file format is a good choice when you're dealing with write-heavy
 I/O patterns or when query patterns necessitate fetching multiple rows of records
 in their entirety. Avro's serialization and deserialization processes are efficient, so
 it's compatible with message buses like Kafka that produce a series of events and
 messages in quick succession.
 Parquet and Optimized Row Columnar (ORC) : The Parquet and ORC file formats
 excel in scenarios of read-heavy I/O patterns or when the query patterns focus on
 specific columns of the records.
 Both formats are columnar storage, which means that data is stored column by
 column rather than row by row. Columnar storage allows for improved
 compression and efficient read operations. Only the required columns need to be
 fetched, so you avoid unnecessary I/O for irrelevant data.
 Evaluate and select the most appropriate storage methods and systems for your data.
 This effort might include switching databases, using different storage types, or adding
 caching mechanisms. Ease of management is another factor to consider when you're
 choosing a storage solution.
 By tailoring storage solutions to the specific needs and characteristics of the data, you
 can achieve better cost-effectiveness while meeting performance and scalability
 demands. There are costs associated with switching databases or swapping services, but
 storing data in the wrong storage solution can cost you extra money.
 Optimize file formats
 Optimize storage solutions
Here are a few use cases:
 Switching databases : You could consider switching to a database system that better
 suits your needs. For instance, if you're using a relational database, you might
 explore the option of moving to a NoSQL database if your data is more document
 oriented or requires flexible schemas.
 Moving from a relational database to a flat file store : In some cases, storing data in
 flat files instead of a traditional relational database can provide advantages such as
 simplicity and cost-effectiveness. Flat files are well suited for certain types of data,
 such as log files or data that doesn't require complex querying. For example, you
 can store binary images in a SQL database, but it's more cost-effective to store
 them in a storage service that's specifically for handling binary data.
 Moving from infrastructure as a service (IaaS) to platform as a service (PaaS) : IaaS
 database solutions can be time-consuming and resource-intensive properties that
 divert a technical team's attention from core tasks. The growth in data volume and
 the challenges of manual scaling, backups, and infrastructure maintenance can
 make a PaaS solution more cost-effective and efficient.
 Adding a cache : To reduce resource usage on the main database server, consider
 using a cache solution for caching complex query results. Rightsizing the database
 server might help in optimizing the cost. With applicable use cases, consider using
 time to live (TTL) with the cached data to reduce the storage needs and reduce the
 cost.
 Query-optimized versus data storage stores : Query-optimized stores are designed
 for fast data retrieval and analysis. They focus on quick data ingestion and reads
 but not frequent updates. They're great for time-series data and rapid access to
 recent data, but not for heavy transactional tasks.
 Data storage stores handle large volumes of flexible data, especially unstructured
 or semistructured data. Although data storage stores can support analytics,
 complex tasks might need specialized databases. They're best for storing lots of
 variable data like logs or user-generated content in scenarios like NoSQL use
 cases.
 Taking an inventory of data :   Microsoft Purview   is a family of data governance, risk, and
 compliance solutions that can help your organization govern, protect, and manage your
 entire data estate. Microsoft Purview solutions provide integrated coverage and help
 Azure facilitation
address the recent increases in remote user connectivity, the fragmentation of data
 across organizations, and the blurring of traditional IT management roles.
 Optimizing data management : Azure Storage and Azure Data Lake Storage have
 different   data access tiers . They also offer   data lifecycle management policies   that
 automate data tiering and retention.
 You can use a rule-based policy to transition blob data to the appropriate access tiers or
 to expire data at the end of its lifecycle. This policy allows you to transition blobs from
 cool (or cold) to hot immediately when they're accessed, to optimize for performance.
 Optimizing backups : The   Azure Backup   service provides multiple capabilities to
 streamline your backups. It offers features such as native database backup and storage
 backup through disk snapshots. It supports virtual machine backup, long-term retention,
 and backup management.
 Here are some of the service's features:
 Monitoring : You can use Backup center as a single pane of glass to monitor your
 jobs and backup inventory on a day-to-day basis. Backup center provides an
 interface to Backup reports, which use Azure Monitor Logs and Azure workbooks.
 Reports : Backup reports offer the following capabilities:
 Allocate and forecast consumed cloud storage.
 Audit backups and restores.
 Identify key trends at various levels of granularity.
 Gain visibility and insights into cost optimization opportunities for your
 backups.
 Reserved capacity :   Azure Backup Storage   reserved capacity offers you a discount
 on capacity for backup data stored for the vault-standard tier when you commit to
 a reservation for either one year or three years. A reservation provides a fixed
 amount of backup storage capacity for the term of the reservation.
 Archive tier : You can use Azure Backup to store backup data, including long-term
 retention (LTR) backup data, according to the retention needs that your
 organization's compliance rules define. In most cases, the older backup data is
 rarely accessed and is stored only for compliance needs. Azure Backup supports
 the backup of LTR points in the   archive tier , in addition to snapshots and the
 standard tier.
 Optimizing storage solutions : Azure has many storage solutions. They offer various
 features and capabilities to help optimize costs based on your specific requirements.
 Azure has guidance to help you   choose the right data store .
To choose the most suitable storage solution and configuration, it's important to assess
 your data access patterns, retention needs, and performance requirements. Regularly
 monitoring and optimizing your storage usage by using tools like Azure Advisor can
 help you further optimize costs.
 The Cloud Adoption Framework provides guidance for optimizing data costs for
 organizational analytics platforms.
 For more information, see   Data lifecycle management .
 Recommendations for consolidation
 Microsoft Purview
 Data access tiers
 Data lifecycle management policies
 Azure Backup Storage
 Archive tier
 Choose the right data store
 Data lifecycle management
 Refer to the complete set of recommendations.
 Organizational alignment
 Related links
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for optimizing code
 costs
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:11   Optimize code costs. Evaluate and modify code to meet functional and
 nonfunctional requirements with fewer or cheaper resources.
 This guide describes the recommendations for optimizing code costs. Code optimization
 is the process of improving the efficiency, performance, and cost-effectiveness of
 application code. Effective code optimization involves making changes to the code to
 reduce resource consumption, minimize execution time, and improve overall
 performance.
 By optimizing code, you can identify and eliminate inefficiencies that might lead to
 increased resource consumption and higher costs. You can reduce processing time,
 memory usage, and network overhead, which can lead to applications that are faster
 and more responsive. Improved performance enhances the user experience and enables
 your system to handle larger workloads efficiently.
 Definitions
 Term   Definition
 Code
 instrumentation
 The practice of adding code snippets or libraries to code that collect data
 and monitor code performance during runtime.
 Concurrency   The execution of multiple processes at the same time.
 Data serialization   The process of converting data objects into a format that can be stored or
 transmitted and then reconstructing them back to their original form when
 needed.
 Hot paths   Critical or frequently run sections of a program that require high
 performance and low latency.
 Cost optimizing code means improving code to achieve the same functionality with
 fewer per-instance resources, such as CPU cycles, memory, and storage. By reducing
 Key design strategies
resource consumption, you can save money when applications handle large volumes of
 data or experience high traffic loads.
 Code improvements are most effective when you're following other cost optimization
 efforts around scaling, rightsizing, redundancy, and throttling. After you take care of
 these foundational elements, you can consider code optimization.
 You might not know if you have inefficient code. Serverless, autoscale, and reliability
 features can mask code inefficiencies. The following strategies can help you identify and
 fix application code that costs more than it should.
 Instrumenting code is the practice of adding code snippets or libraries that collect data
 and monitor code performance during runtime. It allows developers to gather
 information about key metrics, such as resource consumption (CPU or memory usage)
 and execution time. By instrumenting code, developers can gain insights into code hot
 paths, identify performance bottlenecks, and optimize the code for better efficiency and
 cost-effectiveness.
 In an ideal environment, you should do code analysis early in the software development
 lifecycle. The earlier you catch a code problem, the cheaper it's to fix.
 Automate as much of this code analysis as possible. Use dynamic and static tools for
 code analysis to reduce the manual effort. However, keep in mind that this testing is still
 a simulation of production. Production provides the clearest understanding of code
 optimization.
 Tradeoff : Code monitoring tools are likely to increase costs.
 By instrumenting your code, you can measure the resource consumption of code paths.
 These measurements help you identify hot paths. Hot paths have a significant effect on
 performance and resource usage. They're critical or frequently run sections of a program
 that require high performance and low latency.
 To identify hot paths, consider these tasks:
 Analyze runtime data : Collect and analyze runtime data to identify areas of the
 code that consume significant resources, such as CPU, memory, or I/O operations.
 Instrument your code
 Identify and optimize hot paths
Look for patterns or sections of code that are frequently run or take a long time to
 complete.
 Measure performance : Use profiling tools or performance testing frameworks to
 measure the execution time and resource consumption of code paths. This
 measurement helps identify bottlenecks and areas for improvement.
 Consider business logic and user effect : Evaluate the importance of code paths
 based on their relevance to the application's functionality or critical business
 operations. Determine which code paths are crucial for delivering value to users or
 meeting performance requirements.
 Review performance recommendations that are specific to the programming
 language you're working with. Evaluate your code against these recommendations
 to identify areas for improvement. Remove any unnecessary operations within the
 code path that might affect performance.
 Remove unnecessary function calls : Review your code. Identify any functions that
 aren't essential for the desired functionality and might negatively affect
 performance. For example, if a function call performs a validation that happened
 earlier in the code, you can remove that unnecessary function call.
 Minimize logging operations : Logging can be helpful for debugging and analysis,
 but excessive logging can affect performance. Evaluate the necessity of each
 logging operation and remove any unnecessary logging calls that aren't critical for
 performance analysis.
 Optimize loops and conditionals : Analyze loops and conditionals in your code.
 Identify any unnecessary iterations or conditions that you can eliminate.
 Simplifying and optimizing these structures can improve the performance of your
 code.
 Reduce unnecessary data processing : Review your code for any unnecessary data-
 processing operations, such as redundant calculations or transformations.
 Eliminate these unnecessary operations to improve the efficiency of your code.
 Minimize network requests : If your code makes network requests, minimize the
 number of requests and optimize their usage. Batch requests when possible and
 avoid unnecessary round trips to improve performance.
 Minimize allocations : Identify areas where excessive memory allocation occurs.
 Optimize the code by reducing unnecessary allocations and reusing existing
 resources when possible.
By minimizing allocations, you can improve memory efficiency and overall
 performance. Use the appropriate memory management and garbage collection
 strategies for your programming language.
 Reduce data structure size : Assess the size of your data structures, such as classes,
 and identify areas where reduction is possible. Review the data requirements and
 eliminate any unnecessary fields or properties. Optimize memory usage by
 selecting appropriate data types and packing data efficiently.
 Assess cross-cutting implementations : Consider the effects of cross-cutting
 implementations, such as middleware or token checks. Assess whether they're
 negatively affecting performance.
 Tradeoff : Optimizing code and hot paths requires developer expertise in
 identifying code inefficiencies. These highly skilled individuals might need to spend
 time on other tasks.
 Evaluating the use of concurrency involves assessing whether asynchronous processing,
 multithreading, or multiprocessing can maximize resource utilization and reduce
 expenses. By using asynchronous processing, multithreading, or multiprocessing, you
 can handle more tasks with the same resources. However, it's crucial to ensure proper
 implementation to avoid more overhead and to maintain cost-effectiveness.
 To evaluate whether using concurrency is a good fit, you can follow these guidelines:
 Asynchronous processing : Asynchronous processing allows nonblocking execution.
 For example, you can start a process and then pause it to allow a second process
 to finish.
 Determine the code components or operations that you can run asynchronously.
 Identify the programming language or framework that you're using and
 understand the asynchronous programming model that it supports, such as
 async   /   await   in .NET or promises in JavaScript.
 Restructure your code to use asynchronous programming constructs by enabling
 nonblocking execution of tasks. Decouple long-running or I/O-intensive
 operations from the main execution thread by using asynchronous methods or
 callbacks. Use asynchronous APIs or libraries that your programming language or
 framework provides to handle asynchronous workflows.
 Evaluate the use of concurrency
Multithreading : In multithreading, you run multiple threads of a single process
 concurrently.
 Identify sections of your code that you can run concurrently and independently.
 Read documentation or guidelines that are specific to the programming language
 or framework you're using for multithreading best practices. Create multiple
 threads or thread pools to handle parallel execution of tasks.
 Implement synchronization mechanisms, such as locks, mutexes, or semaphores, to
 ensure thread safety and prevent race conditions when code accesses shared
 resources. Consider using higher-level abstractions, like thread pools or task-based
 parallelism libraries, to streamline the management of multiple threads and
 simplify concurrency control.
 Multiprocessing : Multiprocessing can have processes run in parallel. It can provide
 better utilization of multiple CPU cores than multithreading.
 Determine whether the workload or operations in your code lend themselves to
 parallel processing. Identify the programming language or framework that you're
 using and explore its multiprocessing capabilities. For example, consider the
 multiprocessing module in Python or parallel streams in Java. Design your code to
 split the workload into multiple independent tasks that can be processed
 concurrently.
 Use multiprocessing APIs or libraries to create and manage parallel processes.
 Distribute the workload among these APIs or libraries. To enable coordination and
 data sharing among multiple processes, implement communication mechanisms
 like interprocess communication (IPC), shared memory, or message passing,
 depending on your programming language or framework.
 For cost optimization, select SDKs that are designed to optimize resource usage and
 improve performance. It's important to evaluate the features and capabilities of each
 SDK. Consider its compatibility with your programming language and development
 environment.
 Here's guidance to help choose the best SDKs for your workload:
 Conduct performance testing : Compare the resource usage and performance of
 SDKs through performance testing. Choose the SDK that best meets your needs in
 terms of resource optimization and performance improvement. Integrate the
 Use the right SDKs
chosen SDK into your codebase by following the provided documentation and
 guidelines.
 Monitor resource usage and optimize code : Monitor resource usage with the
 implemented SDK. Gather insights from monitoring and analysis to optimize your
 code.
 Most coding languages can run on various operating systems, so it's important to
 evaluate your operating system against cheaper alternatives. If an alternative operating
 system supports the same or similar functionality at less cost, it's worth considering. By
 choosing a cheaper operating system, you can potentially reduce the cost of licensing
 fees and infrastructure costs.
 The right operating system can contribute to overall cost optimization for your
 workload. To choose the right operating system for your workload, try these activities:
 Evaluate your requirements : Understand the specific needs of your workload,
 including the coding languages and frameworks that you're using. Consider any
 dependencies or integrations with other systems.
 Consider compatibility : Ensure the operating system you choose is compatible with
 your coding languages, frameworks, and any third-party libraries or tools you use.
 Check the documentation and community support for the operating system to
 ensure that it has good compatibility with your technology stack.
 Assess functionality : Determine if the alternative operating system supports the
 same or similar functionality as your current operating system. Evaluate whether it
 provides the necessary features and capabilities that your workload requires.
 Compare costs : Compare the costs associated with operating systems. Consider
 factors such as licensing fees, support costs, and infrastructure requirements. Look
 for cheaper alternatives that can meet your workload's requirements without
 compromising functionality.
 Consider performance and optimization : Evaluate the performance and
 optimization capabilities of the alternative operating system. Look for benchmarks,
 case studies, or performance comparisons to understand how it performs in real-
 world scenarios.
 Review security and stability : Assess the security and stability of the alternative
 operating system. Look for security updates, patches, and community support to
 Choose the right operating system
ensure that the operating system is actively maintained and is secure and stable
 overall.
 Consider vendor support : Evaluate the level of vendor support that's available for
 the alternative operating system. Check if there are official support channels,
 documentation, and a community of users who can provide assistance if you need
 it.
 Optimizing network traversal is about minimizing network traffic between workload
 components. Data transfer often has an associated cost. By minimizing network traffic,
 you can reduce the amount of data that needs to be transferred while lowering costs.
 Analyze your workload and identify any unnecessary data transfers between
 components. Avoid transferring redundant or duplicate data, and transmit only essential
 information. For example, if a component repeatedly requests the same data from
 another component, it's a candidate for optimization. You can refactor your code to
 reduce unnecessary calls or to batch requests, minimizing the data transferred.
 Applications might send entire objects or data structures when only a few fields are
 needed. By optimizing the code to send only the required data, you minimize the size of
 each data transfer.
 Network protocols play a crucial role in the efficiency of network communication. By
 optimizing network protocols, you can improve the overall efficiency of data transfer
 and reduce resource consumption.
 Consider these suggestions:
 Choose efficient protocols : Select protocols that are known for their efficiency in
 terms of data transfer speed and minimizing overhead. For example, consider
 using protocols like HTTP/2 over HTTP/1.1. These protocols are designed to
 improve performance by reducing latency and optimizing data transfer. Use
 libraries and frameworks in your application to use these protocols.
 Support compression : Implement compression mechanisms in your network
 protocols to reduce the size of data being transferred. Compression can
 significantly reduce the amount of data transmitted over the network, leading to
 improved performance and reduced bandwidth usage. Server-side compression is
 typically enabled in the application code or server configuration.
 Optimize network traversal
 Optimize network protocols
Utilize connection pooling : Connection pooling allows for the reuse of established
 network connections to reduce the overhead of establishing new connections for
 each request. Connection pooling can improve the efficiency of network
 communication by avoiding the overhead of connection setup and teardown.
 Choose a connection pooling library or framework and configure to meet
 workload needs.
 Implement other optimizations : Explore other optimizations that are specific to your
 workload and network environment. For example, you can use content caching,
 load balancing, and traffic shaping to further optimize network traversal.
 Minimize the amount of network traffic and data transfer between components of your
 workload. By reducing network overhead, you can lower costs associated with data
 egress and ingress and improve overall network performance.
 Consider these techniques:
 Reduce redundant requests : Analyze the code to identify any duplicate or
 unnecessary requests. Instead of making multiple requests for the same data, you
 can modify the code to retrieve the data once and reuse it as needed.
 Optimize data size : Review the data being transmitted between components or
 systems, and look for opportunities to minimize its size. Consider techniques such
 as compressing the data before transmission or using more efficient data formats.
 By reducing the data size, you can decrease network bandwidth usage and
 improve overall efficiency.
 Batch requests : If applicable, consider batching multiple smaller requests into a
 single larger request. Batching reduces the overhead of establishing multiple
 connections and decreases the overall data transmission.
 Use data serialization : Data serialization is the process of converting complex data
 structures or objects into a format that can be easily transmitted over a network or
 stored in a persistent storage system. This strategy involves representing the data
 in a standardized format, so the data can be efficiently transmitted, processed, and
 reconstructed at the receiving end.
 Select a serialization format that's compact, fast, and suitable for your workload's
 requirements.
 Minimize network overhead
Serialization
 format
 Description
 Protocol Buffers
 (protobuf)
 A binary serialization format that offers efficient encoding and
 decoding of structured data. It uses typed definition files to define
 message structures.
 MessagePack   A binary serialization format for compact transmission over the wire.
 It supports various data types and provides fast serialization and
 deserialization performance.
 JavaScript Object
 Notation (JSON)
 A widely used data serialization format that's human-readable and
 easy to work with. JSON is text based and has broad cross-platform
 support.
 Binary JSON (BSON)   A binary serialization format that's similar to JSON but designed for
 efficient serialization and deserialization. BSON includes extra data
 types that aren't available in JSON.
 Depending on the serialization format, you need to implement logic to serialize
 objects or data structures into the chosen format and deserialize them back into
 their original form. You can implement this logic by using libraries or frameworks
 that provide serialization capabilities for the format.
 Optimizing data access refers to streamlining the patterns and techniques for retrieving
 and storing data, to minimize unnecessary operations. When you optimize data access,
 you can save costs by reducing resource usage, reducing data retrieval, and improving
 the efficiency of data processing. Consider techniques such as data caching, efficient
 data querying, and data compression.
 Caching involves storing frequently accessed data closer to the components that require
 it. This technique reduces the need for network traversal by serving the data from the
 cache instead of fetching it over the network.
 Consider these caching mechanisms:
 Use an external cache : One popular caching solution is a content delivery network.
 It helps minimize latency and reduce network traversal by caching static content
 closer to consumers.
 Optimize data access
 Use caching mechanisms
Tune caching parameters : Configure caching parameters, such as time to live (TTL),
 to optimize the benefit of caching while minimizing potential drawbacks. Setting
 an appropriate TTL ensures that cached data remains fresh and relevant.
 Use in-memory caching : In addition to external caching solutions, consider
 implementing in-memory caching in your application. In-memory caching can help
 utilize idle compute resources and increase the compute density of allocated
 resources.
 You can enhance the efficiency of application communication to the database. Here are
 some key considerations and techniques for optimizing database traffic:
 Create indexes : Indexing is the process of creating data structures that improve the
 speed of data retrieval. By creating indexes on frequently queried columns, you
 can significantly reduce the time it takes to run queries. For example, if you have a
 table of users with a column for usernames, you can create an index on the
 username column to speed up queries that search for specific usernames.
 Identify the most frequently accessed columns and create indexes on those
 columns to speed up data retrieval. Regularly analyze and optimize the existing
 indexes to ensure that they're still effective. Avoid over-indexing because it can
 negatively affect insert and update operations.
 Optimize queries : Design efficient queries by considering the specific data
 requirements and minimizing unnecessary data retrieval. Start by using appropriate
 join types (for example, inner join and left join), based on the relationship between
 tables. Use query optimization techniques such as query hints, query plan analysis,
 and query rewriting to improve performance.
 Cache query results : You can store the results of frequently run queries in memory
 or a cache. Subsequent executions of the same query can then be served from the
 cache, which eliminates the need for expensive database operations.
 Use an object-relational mapping (ORM) framework:   Use ORM features such as lazy
 loading, caching, and batch processing to optimize data retrieval and minimize
 database round trips. Use ORM frameworks such as Entity Framework for C# or
 Hibernate for Java.
 Optimize stored procedures : Analyze and optimize the logic and performance of
 stored procedures. The goal is to avoid unnecessary computations or redundant
 Optimize database traffic
queries in stored procedures. Optimize the use of temporary tables, variables, and
 cursors to minimize resource consumption.
 Organizing data for efficient access and retrieval involves structuring and storing data in
 a way that maximizes performance and minimizes resource consumption. It can improve
 query response times, reduce data transfer costs, and optimize storage utilization.
 Here are some techniques for organizing data efficiently:
 Partition : Partitioning involves dividing a large dataset into smaller, more
 manageable subsets called partitions. You can store each partition separately to
 allow for parallel processing and improved query performance. For example, you
 can partition data based on a specific range of values or by distributing data across
 servers. This technique can enhance scalability, reduce contention, and optimize
 resource utilization.
 Shard : Sharding is a technique of horizontally dividing data across multiple
 database instances or servers. Each shard contains a subset of the data, and
 queries can be processed in parallel across these shards. Sharding can improve
 query performance by distributing the workload and reducing the amount of data
 that each query accesses.
 Compress : Data compression involves reducing the size of data to minimize
 storage requirements and improve the efficiency of data transfer. Because
 compressed data takes up less disk space, it allows for savings in storage costs.
 Compressed data can also be transferred more quickly over networks and reduce
 data transfer costs.
 For example, consider a scenario where you have a large dataset of customer
 information. By partitioning the data based on customer regions or demographics, you
 can distribute the workload across multiple servers and improve query performance. You
 can also compress the data to reduce storage costs and improve the efficiency of data
 transfer.
 Evaluate your workload architecture to identify opportunities for resource optimization.
 The goal is to use the right services for the right job.
 To reach this goal, you might need to redesign parts of the architecture to use fewer
 resources. Consider serverless or managed services, and optimize resource allocation. By
 Organize data
 Optimize architecture
optimizing your architecture, you can meet the functional and nonfunctional
 requirements while consuming fewer per-instance resources.
 Design patterns are reusable solutions that help developers solve recurring design
 problems. They provide a structured approach to designing code that's efficient,
 maintainable, and scalable.
 Design patterns help optimize the use of system resources by providing guidelines for
 efficient resource allocation and management. For example, the Circuit Breaker pattern
 helps prevent unnecessary resource consumption by providing a mechanism to handle
 and recover from failures in a controlled manner.
 Design patterns can help cost optimize code in the following ways:
 Reduced development time : Design patterns provide proven solutions to common
 design problems, which can save development time. By following established
 patterns, developers can avoid repetitive work and focus on implementing the
 specific requirements of their applications.
 Improved maintainability : Design patterns promote modular and structured code
 that's easier to understand, modify, and maintain. They can lead to cost savings in
 terms of reduced debugging and maintenance efforts.
 Scalability and performance : Design patterns help in designing scalable and
 performant systems. Patterns like the Cache-Aside pattern can improve
 performance by caching frequently accessed data to reduce the need for expensive
 computations or external calls.
 To implement design patterns, developers need to understand the principles and
 guidelines of each pattern and apply them in the code. Consider identifying the
 appropriate pattern for a problem, understanding its structure and components, and
 integrating the pattern into the overall design.
 Various resources are available, such as documentation, tutorials, and sample code.
 These resources can help developers learn and implement design patterns effectively.
 Regularly review and update your workload configuration to ensure that it aligns with
 your current requirements. Consider adjusting resource sizing and configuration settings
 Use design patterns
 Change configurations
based on workload demands. By optimizing configurations, you can effectively allocate
 resources and avoid overprovisioning to save costs.
 Evaluate your workload architecture and identify opportunities for refactoring or
 redesigning components to optimize resource consumption. Consider techniques such
 as adopting a microservices architecture, implementing the Circuit Breaker pattern, and
 using serverless computing. By optimizing your architecture, you can achieve better
 resource utilization and cost efficiency.
 Continuously monitor and analyze the resource utilization of your workload. Based on
 the observed patterns and trends, adjust resource sizing and configuration settings to
 optimize resource consumption.
 Consider rightsizing virtual machines, adjusting memory allocation, and optimizing
 storage capacity. By rightsizing resources, you can avoid unnecessary costs associated
 with underutilization or overprovisioning.
 Tradeoff : Reworking code and architecture might not fit with current project
 schedules and could lead to schedule and cost slippage.
 Instrumenting code : Azure provides monitoring and logging tools like   Azure Monitor ,
 Application Insights , and   Log Analytics . You can use these tools to track and analyze the
 performance and behavior of your code in real time.
 Identifying hot and optimize paths : Application Insights and   Application Insights
 Profiler   help identify and optimize the hot paths in your code by analyzing execution
 times and resource usage. You can minimize unnecessary memory allocations and
 optimize memory usage with Profiler.
 Using the right SDKs : Azure offers   SDKs   in multiple programming languages,
 optimized for performance and ease of use. These SDKs provide prebuilt functions and
 libraries that interact with Azure services to reduce the need for custom implementation.
 Optimizing network traversal : Various Azure services support high-speed network
 protocols like   HTTP/2   and   QUIC   for efficient communication between services and
 Refactor architecture
 Modify resource sizes
 Azure facilitation
applications.
 Azure services, such as   Azure Database for PostgreSQL - Flexible Server , support
 connection pooling .
 Azure supports batch processing in various services, so you can group multiple
 operations together and run them in a single request. Batch processing can significantly
 improve efficiency and reduce network overhead.
 Regarding data serialization, Azure supports various serialization formats, including
 JSON and XML. Choose the appropriate serialization format based on data size,
 performance requirements, and interoperability needs.
 Optimizing data access : Azure provides caching services like Azure Cache for Redis. You
 can use caching to store frequently accessed data closer to the application, which results
 in faster retrieval and reduced back-end load.
 Indexing and query optimization:   Azure services like   Azure SQL Database   and   Azure
 Cosmos DB   provide indexing capabilities to optimize query performance. By
 choosing the right indexing strategy and optimizing queries, you can improve the
 overall efficiency of data retrieval.
 Object-relational mapping (ORM):   Azure supports ORM frameworks like Entity
 Framework. These frameworks simplify data access and mapping between object-
 oriented code and relational or NoSQL databases.
 Optimizing stored procedures:   You can use Azure services like   Azure SQL Database
 to create and optimize stored procedures. Stored procedures can enhance
 performance by reducing network round trips and precompiling SQL statements.
 Partitioning and sharding:   Azure offers partitioning and sharding capabilities in
 services like   Azure Cosmos DB   and   Azure SQL Database . You can use partitioning
 to distribute data across multiple nodes for scalability and performance
 optimization.
 Compressing data:   Azure services support data compression techniques like GZIP
 and DEFLATE.
 Optimizing architecture : Azure provides architectural guidance and design patterns for
 designing scalable, resilient, and performant applications. For more information, see
 Design patterns .
 Related links
Azure Monitor
 Application Insights
 Log Analytics
 Application Insights Profiler
 Connection pooling
 Azure Database for PostgreSQL - Flexible Server connection pooling
 Azure SQL Database index tuning
 Azure Cosmos DB indexing policies
 Azure Cosmos DB partitioning
 Azure SQL Database partitioning
 Refer to the complete set of recommendations.
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for optimizing
 scaling costs
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:12   Optimize scaling costs. Evaluate alternative scaling within your scale units. Consider
 alternative scaling configurations, and align with the cost model. Considerations
 should include utilization against the inherit limits of every instance, resource, and
 scale unit boundary. Use strategies for controlling demand and supply.
 This guide provides recommendations for optimizing scaling costs. Cost optimizing
 scaling is the process of removing inefficiencies in workload scaling. The goal is to
 reduce scaling costs while still meeting all nonfunctional requirements. Spending less to
 get the same result. Optimizing scaling allows you to avoid unnecessary expenses,
 overprovisioning, and waste. It also helps prevent unexpected spikes in costs by
 controlling demand and capping supply. Inefficient scaling practices can lead to
 increased workload and operational costs and negatively affect the overall financial
 health of the workload.
 Definitions
 Term   Definition
 Autoscaling   A scaling approach that automatically adds or removes resources when a set
 of conditions is met.
 Cost metrics   Numeric data related to workload cost.
 Scale down   A vertical scaling strategy that shifts to a lower SKU to provide less resources
 to the workload.
 Scale in   A horizontal scaling strategy that removes instances to provide less resources
 to the workload.
 Scale out   A horizontal scaling strategy that adds instances to provide more resources to
 the workload.
 Scale unit   A group of resources that scale proportionately together.
 Scale up   A vertical scaling strategy that shifts to a higher SKU to provide more
 resources to the workload.
Term   Definition
 Stock keeping
 unit (SKU)
 A service tier for an Azure service.
 Usage data   Usage data is either direct information (real) or indirect/representative
 information (proxy) about how much a task, service, or application is being
 used.
 The goal of cost optimizing scaling is to scale up and out at the last responsible
 moment and to scale down and in as soon as it’s practical. To optimize scaling for your
 workload, you can evaluate alternative scaling options within the scale units and align
 them with the cost model. A scale unit represents a specific grouping of resources that
 can be scaled independently or together. You should design scale units to handle a
 specific amount of load, and they can comprise multiple instances, servers, or other
 resources. You need to evaluate the cost effectiveness of your workload scale units and
 model alternates.
 If you don't use scaling, see guidance on   scaling the workload . You need to figure out if
 your application can scale. Stateless applications are easier to scale because they can
 handle multiple requests at the same time. Also, evaluate if the application is built using
 distributed systems principles. Distributed systems can handle increased load by
 distributing the workload across multiple nodes. However, a singleton application is
 designed to have only one instance running at any given time. So scaling might not be
 appropriate for all workloads.
 Evaluating scale out versus scale up involves determining the most cost-effective
 approach between increasing resources in an existing system (scale up) or adding more
 instances of that system (scale out) based on various factors like pricing, workload
 requirements, and acceptable downtime. Choosing the right scaling approach can lead
 to significant savings, ensuring you pay for only what you need while still meeting
 performance and reliability standards.
 The goal is to determine the most cost-efficient choice based on service-tier pricing,
 workload traits, acceptable downtime, and the cost model. For some, it might be more
 economical to opt for more expensive instances in fewer numbers. Conversely, for
 others, a cheaper tier with more instances might be better. To make an informed
 decision, you need to analyze real or representative data from your setup and evaluate
 Key design strategies
 Evaluate scale out versus scale up
the relative cost merits of each strategy. To evaluate the most cost efficient approach,
 consider these recommendations:
 Gather usage data : Collect actual production data or proxy data that represents the
 workload usage patterns and resource utilization. This data should include metrics
 such as CPU usage, memory usage, network traffic, and any other relevant metrics
 that affect the cost of scaling.
 Define cost metrics : Identify the cost metrics that are relevant to your workload,
 such as the cost per hour, cost per transaction, or cost per unit of resource usage.
 These metrics help you compare the cost effectiveness of different scaling options.
 Gather usage data : Collect actual production data or proxy data that represents the
 workload usage patterns and resource utilization. This data should include metrics
 such as CPU usage, memory usage, network traffic, and any other relevant metrics
 that affect the cost of scaling
 Define cost metrics : Identify the cost metrics that are relevant to your workload,
 such as the cost per hour, cost per transaction, or cost per unit of resource usage.
 These metrics help you compare the cost-effectiveness of different scaling options.
 Refer to requirements : When deciding between scale-out and scale-up strategies,
 consider the reliability, performance, and scaling requirements of your workload.
 Scaling out can improve reliability through redundancy. Scaling up increases the
 capacity of a resource, but there might be limits to how much you can scale up.
 Consider resource limits : When evaluating scaling options, it's important to
 consider the inherent limits of every instance, resource, and scale unit boundary.
 Be aware of the upper scaling limits for each resource and plan accordingly.
 Additionally, keep in mind the limits of your subscription and other resources.
 Test scaling : Create tests for different scaling scenarios, including scale out and
 scale up options. Applying the usage data, simulate the workload behavior under
 different scaling configurations. Conduct real-world testing using the modeled
 scaling scenarios.
 Calculate costs : Use the gathered data and cost metrics to calculate the costs
 associated with each scaling configuration. Consider factors such as instance
 pricing, resource utilization, and any extra costs related to scaling.
 Optimize autoscaling
Optimizing the autoscaling policy involves refining autoscaling to react to load changes
 based on the workload’s nonfunctional requirements. You can limit excessive scaling
 activities by adjusting thresholds and using the right cooldown period. To optimize
 autoscaling, consider the following recommendations:
 Analyze the current autoscaling policy : Understand the existing policy and its
 behavior in response to varying load levels.
 Refer to nonfunctional requirements : Identify the specific nonfunctional
 requirements that you need to consider, such as response time, resource
 utilization, or cost.
 Adjust scaling thresholds : Adjust the scaling thresholds based on the workload
 characteristics and nonfunctional requirements. Set thresholds for scaling up or
 down based on factors like CPU utilization over time, network traffic, or queue
 length.
 Adjust a cooldown period : Adjust the cooldown period to prevent excessive scaling
 activities triggered by temporary load spikes. A cooldown period introduces a
 delay between scaling events, allowing the system to stabilize before further
 scaling actions.
 Monitor and fine-tune : Continuously monitor the system's behavior and
 performance. Analyze the scaling activities and adjust the policy as needed to
 optimize cost and meet the desired nonfunctional requirements.
 Tradeoff : Reducing the number of scaling events raises the chances of
 encountering issues related to scaling. It means you're eliminating the extra cushion
 or buffer that could help manage potential problems or delays from scaling.
 Event-driven autoscaling allows the application to dynamically adjust resources based
 on specific events or triggers rather than traditional metrics like CPU or memory
 utilization. For example, Kubernetes event-driven autoscaling (KEDA) can scale
 applications based on scalers such as the length of a Kafka topic. Precision helps prevent
 unnecessary scaling fluctuations and resource waste. A high level of precision ultimately
 optimizes costs. To use event-based scaling, follow these steps:
 Choose an event source : Determine the event source that triggers the scaling of
 your scale unit. A source can be a message queue, a streaming platform, or any
 other event-driven system.
 Consider event-based scaling
Set up event ingestion : Configure your application to consume events from the
 chosen event source. It typically involves establishing a connection, subscribing to
 the relevant topics or queues, and processing the incoming events.
 Implement scaling logic : Write the logic that determines when and how your scale
 unit should scale based on the incoming events. This logic should consider factors
 such as the number of events, the rate of incoming events, or any other relevant
 metrics.
 Integrate with scaling mechanisms : Depending on your application's runtime
 environment, you can use different scaling mechanisms to adjust the resources
 allocated to the application.
 Configure scaling rules : Define the scaling rules that specify how your scale unit
 should scale in response to events. These rules can be based on thresholds,
 patterns, or any other criteria that align with your application's requirements.
 Scaling thresholds should relate to business metrics. For example, if you add two
 more instances, you can support 50 more users in shopping cart processing.
 Test and monitor : Validate the behavior of your event-based scaling
 implementation by testing it with different event scenarios. Monitor the scaling
 actions and ensure that the actions align with your expectations.
 Tradeoff   Configuring and fine-tuning event-based autoscaling can be complex,
 and improper configuration might lead to over-provisioning or under-provisioning
 of resources.
 Control demand against your supply. On workloads where usage determines scaling,
 cost correlates with the scaling. To optimize the costs of scaling, you can minimize
 scaling spend. You can offload demand by distributing demand to other resources, or
 you can reduce demand by implementing priority queues, gateway offloading,
 buffering, and rate limiting. Both strategies can prevent undesired costs due to scaling
 and resource consumption. You can also control supply by capping the scaling limits. To
 optimize workload demand and supply, consider the following recommendations.
 Offloading demand refers to the practice of distributing or transferring resource
 demand to other resources or services. You can use various technologies or strategies:
 Optimize demand and supply
 Offload demand
Caching : Use caching to store frequently accessed data or content, reducing the
 load on your backend infrastructure. For example, use content delivery networks
 (CDNs) to cache and serve static content, reducing the need for scaling the
 backend. However, not every workload can cache data. Workloads that require up-
 to-date and real-time data, like trading or gaming workloads, shouldn’t use a
 cache. The cached data would be old and irrelevant to the user.
 Tradeoff . Caching might introduce challenges in terms of cache
 invalidation, consistency, and managing cache expiration. It's important to
 carefully design and implement caching strategies to avoid potential tradeoffs.
 Content offloading : Offload content to external services or platforms to reduce the
 workload on your infrastructure. For example, rather than store video files on your
 primary server, you can host these files in a separate storage service that's
 independent from your primary server. You can load these large files directly from
 the storage service. This approach frees up resources on your servers, allowing you
 to use a smaller server. It can be cheaper to store large files in a separate data
 store. You can use a CDN to improve performance.
 Load balancing : Distribute incoming requests across multiple servers using load
 balancing. Load balancing evenly distributes the workload and prevents any single
 server from becoming overwhelmed. Load balancers optimize resource utilization
 and improve the efficiency of your infrastructure.
 Database offloading : Reduce the load on your main application server by
 offloading database operations to a separate database server or a specialized
 service. For example, use a CDN for static content caching and a Redis cache for
 dynamic content (data from database) caching. Techniques like database sharding,
 read replicas, or using managed database services can also reduce the load.
 Tradeoff:   Offloading specific tasks to alternate resources helps reduce or
 avoid extra scaling and costs associated with scaling. However, it's important
 to consider the operational and maintenance challenges that might arise from
 offloading. Conducting a comprehensive cost-benefit analysis is crucial when
 selecting the most appropriate offloading techniques for your workload. This
 analysis ensures that the chosen method is both efficient and feasible in
 relation to the anticipated savings and operational complexities.
 Reduce demand
Reducing resource demand means implementing strategies that help minimize resource
 utilization in a workload. Offloading demand shifts demand to other resources.
 Reducing demand decreases demand on the workload. Reducing demand allows you to
 avoid overprovisioning resources and paying for unused or underutilized capacity. You
 should use code-level design patterns to reduce the demand on workload resources. To
 reduce demand through design patterns, follow these steps:
 Understand design patterns : Familiarize yourself with various design patterns that
 promote resource optimization.
 Analyze workload requirements : Assess the specific requirements of your workload,
 including its expected demand patterns, peak loads, and resource needs.
 Select appropriate design patterns : Choose the design patterns that align with your
 workload's requirements and objectives. For example, if your workload experiences
 fluctuating demand, event-driven scaling and throttling patterns can help manage
 the workload by dynamically allocating resources. Apply the selected design
 patterns to your workload architecture. You might need to separate workload
 components, containerize applications, optimize storage utilization, and more.
 Continuously monitor and optimize : Regularly evaluate the effectiveness of the
 implemented design patterns and adjust as needed. Monitor resource usage,
 performance metrics, and cost optimization opportunities.
 By following these steps and using appropriate design patterns, you can reduce
 resource demand, optimize costs, and ensure the efficient operation of their workloads.
 Use these design patterns to reduce demand:
 Cache aside : The pattern checks the cache to see if the data is already stored in
 memory. If the data is found in the cache, the application can quickly retrieve and
 return the data, reducing the need to query the persistent data store.
 Claim check : By separating data from the messaging flow, this pattern reduces the
 size of messages and supports a more cost-effective messaging solution.
 Competing consumers : This pattern efficiently handles items in a queue by applying
 distributed and concurrent processing. This design pattern optimizes costs by
 scaling that is based on queue depth and setting limits on maximum concurrent
 consumer instances.
 Compute resource consolidation : This pattern increases density and consolidates
 compute resources by combining multiple applications or components on shared
infrastructure. It maximizes resource utilization, avoiding unused provisioned
 capacity and reducing costs.
 Deployment stamps : The use of deployment stamps provides several advantages,
 such as geo-distributing groups of devices, deploying new features to specific
 stamps, and observing cost per device. Deployment stamps allow for better
 scalability, fault tolerance, and efficient resource utilization.
 Gateway offloading : This pattern offloads request processing in a gateway device,
 redirecting costs from per-node resources to the gateway implementation. Using
 this design pattern can result in a lower cost of ownership in a centralized
 processing model.
 Publisher/subscriber : This pattern decouples components in an architecture,
 replacing direct communication with an intermediate message broker or event bus.
 It enables an event-driven approach and consumption-based billing, avoiding
 overprovisioning.
 Queue-based load leveling : The pattern buffers incoming requests or tasks in a
 queue. The buffering smooths out the workload and reduces the need for
 overprovisioning of resources to handle peak load. Incoming requests are
 processed asynchronously to reduce costs.
 Sharding : This pattern directs specific requests to a logical destination, allowing
 optimizations with data colocation. Sharding can lead to cost savings by using
 multiple instances of lower-spec compute or storage resources.
 Static content hosting : This pattern delivers static content efficiently by using a
 hosting platform designed for this purpose. It avoids the use of more expensive
 dynamic application hosts, optimizing resource utilization.
 Throttling : This pattern puts limits on the rate (rate limiting) or throughput of
 incoming requests to a resource or component. It helps inform cost modeling and
 can be tied directly to the business model of the application.
 Valet key : This pattern grants secure and exclusive access to a resource without
 involving more components, reducing the need for intermediary resources and
 improving efficiency.
 Defining an upper limit on the amount that you're willing to spend on a particular
 resource or service is one way to control supply. It's an important strategy for
 Control supply
controlling costs and ensuring that expenses don't exceed a certain level. Establish a
 budget and monitor the spending to ensure it stays within the defined amount. You can
 use cost management platforms, budget alerts, or tracking usage and spending
 patterns. Some services allow you to throttle supply and limit rates, and you should use
 those features where helpful.
 Controlling supply refers to defining an upper limit on the amount that you're willing to
 spend on a particular resource or service. It's an important strategy because it helps
 control costs and ensures that expenses don't exceed a certain level. Establish a budget
 and monitor the spending to ensure it stays within the defined threshold. You can use
 cost management platforms, budget alerts, or tracking usage and spending patterns.
 Some services allow you to throttle supply and limit rates, and you should use those
 features where helpful.
 Tradeoff : Stricter limits might result in missed opportunities to scale when
 demand increases, potentially impacting user experience. It could cause shutdowns
 or unable to respond to load. It's important to strike a balance between cost
 optimization and ensuring that you have sufficient resources to meet your business
 needs.
 Evaluating scale-out versus scale-up : Azure provides a test environment where you can
 deploy and test different scaling configurations. By using the actual workload data or
 proxy data, you can simulate real-world scenarios and measure the effects on costs.
 Azure offers tools and services for performance testing, load testing, and monitoring,
 which can help you evaluate the cost effectiveness of scale out versus scale up options.
 Azure provides cost management recommendations through various tools and services,
 such as the   Azure Advisor . These recommendations analyze your usage patterns,
 resource utilization, and scaling configurations to provide insights and suggestions for
 optimizing costs.
 Azure Load Testing   is a fully managed load-testing service that generates high-scale
 load. The service simulates traffic for your applications, regardless of where they're
 hosted. Developers, testers, and quality assurance (QA) engineers can use load testing to
 optimize application performance, scalability, or capacity.
 Optimizing autoscaling : Many Azure compute services support deploying multiple
 identical instances, and rapidly tuning the scaling thresholds and policies. Azure
 provides autoscaling capabilities that allow you to automatically adjust the number of
 Azure facilitation
instances or resources based on workload demand. You can define scaling rules and
 thresholds to trigger scale-out or scale-in actions. By using autoscaling, you can
 optimize resource allocation and cost efficiency by dynamically scaling resources based
 on actual demand.
 Azure maintains a list of   subscription and service limits.   There’s a general limit to the
 number of instances of a resource you can deploy in each resource group with some
 exceptions. For more information, see   Resource instance limits per resource group.
 Optimizing demand and supply : Azure Monitor provides insights into the performance
 and health of your applications and infrastructure. You can use Azure Monitor to
 monitor the load on your resources and analyze trends over time. By using metrics and
 logs collected by Azure Monitor, you can identify areas where scaling adjustments might
 be needed. This information can guide the refinement of your autoscaling policy to
 ensure it aligns with the nonfunctional requirements and cost optimization goals.
 Offloading supply : Azure has a modern cloud Content Delivery Network (CDN)
 called   Azure Front Door   and caching services ( Azure Cache for Redis   and   Azure
 HPC Cache ). The CDN caches content closer to the end-users, reducing network
 latency and improving response times. Caching stores a copy of the data in front
 of the main data store, reducing the need for repeated requests to the backend. By
 using CDN and caching services, you can optimize performance and reduce the
 load on servers for potential cost savings.
 Controlling supply : Azure also allows you to set resource limits for your cloud
 workload. By defining resource limits, you can ensure that your workload stays
 within the allocated resources and avoid unnecessary costs. Azure provides various
 mechanisms for setting resource limits such as quotas, policies, and budget alerts.
 These mechanisms help you monitor and control resource usage.
 API Management   can rate limit and throttle requests. Being able to throttle
 incoming requests is a key role of Azure API Management. Either by controlling the
 rate of requests or the total requests/data transferred, API Management allows API
 providers to protect their APIs from abuse and create value for different API
 product tiers.
 Scale the workload
 Azure Advisor Cost recommendations
 What is Azure Load Testing?
 Azure subscription and service limits, quotas, and constraints
 Related links
Resources not limited to 800 instances per resource group
 What is Azure Front Door?
 What is Azure Cache for Redis?
 What is Azure HPC Cache?
 Advanced request throttling with Azure API Management
 Refer to the complete set of recommendations.
 Cost Optimization checklist
 Cost Optimization checklist
Recommendations for optimizing
 personnel time
 Article   •   11/14/2023
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:13   Optimize personnel time. Align the time personnel spends on tasks with the
 priority of the task. The goal is to reduce the time spent on tasks without
 degrading the outcome. Optimization efforts should include minimizing noise,
 reducing build times, high fidelity debugging, and production mocking.
 This guide describes the recommendations for optimizing personnel time. This
 optimization is a strategic process of maximizing the productivity and efficiency of
 employees that design, implement, and operate the workload during their working
 hours. It involves aligning their skills, strengths, and tasks in a manner that ensures that
 every hour they spend at work is used most effectively. The goal is to eliminate wasted
 personnel potential and capabilities. Failure to optimize personnel time can lead to
 employee burnout, reduced competitive edge, and reduced productivity.
 Definitions
 Term   Definition
 Noise   Irrelevant or misleading information that can distract from actual issues or trends.
 Signal   Meaningful and relevant information that provides insights into the behavior and
 performance of a system or application.
 Technical
 debt
 The accumulated inefficiencies, suboptimal design choices, or shortcuts
 intentionally taken during the development process to deliver code faster.
 Personnel typically create the most significant expense in a workload. Personnel cost
 and value underscore the importance of efficient time management. This guide is about
 maximizing the potential of every hour worked. Given that employees can't work all day
 and night, the emphasis is on ensuring that each person is more effective within their
 designated hours or equally effective in a reduced timeframe. The goal is to achieve
 better utilization of their time for the benefit of the individual and the workload.
 Key design strategies
Setting personnel time optimization targets is a process of establishing clear,
 measurable goals. These targets serve as guidelines for desired improvements in tasks
 and functions. You can use these benchmarks to evaluate outcomes against the targets.
 First, define the metrics for measuring the success of personnel time optimization
 efforts. Determine the specific objectives that you want to achieve through optimization.
 Example objectives might be to reduce time spent on administrative tasks or to reduce
 the time it takes to respond to customer inquiries. To set targets for personnel time
 optimization, consider the following strategies:
 Select quantitative metrics : Choose metrics that align with your objectives and can
 be measured accurately. Consider metrics like time saved, productivity increases,
 efficiency improvements, and task completion time.
 Gather qualitative metrics : In addition to quantitative metrics, gather feedback
 from personnel to measure their satisfaction with their roles. This feedback can
 provide valuable insights into the effects of personnel time optimization efforts on
 employee morale and engagement.
 Set targets : Set realistic and achievable targets for each selected metric. These
 targets should be based on the current performance levels and the desired level of
 improvement.
 Optimizing development involves refining the software development processes to
 achieve greater efficiency. As a result, developers can invest more time in refining
 features, innovating within the constraints of a particular workload, and addressing any
 unique challenges that the workload presents.
 When you design and customize features, keep them lean and simple. Avoid
 unnecessary complexity and configuration options that can increase the time required
 to develop, test, and maintain the workload. Keeping the workload simple and focused
 leads to easier adaptability and optimization over time.
 Set optimization targets
 Optimize development time
 Keep features lean
 Reduce build times
Reducing build times is the process of minimizing the time it takes to compile and
 generate a deployment. Shorter build times enable developers to spend less time
 waiting for builds to finish and allows them to focus on writing code and delivering
 features. Reducing build times also helps ensure that developers receive feedback on
 their code changes more quickly. Quicker feedback allows them to iterate and fix issues
 faster, which supports the Agile development model. Faster build times facilitate more
 frequent builds, enabling teams to adopt Agile development practices like continuous
 integration and continuous delivery (CI/CD). Here are some strategies for reducing build
 times:
 Optimize build configurations : Review the build configuration settings and
 eliminate unnecessary steps or processes that add overhead to the build process.
 Checkpointing builds and combining partial builds with prebuilt builds can help
 reduce build times and improve efficiency. This approach enables you to reuse
 previously built components and build only the necessary parts, which leads to
 faster build times and reduced time investment.
 Parallelize build tasks : Identify tasks that can be run simultaneously and configure
 the build system to run them in parallel. Take advantage of available computing
 resources.
 Use caching : Cache dependencies, intermediate build artifacts, and other reusable
 components to avoid redundant work during subsequent builds.
 Use incremental builds : To avoid unnecessary recompilation, implement techniques
 that allow the build system to rebuild only the parts of the deployment that
 changed since the previous build.
 Distribute the build process : If applicable, distribute the build process across
 multiple machines or build agents to use parallelism and reduce overall build time.
 Optimize infrastructure : Ensure that the build environment has sufficient resources,
 like CPU, memory, and disk I/O, to handle the build.
 By mocking components or services, developers can isolate their code for focused
 testing by simulating dependencies. Mocking enables developers to create specific
 scenarios and edge cases that are difficult or impractical to reproduce in a real
 production environment. It can speed up testing cycles, facilitate parallel work, and
 eliminate troubleshooting dependencies. Here are some approaches to implementing
 production mocking:
 Use production mocking
Mocking frameworks : Use specialized mocking frameworks or libraries that enable
 you to create mock objects, stubs, or fakes to replace dependencies.
 Dependency injection : Design your application to use dependency injection, which
 enables easy substitution of real dependencies with mock objects during testing or
 debugging.
 Service virtualization : Use service virtualization tools or techniques to simulate the
 behavior of external services or APIs. Doing so enables developers to test
 integrations without accessing the real services.
 Configuration-driven mocking : Implement a configuration-driven approach in
 which the application's behavior can be modified via configuration settings or flags
 to enable mocking as needed.
 Dynamic and conditional mocking : Design the application to support dynamic and
 conditional mocking, which enable developers to switch between real and mock
 components depending on specific conditions or scenarios.
 The goal is for developers to get fast feedback on changes. Make necessary technology
 changes to improve the development experience.
 Containerization : Consider containerizing the workload to run locally. Containers help
 developers replicate the production environment locally and test their changes quickly.
 They enable faster iteration and debugging, which leads to a more efficient
 development process. Containers also provide a consistent and isolated environment for
 running the application. Finally, they enable easy scaling and deployment of the
 application.
 Developer workstations : An optimal developer workstation should have a suitable
 integrated development environment (IDE). A good developer workstation boosts
 developer efficiency, reducing the time and resources needed for various tasks. A good
 IDE provides code completion and syntax highlighting tailored to the programming
 language. It should also support version control like Git. A well-equipped IDE enables
 developers to pinpoint and fix issues quickly during development, which reduces
 debugging time.
 Developer environments : Developers' environments shouldn't be too constrained.
 Developers should have the permissions necessary to complete tasks without undue
 restrictions so they can work efficiently and effectively.
 Optimize the development environment
In general, the closer preproduction environments are to production environments, the
 more time you save. This increased consistency also helps to minimize risk. The closer
 the two environments are, the better you can test and validate the functionality and
 performance of your releases before deploying them to the production environment.
 This similarity in environments helps you identify and address any issues or bottlenecks
 early on, which reduces the risk of problems occurring in the production environment.
 Tradeoff : You need to balance personnel time against resource costs. The
 closer an environment is to the production environment, the more it costs.
 Reusable components and libraries can save developers substantial amounts of time.
 Instead of writing, testing, and debugging code, developers can reuse validated
 components and libraries and develop or fix application features faster. Be sure to
 provide documentation for each component or library. Store the code and
 documentation in a central repository that has version control like GitHub.
 Additionally, use open-source software or libraries from trusted publishers that are
 available in package managers, like NuGet or Maven. These package managers provide
 a centralized and reliable source for accessing and managing libraries. Using trusted
 libraries from package managers can further enhance productivity and reduce the time
 spent on developing and maintaining code.
 Removing technical debt is essential for maintaining a healthy and efficient codebase. By
 following specific standards and implementing mechanisms like quality gates, you can
 effectively address technical debt and improve the overall quality of your code. Here's
 how you can incorporate this guidance into your approach:
 Allocate time to resolve technical debt : Dedicate a portion of your development
 team's time to resolving technical debt. A good starting point is to allocate about
 20% of the team's time specifically to addressing technical debt. The dedicated
 time enables developers to focus on refactoring, code cleanup, and improving the
 overall quality of the codebase.
 Empower the development team : Allow the development team to own the
 prioritization of technical debt resolution. The development team is in the best
 position to identify areas of the codebase that require attention and understand
 Optimize preproduction environments
 Reuse components and libraries
 Remove technical debt
the effects of technical debt on workload functionality. Encourage open
 communication and collaboration within the team to ensure that technical debt is
 addressed effectively.
 Prioritize : Prioritize technical debt items based on their effects on workload
 functionality. Focus on addressing the issues that have the most significant effect
 on the performance, maintainability, and scalability of the workload. By prioritizing
 effectively, you can maximize the effects of your efforts to remove technical debt.
 Removing technical debt is an ongoing process. It requires a proactive approach and
 continuous effort from the development team. By setting and adhering to specific
 standards in the codebase and implementing mechanisms like quality gates, you can
 effectively address technical debt and create a cleaner, more maintainable codebase:
 Set coding standards : Establish clear and specific coding standards that define the
 desired structure, style, and best practices for your codebase. These standards
 should cover areas like naming conventions, code formatting, documentation, and
 error handling. By adhering to these standards, you ensure consistency and
 readability throughout the codebase.
 Implement quality gates : Quality gates are mechanisms that enforce the defined
 coding standards and catch potential issues early in the development process.
 They can include automated code reviews, static code analysis tools, and
 continuous integration pipelines. By integrating quality gates into your
 development workflow, you can identify and address code quality issues before
 they become technical debt.
 Optimizing personnel collaboration is a process of enhancing team dynamics,
 communication, and knowledge-sharing. The goal is to prevent misunderstandings,
 duplicated efforts, and wasted time. It involves breaking down silos, revising
 unnecessary standards, creating shared knowledge repositories, and investing in
 relevant training. Effective collaboration reduces repeated errors and maximizes the
 collective expertise of a team. To optimize personnel collaboration, consider the
 following strategies:
 Eliminate silos : Silos can lead to a lack of shared knowledge and unnecessary
 replication of tasks. Cross-functional collaboration can save time and improve
 results. Break down barriers between departments or teams to promote inter-
 departmental cooperation. Foster cross-departmental meetings, workshops, and
 joint projects. Encourage open communication channels across teams.
 Optimize personnel collaboration
Optimize standards : Unnecessary standards can lead to wasted time and resources
 without contributing to better outcomes. Assess, improve, or eliminate standards
 or protocols that don't add value but increase the workload. Periodically review
 standards and protocols. Get feedback from ground-level employees. If a standard
 doesn't add value, consider eliminating or revising it.
 Create a shared knowledge repository : A shared knowledge base prevents repeated
 mistakes, aids training, and reduces the time spent searching for information.
 Develop a centralized place where all members can access and contribute to
 collective knowledge. Employ knowledge management tools, regularly update the
 repository, and incentivize contributions from team members.
 Invest in training : Make a substantial investment in training for the processes, tools,
 and project. Doing so ensures that a baseline requirement is met before people
 start contributing to the project. Ensure that teams are trained on the established
 standards and processes to enable them to work efficiently and effectively within
 the defined guidelines. Team members should be trained on those standards and
 processes so that they don't waste effort identifying them on their own.
 Optimizing processes involves refining workflows to eliminate unnecessary steps, reduce
 manual effort, and streamline roles and change management. This enhancement
 ensures that tasks are more efficient. Streamlined processes reduce the time and
 resources needed for tasks. The time reduction leads to improved productivity and saves
 money. To optimize processes, consider these recommendations:
 Refine the software development lifecycle (SDLC) approach : Adopting an optimal
 SDLC can help you achieve high quality with less overhead. Assess your current
 SDLC method and consider more efficient alternatives. Explore and adopt
 methodologies like Scrum, Kanban, or Waterfall. Periodically reassess chosen
 frameworks for better efficiency, recognizing that SDLC is inherently collaborative.
 Optimize per role : Defined roles ensure clear responsibilities and expectations and
 increased efficiency. Understand and define the requirements of each role,
 including, for example, developers and solution architects. When you want to
 expand the team, you should know what each role needs in terms of hardware,
 licenses, and access.
 Streamline change management : Positive receptiveness to change ensures
 smoother transitions and better outcomes. Make the process of implementing
 change smooth and accepted. Cultivate a culture of active participation rather than
 Optimize processes
resistance. Promote change adoption via coaching and continuous learning. Adapt
 to change constructively.
 Optimizing workload operational tasks is a process of making job tasks faster and more
 straightforward. The goal is to streamline activities to enhance efficiency and ensure the
 most effective use of resources. This streamlining ensures that tasks are completed with
 fewer errors, distractions, and delays. It conserves personnel time, which leads to faster
 decision-making, reduced troubleshooting durations, and overall improved efficiency
 and cost savings. To optimize operational tasks, consider the following strategies.
 Distinguishing signal from noise is crucial to observability because it enables teams to
 focus on the most critical aspects of their systems and applications. Filtering out noise
 can help teams make informed decisions, troubleshoot problems, and optimize the
 workload faster. Identifying and addressing issues more efficiently and quickly leads to a
 reduction in personnel costs.
 To differentiate signal from noise, you need to define clear objectives and metrics.
 Identify the key performance indicators (KPIs) and metrics that are relevant to your
 workload. Establish thresholds or ranges for each metric to specify normal behavior and
 what should be flagged as an anomaly. Use monitoring tools to collect data and track
 the defined metrics in real time and identify patterns that indicate potential issues or
 areas of improvement.
 Prioritize actionable insights. Focus on insights that point to degradations in the
 workload and prioritize them for further investigation or action. Regularly review and
 update your monitoring strategy based on feedback.
 High fidelity debugging   refers to the ability to accurately diagnose and fix issues in
 software applications. You gain detailed insights into the application's behavior and
 state during runtime. High fidelity debugging is crucial for effective software
 development and troubleshooting. With high fidelity debugging, developers can
 reproduce and analyze issues with greater precision, which reduces the time and effort
 required to fix bugs. An understanding of the application's behavior enables developers
 to make informed decisions faster to improve code quality.
 Optimize operational tasks
 Reduce the noise-to-signal ratio
 Use high fidelity debugging
Use a debugging tool : Use a feature-rich debugger that provides comprehensive
 insights into the application's execution flow, variables, and memory state.
 Enable detailed logging and tracing : Instrument code with logging and tracing
 statements to capture relevant information during runtime. Doing so helps you
 diagnose issues.
 Analyze error messages and stack traces : Carefully examine error messages and
 stack traces to understand the context and sequence of events leading to an issue.
 Improve the efficiency and efficacy of technical support operations. Reducing recurring
 issues saves time and improves user satisfaction. Identify recurring support issues,
 integrate engineering and support teams via support shadowing, and adopt IT classic
 deployment model processes to reduce overall support load.
 Analyzing incidents can prevent recurrence and improve reaction times. Use past
 incidents as learning opportunities for future improvement. Conduct retrospectives to
 analyze incidents, identify improved actions and contact protocols, and enhance system
 observability through comprehensive logs and metrics.
 Standardization reduces errors and rework to ensure consistent quality and cost
 optimization. Strengthen compliance and standardization within your organization.
 Automate compliance checks, and advocate for standardized solutions, architectures,
 and blueprints. To streamline decision-making, minimize choices that don't align with
 organizational constraints or SLAs.
 Better skills lead to increased efficiency and fewer mistakes. Invest in the development
 and improvement of your team's skills. To optimize personnel skills, here are some
 recommendations to consider:
 Upskilling : Ensure that team members have essential cost optimization and
 monitoring skills. Provide sandbox environments for hands-on learning and skill
 Enhance technical support
 Learn from incidents
 Implement robust governance
 Optimize personnel skills
development. Encourage team members to obtain certifications, and promote
 shadowing with experienced colleagues.
 Tools : Proficiency with tools is a key skill for optimizing tasks and gaining valuable
 insights for cost management. Ensure that personnel are proficient with essential
 tools and can adapt to new ones. Prioritize familiarity with key tools, especially
 tools that are related to monitoring. Train personnel to extract meaningful insights
 from data across various layers of the system, emphasizing the link between
 effective monitoring and cost management.
 Aligned expertise : Match employees to tasks based on their skills and expertise.
 Utilize their strengths and allocate tasks accordingly to maximize efficiency.
 Setting optimization targets :   Azure DevOps   provides a suite of tools for defining
 objectives, selecting metrics, and setting targets. It offers features like work item
 tracking, dashboards and reporting capabilities. It also provides source code
 management, continuous integration, continuous delivery, and project management
 features. By using Azure DevOps, teams can automate processes, collaborate effectively,
 and reduce manual effort.
 Optimizing development time : Azure provides various tools and features to optimize
 developer time, including:
 Development environments : Azure offers development environments in multiple
 forms, like Microsoft Dev Box, which provides Windows and Linux VMs on which
 developer tools are installed. Microsoft also provides Docker VMs for containerized
 development and Azure Container Registry, which enables Docker builds.
 Integration with Azure DevOps : Azure integrates with Azure DevOps to enhance
 productivity and streamline development processes.
 IDE integration : Azure provides IDE integration with popular development tools like
 Visual Studio and Visual Studio Code. This integration enables developers to
 seamlessly work with Azure services.
 Standard SDKs and libraries : Azure provides standard SDKs and libraries for all
 Azure services. These SDKs and libraries enable developers to reuse code and
 reduce the time it takes to integrate and implement Azure services.
 Quickstart templates and samples : Azure provides quickstart templates and
 samples that can accelerate the development process.
 Azure facilitation
Package managers and standard libraries : Azure supports package managers and
 provides standard libraries, like the NuGet package manager. They can simplify
 development and help developers reduce the time they spend on implementing
 common functionalities.
 Open-source support : Azure has a strong ecosystem that supports open-source
 technologies, so developers can use existing open-source tools and frameworks to
 optimize their time.
 These features and tools provided by Azure help developers save time and increase
 productivity in their development workflows.
 Optimizing operational tasks : Azure supports infrastructure as code (IaC) capabilities,
 which enable you to define and manage your infrastructure by using code. Doing so
 helps reduce complexity and improves the adaptability of your systems.
 Azure Monitor is a comprehensive monitoring service that provides visibility into the
 performance and health of applications and infrastructure on Azure. You can use it to
 collect telemetry, set up alerts, and gain real-time insights. By using Azure Monitor, you
 can proactively identify and resolve issues. It enables you to reduce the time you spend
 on troubleshooting.
 Azure Automation   provides a way to automate manual, repetitive tasks on Azure. You
 can use it to create and manage runbooks, which are sets of instructions for performing
 specific tasks. By automating routine tasks, you can save time and free up personnel to
 focus on more critical activities.
 Optimizing personnel skills : Microsoft provides a comprehensive suite of   training
 materials and activities. Training is available for developers, architects, and business
 stakeholders.
 Azure DevOps
 Azure Automation
 Microsoft training
 McKinsey & Company: Measure software developer productivity
 Related links
 Community link
Refer to the complete set of recommendations.
 Cost Optimization checklist
 Cost Optimization checklist
Architecture strategies for consolidation
 08/29/2025
 Applies to this Azure Well-Architected Framework Cost Optimization checklist
 recommendation:
 CO:14   Consolidate resources and responsibility. In a workload, determine ways to consolidate
 resources and increase density. Outside a workload, use existing centralized resources and
 services, so you can consolidate workload responsibilities.
 This guide describes the recommendations for consolidating resources and responsibilities to
 optimize workload costs. Consolidating resources is a nuanced task that differs from simply
 eliminating waste. Consolidation involves combining components of a workload, such as
 servers, databases, applications, and responsibilities.
 Consolidation can reduce redundant resources and licenses, and increase density. Look for
 opportunities to consolidate your workload responsibilities. Use centralized resources or teams
 to optimize costs. If you don't consolidate resources and responsibilities by using shared
 resources and optimizing economies of scale, you might miss opportunities for cost savings.
 Definitions
 Term   Definition
 Centralized
 resource
 A shared resource that multiple components use, rather than each component having
 its own dedicated resource.
 Change control   A structured methodology for managing and implementing changes.
 Consolidate   The act of combining components to optimally meet workload requirements.
 Resource
 density
 A measure of logical separation within a resource. Increased density typically equates to
 higher utilization due to the collocation of disparate components, consumers, or
 environments.
 The primary objective of consolidation is optimization, not reduction. Consolidation involves
 restructuring workloads, resources, and team roles to achieve maximum cost efficiency. Unlike
 optimizing component costs , consolidation is a process that requires careful consideration.
 Almost every consolidation effort has tradeoffs and potential risks but can significantly reduce
 costs. It's important to analyze the potential benefits and associated tradeoffs. All consolidation
 ﾉ   Expand table
 ﾉ   Expand table
strategies follow these steps:
 1.   Assessment : Perform a thorough evaluation to identify areas where consolidation might
 be advantageous.
 2.   Identification and evaluation : Pinpoint and assess potential consolidation targets to
 determine whether potential cost benefits and tradeoffs justify the effort of consolidating.
 3.   Communication and implementation : If you determine that consolidation is beneficial,
 announce the impending changes and apply them.
 Consolidating resources involves combining resources within a workload. You can collocate
 functionalities or consumers. For example, you might consolidate three web servers into a
 single server or three databases into a single database server. You might consolidate multiple
 firewalls into a single firewall that serves multiple environments.
 The aim is to increase resource density, so you can maximize the cost efficiency of each
 resource. Expand the use of a resource and minimize resource redundancy.
 Common types of services that you can consolidate include application platforms, databases,
 network appliances, gateways, and distributed denial-of-service (DDoS) protection. To
 consolidate resources within a workload, consider the following recommendations:
 Assess the workload resources.   Assess the existing workload and its resource utilization.
 Analyze factors such as CPU usage, memory usage, storage capacity, and network bandwidth.
 Identify areas in which consolidation might be beneficial. Consolidation might involve
 optimizing resource allocation, eliminating redundant or underutilized resources, or
 reconfiguring the workload to run more efficiently. Consider factors such as workload
 dependencies, performance requirements, and scalability.
 Identify a consolidation target.   Choose a resource to consolidate. It can be an existing
 resource or a new resource created within the workload. Identify existing resources that you
 might use for consolidation. For example, you might have servers that can accommodate some
 of the workload components. If no existing resources meet the consolidation requirements or if
 it's more beneficial to consolidate a new resource, consider creating a new resource.
 Evaluate the consolidation viability.   Ensure functional and technical requirements, such as
 CPU, memory, and growth, support consolidation. Avoid compromising requirements like
 performance, reliability, and security. For example, don't create an undesired cross-regional
 dependency or consolidate resources across preproduction and production environments.
 Consolidate resources
Estimate the cost.   Determine the effort and potential complications of consolidation. You
 should calculate costs, including resource, licensing, and operational expenses. Consider the
 implications, such as potential challenges in resource monitoring due to consolidation.
 Communicate and coordinate with your team.   Ensure that you inform all stakeholders about
 upcoming changes and necessary actions that they need to take. Coordinate with teams to
 avoid conflicts and ensure a smooth implementation.
 Risk : Consider the effects of resource density, such as noisy neighbors, scale-unit
 effects, and reduced redundancy. Resource consolidation is often too risky for mission-
 critical and business-critical workload flows.
 Tradeoffs :
 Resource consolidation reduces isolation and can create a noisy neighbor scenario in
 a workload. Find other ways to implement logical isolation and increased capacity for
 the hosting environment. For example, increase firewall capacity if it supports
 multiple workloads.
 Consolidation eliminates segmentation and can increase security risk, which makes it
 easier for attackers to move horizontally. It also makes some compliance standards
 hard to achieve. Prioritize compliance over consolidation.
 Resource consolidation results in less redundancy. Carefully plan to ensure that you
 have the proper amount of reliability in the workload.
 The goal of consolidating workload responsibilities is to reduce the workload team's
 responsibilities. It’s a strategic cost optimization effort that requires organizational awareness
 and collaboration outside the workload team.
 There are two principal ways to consolidate your workload team's responsibilities. You can use
 external shared or centralized resources and not run that resource in the workload
 environment. You can also offload workload responsibilities to other teams in your
 organization, so your team isn't directly responsible for those tasks or personnel.
 External centralized resources refer to shared resources outside the workload environment. For
 example, an organization might have a centralized gateway that serves multiple workloads. The
 Consolidate responsibilities
 Use external centralized resources
goal of external centralized resources is to minimize duplication and overhead. Instead of
 having a dedicated resource for your workload, you can use a shared resource to optimize
 costs. Consider the following recommendations:
 Assess the workload resources . Evaluate the current state of the workload, and identify
 areas in which consolidation might be beneficial.
 Find external opportunities . Survey your organization for pre-existing centralized
 resources. These resources might be potential solutions for your workload. For example,
 you can use a shared security information and event management (SIEM) instead of
 setting up an independent SIEM tool.
 Consider change control . Understand the process of managing changes to the centralized
 resource. Consider the approval workflow, testing protocols, and deployment methods.
 Analyze potential challenges if you reduced control of resource modifications.
 Estimate the cost . Before you implement centralized resources, clearly quantify the
 expected savings against the costs that are associated with a transition. Weigh the cost-
 saving benefits against risks to make an informed decision.
 Communicate and coordinate with your team . Establish a mechanism for continuous
 feedback among teams to address concerns, improve collaboration, and refine processes.
 Document and track changes . Maintain detailed documentation of all approved changes,
 including their scope, implementation steps, and associated risks or issues. Use a
 centralized system or change-management tool to track and monitor the status of
 changes throughout their lifecycle.
 Tradeoff : Over-consolidation can result in resource contention, which can lead to
 performance issues. Consolidation might limit the flexibility and agility of individual teams
 and workloads because they must adhere to centralized standards that can inhibit
 customization.
 Offloading workload responsibilities to external teams refers to using expert centralized teams
 that perform specialized services such as a security operations team. You can offload
 responsibilities to existing teams to help optimize costs and delegate expertise for specific
 functions.
 Evaluate team skills . Assess the current skill set of your team. Identify skill gaps or areas in
 which a centralized team optimizes costs.
 Offload responsibilities to external teams
Find available opportunities . Explore your organization for available services, such as the
 services of a security operations team. Ensure that the centralized team can
 accommodate the added responsibilities without compromising quality.
 Consider change control . Familiarize yourself with how the centralized team handles
 changes, like approval workflows, testing protocols, and deployment strategies.
 Determine potential challenges that might arise if you have less direct control of these
 functions.
 Communicate and coordinate with your team . Ensure that teams are familiar with each
 other's processes, tools, and expectations. Consider a phased transition or pilot period to
 ease the shift and identify potential challenges early.
 Document and track changes . Maintain detailed documentation of all approved changes,
 including their scope, implementation steps, and associated risks or issues. Use a
 centralized system or change-management tool to track and monitor the status of
 changes throughout their lifecycle.
 Density support : Many Azure services support increased resource density. The following table
 shows a sampling of these services.
 Azure service   Segmentation control
 Azure Front Door   Customer domains and URL paths
 Azure Firewall   Network and application rules
 Azure Application Gateway   Listeners, URL path-based routing
 API Management   API policies
 Azure Kubernetes Service (AKS)   Namespaces, node pools
 Azure App Service   Multiple web apps and APIs on an App Service plan
 Azure SQL Database   Multiple databases on a server
 Resource observability:   Azure Monitor   provides a centralized platform for monitoring and
 managing the performance and health of your Azure resources. You can collect and analyze
 telemetry data, set up alerts, and gain insight into resource utilization and opportunities for
 consolidation.
 Azure facilitation
 ﾉ   Expand table
Log Analytics provides centralized log management and analysis. You can collect, analyze, and
 visualize log data from various Azure resources, which helps to identify issues, troubleshoot
 problems, and gain operational insight.
 Centralized network management:   Azure Virtual Network Manager IP address management
 provides centralized IP planning and allocation across complex virtual network environments.
 This consolidates IP management responsibilities and prevents resource conflicts across
 multiple subscriptions and virtual networks. Centralized management reduces operational
 overhead by providing visibility and control over IP allocation, essential for managing large
 enterprise environments with hundreds of virtual networks.
 Azure Monitor
 Recommendations for optimizing component costs
 Refer to the complete set of recommendations.
 Related links
 Cost Optimization checklist
 Cost Optimization checklist
Operational excellence quick links
 Apply operational excellence guidance to your workload to ensure workload quality through
 standardized processes and team cohesion.
 Learn key points
 ｆ   QUICKSTART
 Design principles
 Checklist
 Tradeoffs
 Maturity model
 Operational excellence patterns
 Azure Well-Architected Review assessment
 ｄ   TRAINING
 Operational excellence
 ｑ   VIDEO
 Achieve Operational Excellence
 Review design principles
 ｐ   CONCEPT
 Embrace DevOps culture
 Establish development standards
 Evolve operations with observability
 Automate for efficiency
 Adopt safe deployment practices
 Start with the fundamentals
ｃ   HOW-TO GUIDE
 Start with a DevOps culture
 Formalize operational tasks
 Formalize software development and management
 Standardize tools and processes
 Use safe deployment practices (SDP)
 Use automation
 ｃ   HOW-TO GUIDE
 Automate pragmatically
 Design for automation
 Ship safely and support what you ship
 ｃ   HOW-TO GUIDE
 Design for observability
 Use infrastructure as code
 Design a reliable workload supply chain
 Design an incident response strategy
 Explore related resources
 ｉ   REFERENCE
 Azure Advisor: Operational excellence recommendations
 DevOps resource center
 Azure DevOps
 GitHub
 Azure Resource Manager
Terraform on Azure
Operational Excellence design principles
 Article   •   05/06/2025
 At the core of the Operational Excellence pillar are DevOps practices that   ensure workload
 quality through standardized workflows and team cohesion . This pillar defines operating
 procedures for   development practices, observability, and release management . The goal is to
 minimize process variance, chances of human error, and disruption to customers. To assess
 your operational health, start with these questions:
 Do you execute operations with discipline?
 Are customers using the workload with maximum predictability?
 How do you learn from experience and collected data to drive continuous improvement?
 Workload operations can devolve into chaotic practices when there's no clear ownership or
 leadership. In this type of environment, teams often resort to methods that are executed with
 high effort and produce low outcomes, which leads to poor user experience. These approaches
 meet only short-term goals. Long-term benefits are realized through   continuous evaluation
 and strategic investments .
 The design principles provide guidelines for operational strategies that must be considered to
 address the underlying causes and not just treat symptoms . Start with the recommended
 approaches, and then observe what works and what doesn't to identify areas of improvement.
 After you set your strategy, continue to drive action by using the   Operational Excellence
 checklist .
 The operational requirements of a workload are as important as its business requirements.
 Efficient processes ensure the workload achieves business outcomes within the constraints of
 compliance, whether that compliance is organizational or external. The key is to find
 repeatability with consistency.
 The goals of the Operational Excellence pillar are   to do the right thing, to do it the right way,
 and to solve the right problems as a team .
 If you meet these goals, workloads will run reliably and predictably even during times of
 change.   Inability to fulfill operational requirements can lead to failed deployments ,
 inconsistent user experience, and added costs that could have been avoided through proper
 planning and streamlined execution.
 Embrace DevOps culture
 ﾉ   Expand table
Empower development and operations teams to continuously improve their system design
 and processes by working together with a mindset of collaboration, shared responsibility, and
 ownership.
 DevOps is a community of practice where diversity of perspective and skills drives toward one
 mission. Teams must   foster a collaborative environment of shared knowledge   instead of
 siloed learning. Use shared functions to strive to overcome resource constraints.
 A good DevOps culture thrives on shared responsibility. Development and operations teams
 should align their goals and priorities with the expectations of their customers and keep
 business focus in mind. The development team should involve the operations team in the
 feedback loop so the improvements are driven upstream and other teams benefit equally.
 Conversely, operations teams are responsible for making the development team successful in
 their business outcomes by sharing resources and feedback that are relevant to the workload.
 At the same time, DevOps practices   apply clear lines of ownership and accountability to each
 team . Regardless of where the application runs, the workload team is responsible for that
 application.
 DevOps optimizes operational tasks so that they're effective but not burdensome. To reap the
 full benefit of DevOps, the culture should optimize processes through technology and have
 processes for people in the organization to promote transparent communication.
 Approach   Benefits
 Use common systems and tools   that promote a
 collaborative environment for communication and
 tracking progress.
 Common tools and processes enable   transparent
 communication . Both development and operations
 teams benefit from situational awareness across
 various environments, common support issues, and
 overall challenges and wins.
 Teams will already be familiar with existing
 escalation paths if there's an incident.
 A shared backlog makes priorities, such as working
 on new features or fixing bugs, clear.
 Build a   continuous learning and experimentation
 mindset   throughout the development cycle.
 Support knowledge sharing   across teams and
 maintain documentation for reuse.
 Through experimentation mechanisms, such as A/B
 testing and developing proofs of concept, you can
 encourage innovation while keeping costs low.
 Share knowledge through collaboration that makes
 the team proficient in design approaches, tooling,
 ﾉ   Expand table
Approach   Benefits
 Conduct blameless analysis and debrief post-
 release and/or post-incident reviews.
 and processes.
 Doing retrospectives after a project helps   identify
 areas for improvement   and celebrate success.
 Adopt proven industry agile practices   that focus
 on action optimization.
 Look for   opportunities to "shift left"   in operations
 for manual and automated processes, deployment
 and quality assurance practices, and observability.
 Agile development practices lead to shorter release
 lifecycles, which are an indicator of business value.
 Detecting, resolving, and thereby preventing issues
 earlier is often less intrusive to the process.
 Set standards for all development and
 operational procedures and review and validate
 them at a regular cadence .
 These procedures include routine tasks, out-of-
 band processes, emergency drills and situations,
 choice of tooling, monitoring procedures, skilling
 plans, and even communication with stakeholders
 and customer disclosures.
 Be intentional and explicit about your decisions .
 Standards add predictability to operations and
 make processes and practices scalable. Validating
 standards is a great way to draw points of
 improvement.
 Be prepared for emergency and recovery situations
 by conducting regular drills.
 Execute with precision and enable governance to
 prevent anomalies   that lead to risks.
 Take advantage of centralized operations teams
 with   specialized skills   and breadth of experience.
 There's a cost benefit to using shared resources
 both for operations and resources.
 Although you own your workload, the centralized
 team helps you with cross-functional skills, such as
 incident management, a proactive perspective on
 monitoring, and outsourcing expertise with trust.
 Optimize productivity by standardizing development practices, enforcing quality gates, and
 tracking progress and success through systematic change management.
 The development team is responsible for addressing workload issues prior to release with
 minimal friction. Be mindful of developer efficiency and   optimize for fast turnaround cycles ,
 from coding to testing results. Implement effective and right-sized processes that plan and
 standardize technical activities and also drive consensus within the team and the stakeholders.
 Establish development standards
 ﾉ   Expand table
Approach   Benefits
 Document workload features   and capture customer
 benefits.
 Derive   scope and detailed functional and
 nonfunctional requirements   of the architecture.
 Create sizing estimation models   to report on scope
 and cost of the tasks involved.
 Good specifications   cut operational costs and
 chances of failure   by supporting more productive
 and streamlined development cycles.
 Developers understand the   technical design,
 goals, and completion criteria   before they start
 the coding cycle.
 Good documentation facilitates repeatable
 communication   and   onboarding   of new team
 members.
 Use an   industry standard software development
 methodology that's appropriately tuned   for the
 needs of your workload and team size.
 Maintain a backlog that's shared among all roles .
 Adoption of a well-known methodology   sets the
 rhythm of the project . It removes process
 ambiguities by giving team members clear
 expectations and accountability.
 By tracking against a common list,   tasks can be
 refined and prioritized   with standard practices.
 The project will have better chances of being
 delivered on time.
 Standard methodologies help with   risk
 management . With granular milestone reviews,
 developers can address potential issues before
 they become showstoppers.
 Use unified source control   for all code, scripts,
 deployment templates, pipeline definitions, and
 related documentation.
 The branching strategy must support friction-free
 release of independent and interdependent features,
 bug fixes, and hotfixes.
 Use shared knowledge across the organization to
 build your branching strategy and deployment
 processes.
 Proper use of source control is crucial in
 supporting   concurrent changes   and versioning.
 Maintain a repeatable workflow for releasing
 changes of various sizes and risks, conduct peer
 reviews as part of the process, and keep an audit
 trail.
 Have   quality assurance   processes that emphasize
 testing early in the development lifecycle.
 Include all artifacts for planned test procedures ,
 including application components, infrastructure,
 and data plane operations that are part of a feature
 release or update.
 Quality assurance ensures that functional and
 nonfunctional requirements were met with
 confidence, which leads to positive customer
 impact.
 Having test plans ensures quality and
 completeness and takes possible failure cases into
 ﾉ   Expand table
Approach   Benefits
 Treat artifacts as immutable when they're promoted
 through environments, gaining confidence each
 time they pass through a quality gate.
 Where practical, automate routine checks.
 consideration.
 With quality gates, you can enforce best practices
 to reduce risks.
 Immutability brings confidence because it ensures
 the system that you test is exactly what you
 release.
 Testing cycles efficiently block progress unless
 quality criteria are met.
 Drive consistency by using   style guides and tools ,
 which enforce   conventions , and adopt a   common
 tool chain   for development, testing, and
 communication with stakeholders.
 Technology standards for developers should
 necessitate implementation   of patterns , API design,
 logging, exception handling, and other processes .
 Consistency in code drives readability and easier
 maintenance. It also reduces complexity and
 enables code reuse.
 Common tooling and conventions also help teams
 optimize processes without the need to address
 one-off choices.
 Consistently and deliberately insist on developer
 documentation of code as its written.
 Clear code documentation ensures that logic and
 functionality are easily understood when old code
 needs to be revisited or when development teams
 rotate.
 Report progress and trends   to measure efficiency.   Trends in bugs, failed updates, time to deploy,
 feedback loops, and other metrics are published,
 and that drives improvements.
 Gain visibility into the system, derive insight, and make data-driven decisions.
 Build a culture that continuously   improves quality by monitoring the workload   and taking all
 the pillars of the Azure Well-Architected Framework into consideration. Enable the team and
 stakeholders to make both short-term and long-term decisions across many facets by
 providing the necessary data, statistics, and trends. Learn from your data and drive
 improvements.
 Operations built for the purposes of observability are key in proactive maintenance of the
 application, quality and security assurance, capacity planning, and product management.
 Evolve operations with observability
 ﾉ   Expand table
A crucial aspect of monitoring is application   using health modeling to help you anticipate
 issues before they become incidents   and affect customer experience. Efficient monitoring
 reduces reactive cycles spent on incident management.
 Approach   Benefits
 Build a monitoring system with its own stack and
 flows .
 Treat the monitoring system as a dimension of the
 workload that's decoupled from its utility. The
 stack must cover all layers, including infrastructure,
 application health, and build and release processes.
 Capturing or sampling business data   is out of
 scope for observability implementations.
 Decouple monitoring and workload stacks to
 separate functional requirements and
 observability requirements   and make independent
 evolution possible. Changes in code shouldn't
 affect monitoring, and vice versa.
 Because observability requirements are separate
 from functional requirements,   business data   won't
 be disrupted   by monitoring configuration changes
 or outages.
 Drive consistency   in the collection process for each
 type of data source .
 Standardize instrumentation in code by using
 industry standards for telemetry, collection of
 infrastructure metrics, and tooling.
 Consistency prevents variance in sensing and
 measurement because familiarity across similar
 resources   reduces time spent correlating and
 analyzing data . You have a holistic perspective to
 anticipate issues.
 Emit telemetry   from application code that
 correlates the key points of the execution flow and
 gives an end-to-end view at different levels of
 granularity.
 Prioritize actions based on the severity level, and
 understand the context given its verbosity. This
 information is crucial for troubleshooting purposes.
 Own the responsibility of emitting and collecting
 data , even when data sinks are shared by multiple
 teams and managed by central teams.
 By localizing monitoring data to the workload
 environment, the team can access logs and metrics
 to address workload concerns.
 Collect   just enough data   and retain it for   just
 enough time .
 Consider the cost tradeoffs associated with logging
 and storing data.
 Intentional data collection helps you   optimize
 financial and operational costs   associated with
 collecting more data than you need.
 Minimize the noise and avoid intensive
 computation   during analysis, and reduce the cost
 of storing data that you no longer need.
 ﾉ   Expand table
Approach   Benefits
 Make a distinction between the different
 monitoring signals : profiles, logs, metrics, and
 traces. Use each signal for the right purpose.
 Prioritize the   use of metrics to trigger actions   that
 rely on numeric measurements.
 Use   profiles to get lower-level visibility , such as
 memory allocation, into the system.
 Reserve the   use of logs and traces to provide
 context   for flows and dependencies.
 By using the signals for the right purposes, you can
 prevent inefficient implementation of the
 monitoring system.
 For example, using logs for actions requires
 parsing. You might be able to achieve the same
 goals faster with metrics.
 Aggregate and visualize data   in dashboards to
 present monitoring data that's catered to
 audiences and keeps the business context in mind.
 Use   situational dashboards   for surfacing data to
 drive awareness among the stakeholders.
 Use operational dashboards and workbooks   with
 drill-down capabilities for operator activities like
 incident response. Frequently refresh the
 dashboards and provide granular data.
 With visualizations, you can analyze trends, track
 against business targets, and manage incidents.
 Dashboards that are tailored to the interest of the
 customer make interpretation relevant and
 accelerate time to detection and action.
 Make alerts actionable   by notifying the
 accountable roles with standardized descriptions
 and severity levels. Provide information that's
 collated from various sources and track deviations
 from business targets.
 Trigger alerts only for incidents that require
 action .
 Strive for proactive   and thought-provoking alerts
 that initiate actions before a degraded state
 becomes a failure.
 Alerts bring attention to significant events as
 defined by the organization.
 A good alert system identifies actions and severity
 and provides just enough data to drive clarity and
 purpose.   Operators can start on remediation
 without delay .
 Replace repetitive manual tasks with software automation   that completes them quicker, with
 greater consistency and accuracy, and reduces risks.
 Automate for efficiency
 ﾉ   Expand table
The workload might have workflows with processes that involve team members doing
 mundane, repetitive, and time-consuming tasks that don't actually need human intellect.
 Depending on the frequency, you might spend considerable time on these efforts, investing
 more time as the workload grows. Also, these processes are often error-prone due to human
 input.
 Through automation, you save time, effort, and money, and you avoid mistakes.
 Approach   Benefits
 Evaluate all workflows   against criteria that's at the
 right level of complexity, effort, frequency, accuracy,
 timeliness, and lifespan.
 Automate workflows   based on that evaluation and
 prioritize the workflows with the highest expected
 returns.
 Remove redundant workflows   or add value to
 justify human effort.
 You can reinvest team capacity in higher value
 work and increase productivity and consistency.
 Building an inventory of workflows ensures that
 you automate the right tasks. Removing redundant
 tasks reduces complexity and errors.
 Be explicit about your decision when you evaluate
 whether to   build custom tooling or buy software .
 Reserve building automation for highly specialized
 and high-value work.
 By buying off-the-shelf software and taking
 advantage of the support contract, you save on
 maintenance costs.
 By building software, you have more control and
 can cater to use cases that are unique to your
 team and workload. However, there's a cost
 impact.
 Choice of tooling brings a level of standardization
 to your operations. With training, you can achieve
 a uniform level of readiness for adoption.
 Design your workload components to   support
 automation capabilities .
 Avoid the situation where lack of automation in
 your system design promotes the anti-pattern of
 repetitive tasks, slows down growth, and starts
 accumulating technical debt.
 Treat all   automation as a critical dependency   of
 your workload. Adapt to the workload's expected
 growth.
 Your automation tooling is an integral part of your
 workload, and it should adhere to the five Well-
 Architected Framework pillars.
 Design your automation component to withstand
 risks, such as security threats. With applied best
 practices, you can avoid implementation sprawl.
 The workload will continue to operate with a high-
 level guarantee if this dependency is kept
 functional and safe.
 ﾉ   Expand table
Approach   Benefits
 Automate at-scale   by exploring options beyond
 your workload.
 Favor a "design once, run everywhere"   model by
 providing templates and frameworks to onboard
 new projects and promote reuse of existing designs
 and implementations.
 Employ tried and tested methods and reduce
 chances of failure.
 Achieve consistency in deployments by using guardrails that reduce the effect of errors and
 unexpected conditions.
 Build an automated and modular workload supply chain to ensure consistent, predictable, and
 repeatable deployments across all environments. Applying safe practices early ensures
 confidence in production and enables quick recovery if issues reach customers.
 All changes, whether code, configuration, or artifacts, must be deployed with the same level of
 rigor. Testing, monitoring, and versioning are common practices to achieve consistency.
 Approach   Benefits
 Use Infrastructure as Code (IaC)   to
 define the desired state of all
 infrastructure.
 Use a modular and layered approach
 but avoid unnecessary abstractions.
 Align layers with lifecycle needs,
 keeping foundational layers stable.
 IaC enables deployment automation and consistency and serves
 as self-documentation that can be used for tracing. IaC artifacts
 become part of your software development lifecycle, which
 enables testing and quality review processes.
 IaC also helps detect and mitigate configuration drift.
 Prefer small, incremental updates
 that are deployed frequently.
 Smaller updates simplify validation by reducing the number of
 concurrent errors. When multiple defective changes are released
 simultaneously, they can significantly increase the blast radius.
 Deploy every code and infrastructure
 change by using   automated
 pipelines   across all environments.
 Consistent deployment methods reduce errors and variance
 making deployments reliable and repeatable. The deployment
 Adopt safe deployment practices
 ﾉ   Expand table
 ﾉ   Expand table
Approach   Benefits
 process documents itself, and each run creates a record of
 activities.
 Test updates rigorously   throughout
 the development lifecycle, in
 preproduction and production
 environments.
 Early testing catches issues sooner, allows for iterative fixes and
 reduces problems by the time the update is ready for production.
 Having multiple pre-production environments enables various
 types of testing, boosting confidence in a successful production
 release.
 Roll out new features   using
 deployment patterns that allow for
 progressive exposure and gradual
 adoption by users.
 Test for backward and forward
 compatibility.
 Controlled rollout of updates reduces the risk of widespread
 issues from defects. Gradually increasing exposure helps ensure
 compatibility and stability, building confidence in the release.
 Be ready with compensating actions
 to   recover from faulty deployments
 or critical defects   in production.
 Use   automation backed by testing   to
 roll out fixes.
 For emergency updates, have an
 expedited process that's pre-
 approved by stakeholders.
 Having a mitigation plan reduces the duration of potential
 impact.
 You can quickly deploy urgent fixes, like security patches, to get
 users a safe version faster.
 We recommend that you review the Operational Excellence checklist to explore other concepts.
 Next steps
 Operational Excellence checklist
Design review checklist for Operational
 Excellence
 Summarize this article for me
 This checklist presents a set of recommendations to help you build a culture of operational
 excellence. Start with a DevOps approach to integrate specializations from multiple disciplines.
 This approach creates a rigorous design and development practice. This approach leads to
 repeatable, reliable, and safe deployments of infrastructure and code.
 Prioritize human intervention in areas that benefit from it, and incorporate automation in other
 areas. Observability serves operational excellence by monitoring health events and also for
 validating the current workload design and implementation to inform future product
 development.
 If you don't consider tradeoffs and recommendations for operational excellence, your workload
 might be at risk. Carefully consider the points covered in the following checklist to instill
 confidence in your design's success.
 Code   Recommendation
 ☐   OE:01   Define your standard practices to develop and operate your workload.   Align team
 members' specializations with clear practices for designing, deploying, and operating the
 workload to ensure accountability, continuous improvement, and a blameless culture that
 supports learning.
 ☐   OE:02   Use standardization as a way to make routine, ad-hoc, and emergency operations consistent
 and predictable.
 ☐   OE:03   Formalize processes across the full software development lifecycle, from ideation to delivery,
 and make them transparent to the team and stakeholders.
 ☐   OE:04   Enhance software development and quality assurance   by implementing industry-standard
 practices. Ensure clear role definitions and consistent processes by standardizing tools,
 source control, design patterns, documentation, and style guides.
 ☐   OE:05   Use a standardized infrastructure as code (IaC) approach to prepare resources and
 configurations.   Use IaC to ensure consistent styles, modularization, and quality assurance.
 Prefer declarative over imperative approaches when practical.
 Checklist
 ﾉ   Expand table
Code   Recommendation
 ☐   OE:06   Build a workload supply chain that drives changes   through predictable, automated
 pipelines. Ensure these pipelines test and promote changes across all environments and
 quality gates. Incorporate comprehensive testing.
 ☐   OE:07
 OE:07
 Design and implement a monitoring system   to capture and expose telemetry, metrics, and
 logs from your infrastructure and code. Use this data to validate design choices and guide
 future design and business decisions.
 ☐   OE:08   Establish a clear, structured incident management process   with defined roles, documented
 procedures, and architecture designed for rapid detection, diagnosis, and recovery.
 ☐   OE:09   Automate tasks that are repetitive, procedural, and provide a clear return on investment.
 Prefer off-the-shelf automation tools over custom solutions. Apply the Well-Architected
 Framework pillars to the design and implementation of all automation efforts.
 ☐   OE:10   Design and implement automation upfront   for tasks like lifecycle management,
 bootstrapping, and governance. Avoid retrofitting automation later. Simplify your design by
 adopting platform-native automation functionality.
 ☐   OE:11   Clearly define your workload's safe deployment practices.   Focus on small, incremental
 releases with quality gates. Use modern deployment patterns and progressive exposure to
 manage risk. Plan for both routine and emergency deployments.
 We recommend that you review the Operational Excellence tradeoffs to explore other
 concepts.
 Last updated on   02/11/2026

---
## 🔗 Related Context Links

* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
* **WAF README**: [WAF README](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md)
