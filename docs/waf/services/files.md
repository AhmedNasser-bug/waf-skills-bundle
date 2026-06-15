---
title: "Architecture best practices for Azure Files"
date: "11/21/2025"
source_range: "L33677-L35042"
---

# Architecture best practices for Azure Files

> **WAF Reference**: Compiled from [Azure-well-arch.txt](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L33677-L35042)

 Example architecture
 Next steps
Architecture best practices for Azure Files
 09/08/2025
 Azure Files is a Microsoft file storage solution for the cloud. Azure Files provides server
 message block (SMB) and network file system (NFS) file shares that you can mount to clients in
 the cloud, on-premises, or to both. You can also use Azure File Sync to cache SMB file shares
 on a local Windows server and tier infrequently used files to the cloud.
 This article assumes that as an architect, you've reviewed the   storage options   and chosen Azure
 Files as the storage service on which to run your workloads. The guidance in this article
 provides architectural recommendations that are mapped to the principles of the   Azure Well-
 Architected Framework pillars .
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 The   Reliability design principles   provide a high-level design strategy applied for individual
 components, workloads, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the nature of your application
 and the criticality of its components. Extend the strategy to include more approaches as
 needed.
 Reliability
 Workload design checklist
 Use failure mode analysis : Minimize points of failure by considering internal dependencies
 such as the availability of virtual networks, Azure Key Vault, or Azure Content Delivery
 Network or Azure Front Door endpoints. Failures can occur if you need credentials to
 access Azure Files, and the credentials go missing from Key Vault. Or you might have a
 failure if your workloads use an endpoint that's based on a missing content delivery
 network. In these cases, you might need to configure your workloads to connect to an
 alternative endpoint. For general information about failure mode analysis, see
 Recommendations for performing failure mode analysis .
 ＂
 Define reliability and recovery targets : Review the   Azure service-level agreements
 (SLAs)   . Derive the service-level objective (SLO) for the storage account. For example, the
 redundancy configuration that you chose might affect the SLO. Consider the effect of a
 regional outage, the potential for data loss, and the time required to restore access after
 ＂
Recommendation   Benefit
 Configure your storage account for redundancy.
 For maximum availability and durability, configure your
 account with   zone-redundant storage (ZRS) ,   GRS , or   GZRS .
 Limited Azure regions support ZRS for   standard   and   SSD
 (premium)   file shares. Only standard SMB accounts support
 GRS and GZRS. Premium SMB shares and NFS shares don't
 support GRS and GZRS.
 Azure Files doesn't support read-access geo-redundant
 storage (RA-GRS) or read-access geo-zone-redundant
 storage (RA-GZRS). If you configure a storage account to
 Redundancy protects your data against
 unexpected failures. The ZRS and GZRS
 configuration options replicate across
 various availability zones and enable
 applications to continue reading data
 during an outage. For more information,
 see   Durability and availability by outage
 scenario   and   Durability and availability
 parameters .
 an outage. Also consider the availability of internal dependencies that you identified as
 part of your failure mode analysis.
 Configure data redundancy : For maximum durability, choose a configuration that copies
 data across availability zones or global regions. For maximum availability, choose a
 configuration that allows clients to read data from the secondary region during an outage
 of the primary region.
 ＂
 Design applications :   Design your applications   to seamlessly shift so that they read data
 from a secondary region if the primary region is unavailable. This design consideration
 only applies to geo-redundant storage (GRS) and geo-zone-redundant storage (GZRS)
 configurations. Design your applications to properly handle outages, which reduces
 downtime for customers.
 ＂
 Explore features to help you meet your recovery targets : Make files restorable so that
 you can recover corrupted, edited, or deleted files.
 ＂
 Create a recovery plan : Consider data protection features, backup and restore operations,
 or failover procedures. Prepare for potential   data loss and data inconsistencies   and the
 time and cost of failing over . For more information, see   Recommendations for designing a
 disaster recovery strategy .
 ＂
 Monitor potential availability problems : Subscribe to the   Azure Service Health
 dashboard   to monitor potential availability problems. Use storage metrics and
 diagnostic logs in Azure Monitor to investigate alerts.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 use RA-GRS or RA-GZRS, the file shares are configured and
 billed as GRS or GZRS.
 Before you initiate a failover or failback, check the value of
 the   last synchronization time   property to   evaluate the
 potential for data loss . This recommendation applies only
 to GRS and GZRS configurations.
 This property helps you estimate how
 much data you might lose if you initiate an
 account failover.
 All data and metadata that's written before
 the last synchronization time is available on
 the secondary region, but you might lose
 data and metadata that's written after the
 last synchronization time because it's not
 written to the secondary region.
 As a part of your backup and recovery strategy,   enable soft
 delete   and   use snapshots   for point-in-time restore.
 You can use   Azure Backup   to back up your SMB file shares.
 You can also use Azure File Sync to back up on-premises
 SMB file shares to an Azure file share.
 Azure Backup also allows you to do a vaulted backup of
 Azure Files to protect your data from ransomware attacks
 or source data loss due to a malicious actor or rogue
 admin. By using vaulted backup, Azure Backup copies and
 stores data in the Recovery Services vault. This creates an
 offsite copy of data that you can retain for up to 99 years.
 Azure Backup creates and manages the recovery points as
 per the schedule and retention defined in the backup
 policy.   Learn more .
 Soft delete works on a file share level to
 protect Azure file shares against accidental
 deletion.
 Point-in-time restore protects against
 accidental deletion or corruption because
 you can restore file shares to an earlier
 state. For more information, see   Data
 protection overview .
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals by
 applying approaches to the technical design of your file storage configuration.
 Security requirements and recommendations vary depending on whether your workload uses
 the SMB or NFS protocol to access your file shares. So the following sections have separate
 design checklists and recommendations for SMB and NFS file shares.
 As a best practice, you should keep SMB and NFS file shares in separate storage accounts
 because they have different security requirements. Use this approach to provide your workload
 Security
with strong security and high flexibility.
 Start your design strategy based on the   design review checklist for Security . Identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Workload design checklist for SMB file shares
 Review the security baseline for Azure Storage : To get started,   review the security
 baseline for Storage .
 ＂
 Consider using network controls to restrict ingress and egress traffic : You might be
 comfortable exposing your storage account to the public internet under certain
 conditions, like if you use identity-based authentication to grant access to file shares. But
 we recommend that you use network controls to grant the minimum required level of
 access to users and applications. For more information, see   How to approach network
 security for your storage account .
 ＂
 Reduce the attack surface : Use encryption in transit and prevent access over non-secure
 (HTTP) connections to reduce the attack surface. Require clients to send and receive data
 by using the latest version of the Transport Layer Security (TLS) protocol.
 ＂
 Minimize the use of storage account keys :   Identity-based authentication   provides
 superior security compared to using a storage account key. But you must use a storage
 account key to get full administrative control of a file share, including the ability to take
 ownership of a file. Grant security principals only the necessary permissions that they need
 to perform their tasks.
 ＂
 Protect sensitive information : Protect sensitive information, such as storage account keys
 and passwords. We don't recommend that you use these forms of authorization, but if you
 do, you should make sure to rotate, expire, and store them securely.
 ＂
 Detect threats : Enable   Microsoft Defender for Storage   to detect potentially harmful
 attempts to access or exploit your Azure file shares over SMB or FileREST protocols.
 Subscription administrators get email alerts with details of suspicious activity and
 recommendations about how to investigate and remediate threats. Defender for Storage
 doesn't support antivirus capabilities for Azure file shares. If you use Defender for Storage,
 transaction-heavy file shares incur significant costs, so consider opting out of Defender for
 Storage for specific storage accounts.
 ＂
 Configuration recommendations for SMB file shares
Recommendation   Benefit
 Apply an Azure Resource Manager lock   on the storage
 account.
 Lock the account to prevent accidental or
 malicious deletion of the storage account,
 which can cause data loss.
 Open TCP port 445 outbound or set up a VPN gateway or
 Azure ExpressRoute connection for clients outside of
 Azure to access the file share.
 SMB 3.x is an internet-safe protocol, but you
 might not have the ability to change
 organizational or ISP policies. You can use a
 VPN gateway or an ExpressRoute connection
 as an alternative option.
 If you open port 445, be sure to disable SMBv1 on
 Windows   and   Linux   clients. Azure Files doesn't support
 SMB 1, but you should still disable it on your clients.
 SMB 1 is an outdated, inefficient, and
 insecure protocol. Disable it on clients to
 improve your security posture.
 Consider disabling public network access to your storage
 account. Enable public network access only if SMB clients
 and services that are external to Azure require access to
 your storage account.
 If you disable public network access, create a private
 endpoint   for your storage account. Standard data
 processing rates for private endpoints apply. A private
 endpoint doesn't block connections to the public
 endpoint. You should still disable public network access
 as previously described.
 If you don't require a static IP address for your file share
 and want to avoid the cost of private endpoints, you can
 instead   restrict public endpoint access   to specific virtual
 networks and IP addresses.
 Network traffic travels over the Microsoft
 backbone network instead of the public
 internet, which eliminates risk exposure from
 the public internet.
 Enable firewall rules that limit access to specific virtual
 networks. Start with zero access, and then methodically
 and incrementally provide the least amount of access
 required for clients and services.
 Minimize the risk of creating openings for
 attackers.
 When possible, use   identity-based authentication   with
 AES-256 Kerberos ticket encryption to authorize access to
 SMB Azure file shares.
 Use identity-based authentication to
 decrease the possibility of an attacker using a
 storage account key to access file shares.
 ﾉ   Expand table
Recommendation   Benefit
 If you use storage account keys,   store them in Key Vault ,
 and make sure to regenerate them periodically.
 You can completely disallow storage account key access
 to the file share by removing NTLMv2 from the share's
 SMB security settings. But you generally shouldn't
 remove NTLMv2 from the share's SMB security settings
 because administrators still need to use the account key
 for some tasks.
 Use Key Vault to retrieve keys at runtime
 instead of saving them with your application.
 Key Vault also makes it easy to rotate your
 keys without interruption to your
 applications. Periodically rotate the account
 keys to reduce the risk of exposing your data
 to malicious attacks.
 In most cases, you should enable the   Secure transfer
 required   option on all your storage accounts to enable
 encryption in transit for SMB file shares.
 Don't enable this option if you need to allow very old
 clients to access the share. If you disable secure transfer,
 be sure to use network controls to restrict traffic.
 This setting ensures that all requests that are
 made against the storage account take place
 over secure connections (HTTPS). Any
 requests made over HTTP will fail.
 Configure your storage account   so that TLS 1.2 is the
 minimum version for clients to send and receive data.
 TLS 1.2 is more secure and faster than TLS 1.0
 and 1.1, which don't support modern
 cryptographic algorithms and cipher suites.
 Use only the most recent supported SMB protocol
 version (currently 3.1.1.), and use only AES-256-GCM for
 SMB channel encryption.
 Azure Files exposes settings that you can use to toggle
 the SMB protocol and make it more compatible or more
 secure, depending on your organization's requirements.
 By default, all SMB versions are allowed. However, SMB
 2.1 is disallowed if you enable   Require secure transfer
 because SMB 2.1 doesn't support encryption of data in
 transit.
 If you restrict these settings to a high level of security,
 some clients might not be able to connect to the file
 share.
 SMB 3.1.1, released with Windows 10,
 contains important security and performance
 updates. AES-256-GCM offers more secure
 channel encryption.
 Workload design checklist for NFS file shares
 Review the security baseline for Storage : To get started,   review the security baseline for
 Storage .
 ＂
 Understand your organization's security requirements : NFS Azure file shares only support
 Linux clients that use the NFSv4.1 protocol, with support for most features from the 4.1
 ＂
Recommendation   Benefit
 Apply a Resource Manager   lock on the storage account.   Lock the account to prevent
 accidental or malicious deletion of
 the storage account, which might
 cause data loss.
 You must open port 2049 on the clients that you want to mount
 your NFS share to.
 Open port 2049 to let clients
 communicate with the NFS Azure file
 share.
 NFS Azure file shares are only accessible through restricted
 networks. So you must   create a private endpoint   for your storage
 account or   restrict public endpoint access   to selected virtual
 networks and IP addresses. We recommend that you create a
 private endpoint.
 We recommend configuring network-level security for NFS
 shares. You can also enable   encryption in transit .
 Standard data processing rates apply for private endpoints. If you
 don't require a static IP address for your file share and want to
 avoid the cost of private endpoints, you can restrict public
 endpoint access instead.
 Network traffic travels over the
 Microsoft backbone network instead
 of the public internet, which
 eliminates risk exposure from the
 public internet.
 Consider disallowing storage account key access at the storage
 account level. You don't need this access to mount NFS file
 shares. But keep in mind that full administrative control of a file
 share, including the ability to take ownership of a file, requires
 use of a storage account key.
 Disallow the use of storage account
 keys to make your storage account
 more secure.
 protocol specification. Some security features aren't supported, such as Kerberos
 authentication and access control lists (ACLs).
 Use network-level security and controls to restrict ingress and egress traffic : Identity-
 based authentication isn't available for NFS Azure file shares, so you must use network-
 level security and controls to grant the minimum required level of access to users and
 applications. For more information, see   How to approach network security for your storage
 account .
 ＂
 Configuration recommendations for NFS file shares
 ﾉ   Expand table
 Cost Optimization
Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to file storage
 and its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Workload design checklist
 Decide whether your workload requires the performance of SSD (premium) file shares
 or if standard HDD storage is sufficient : Determine your storage account type and billing
 model based on the type of storage that you need. If you require large amounts of
 input/output operations per second (IOPS), extremely fast data transfer speeds, or very
 low latency, then you should choose SSD Azure file shares. NFS Azure file shares are only
 available for the SSD media tier. NFS and SMB file shares are the same price for SSD.
 ＂
 Create a storage account for your file share, and choose a redundancy level : Choose
 either a standard (GPv2) or premium (FileStorage) account. The redundancy level that you
 choose affects cost. The more redundancy, the higher the cost. Locally redundant storage
 (LRS) is the most affordable. GRS is only available for standard SMB file shares. Standard
 file shares only show transaction information at the storage account level, so we
 recommend that you deploy only one file share in each storage account to ensure full
 billing visibility.
 ＂
 Understand how your bill is calculated : Azure Files provides three different billing models:
 pay-as-you-go ,   provisioned v2 , and   provisioned v1 . The pay-as-you-go model can be cost
 efficient because you pay only for what you use; you don't need to overprovision or
 deprovision storage based on performance requirements or demand fluctuations. In the
 pay-as-you-go model, meters track the amount of data that's stored in the account, or the
 capacity, and the number and type of transactions based on your usage of that data. In the
 provisioned models, you specify and pay for a certain amount of capacity, IOPS, and
 throughput up front.
 But you might find it difficult to plan storage as part of a budgeting process because end-
 user consumption drives cost. With the provisioned models, transactions don't affect
 billing, so costs are easy to predict. But you pay for the provisioned storage capacity
 ＂
Recommendation   Benefit
 When you migrate to standard Azure file shares, we recommend
 that you start in the   transaction-optimized   tier during the initial
 migration. Transaction usage during migration isn't typically
 Migrating to Azure Files is a
 temporary, transaction-heavy
 workload. Optimize the price for
 whether you use it or not. For a detailed breakdown of how costs are calculated, see
 Understand Azure Files billing .
 Estimate the cost of capacity and operations : You can use the Azure   pricing calculator
 to model the costs associated with data storage, ingress, and egress. Compare the cost
 associated with various regions, account types, and redundancy configurations. For more
 information, see   Azure Files pricing   . You can also refer to the   File share total cost of
 ownership checklist .
 ＂
 Choose the most cost-effective access tier : Standard SMB Azure file shares offer three
 access tiers:   transaction optimized ,   hot , and   cool . All three tiers are stored on the same
 standard storage hardware. The main difference for these three tiers is their data at rest
 storage prices, which are lower in cooler tiers, and the transaction prices, which are higher
 in cooler tiers. For more information, see   Differences in standard tiers .
 ＂
 Decide which value-added services you need : Azure Files supports integrations with
 value-added services   such as Backup, Azure File Sync, and Defender for Storage. These
 solutions have their own licensing and product costs but are often considered part of the
 total cost of ownership for file storage. Consider   other cost aspects   if you use Azure File
 Sync.
 ＂
 Create guardrails : Create   budgets   based on subscriptions and resource groups. Use
 governance policies to restrict resource types, configurations, and locations. Additionally,
 use role-based access control (RBAC) to block actions that can lead to overspending.
 ＂
 Monitor costs : Ensure costs stay within budgets, compare costs against forecasts, and see
 where overspending occurs. You can use the   cost analysis   pane in the Azure portal to
 monitor costs. You can also export cost data to a storage account, and use Excel or Power
 BI to analyze that data.
 ＂
 Monitor usage : Continuously monitor usage patterns to detect unused or underused
 storage accounts and file shares. Check for unexpected increases in capacity, which might
 indicate that you're collecting numerous log files or soft-deleted files. Develop a strategy
 for deleting files or moving files to more cost-effective access tiers.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 indicative of normal transaction usage. This consideration doesn't
 apply for SSD file shares because the provisioned billing models
 don't charge for transactions.
 high-transaction workloads to help
 reduce migration costs.
 After you migrate your workload, if you use standard file shares,
 carefully choose the most cost effective access tier for your file
 share:   hot ,   cool , or   transaction optimized .
 After you operate for a few days or weeks with regular usage, you
 can insert your transaction counts in the   pricing calculator   to
 figure out which tier best suits your workload.
 Most customers should choose   cool   even if they actively use the
 share. But you should examine each share and compare the
 balance of storage capacity to transactions to determine your tier.
 If transaction costs make up a significant percentage of your bill,
 the savings from using the   cool   access tier often offsets this cost
 and minimizes the total overall cost.
 We recommend that you move standard file shares between
 access tiers only when necessary to optimize for changes in your
 workload pattern. Each move incurs transactions. For more
 information, see   Switching between standard tiers .
 Select the appropriate access tier for
 standard file shares to considerably
 reduce your costs.
 If you use a provisioned billing model, ensure that you provision
 more than enough capacity and performance for your workload
 but not so much that you incur unnecessary costs. We recommend
 overprovisioning by two to three times. You can dynamically scale
 SSD file shares up or down depending on your storage and
 input/output (IO) performance characteristics.
 Overprovision SSD file shares by a
 reasonable amount to help maintain
 performance and account for future
 growth and performance
 requirements.
 Use Azure Files reservations, also referred to as reserved instances,
 to precommit to storage usage and get a discount. Use
 reservations for production workloads or dev/test workloads with
 consistent footprints. For more information, see   Optimize costs
 with storage reservations .
 Reservations don't include transaction, bandwidth, data transfer,
 and metadata storage charges.
 Three-year reservations can provide
 a discount up to 36% on the total
 cost of file storage. Reservations
 don't affect performance.
 Monitor snapshot usage. Snapshots incur charges, but they're
 billed based on the differential storage usage of each snapshot.
 You pay only for the difference in each snapshot. For more
 information, see   Snapshots .
 Azure File Sync takes share-level and file-level snapshots as part of
 regular usage, which can increase your total Azure Files bill.
 Differential snapshots ensure that
 you're not billed multiple times for
 storing the same data. However,
 you should still monitor snapshot
 usage to help reduce your Azure
 Files bill.
Recommendation   Benefit
 Set retention periods for the soft-delete feature, especially when
 you first start using it. Consider starting with a short retention
 period to better understand how the feature affects your bill. The
 minimum recommended retention period is seven days.
 When you soft delete file shares, they're billed as used capacity
 rather than provisioned capacity. And SSD file shares are billed at
 the snapshot rate while in the soft-delete state. Standard file
 shares are billed at the regular rate while in the soft-delete state.
 Set a retention period so that soft-
 deleted files don't pile up and
 increase the cost of capacity. After
 the configured retention period,
 permanently deleted data doesn't
 incur cost.
 Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to your file storage
 configuration.
 Operational Excellence
 Workload design checklist
 Create maintenance and emergency recovery plans : Consider data protection features,
 backup and restore operations, and failover procedures. Prepare for potential   data loss
 and data inconsistencies   and the   time and cost of failing over .
 ＂
 Monitor the health of your storage account : Create   Storage insights   dashboards to
 monitor availability, performance, and resiliency metrics. Set up alerts to identify and
 address problems in your system before your customers notice them. Use diagnostic
 settings to route resource logs to an Azure Monitor Logs workspace. Then you can query
 logs to investigate alerts more deeply.
 ＂
 Periodically review file share activity : Share activity can change over time. Move standard
 file shares to cooler access tiers, or you can provision or deprovision capacity for premium
 shares. When you move standard file shares to a different access tier, you incur a
 transaction charge. Move standard file shares only when needed to reduce your monthly
 bill.
 ＂
 Configuration recommendations
Recommendation   Benefit
 Use infrastructure as code (IaC) to define the
 details of your storage accounts in   Azure
 Resource Manager templates (ARM
 templates) ,   Bicep , or   Terraform   .
 You can use your existing DevOps processes to deploy
 new storage accounts, and use   Azure Policy   to enforce
 their configuration.
 Use Storage insights to track the health and
 performance of your storage accounts.
 Storage insights provides a unified view of
 the failures, performance, availability, and
 capacity for all your storage accounts.
 You can track the health and operation of each of your
 accounts. Easily create dashboards and reports that
 stakeholders can use to track the health of your storage
 accounts.
 Use Monitor to   analyze metrics , such as
 availability, latency, and usage, and to   create
 alerts .
 Monitor provides a view of availability, performance, and
 resiliency for your file shares.
 Consider using   Azure File Sync Arc Extension
 for hybrid environments with Arc-enabled
 Windows Servers.
 Enables file synchronization deployment across multicloud
 and edge environments while centralizing management
 through Azure. This streamlines operations for distributed
 manufacturing, retail, or remote office scenarios where
 consistent file access is required across multiple locations
 with simplified Azure-based management.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for your file storage
 configuration.
 ﾉ   Expand table
 Performance Efficiency
 Workload design checklist
 Plan for scale : Understand the   scalability and performance targets   for storage accounts,
 Azure Files, and Azure File Sync.
 ＂
 Understand your application and usage patterns to achieve predictable performance :
 Determine latency sensitivity, IOPS and throughput requirements, workload duration and
 ＂
frequency, and workload parallelization. Use Azure Files for multi-threaded applications to
 help you achieve the upper performance limits of a service. If most of your requests are
 metadata-centric, such as createfile, openfile, closefile, queryinfo, or querydirectory, the
 requests create poor latency that's higher than the read and write operations. If you have
 this problem and you're using SSD SMB file shares, enable   Metadata caching . You can also
 try separating the file share into multiple file shares within the same storage account.
 Choose the optimal storage account type : If your workload requires large amounts of
 IOPS, extremely fast data transfer speeds, or very low latency, then you should choose
 premium (FileStorage) storage accounts. You can use a standard general-purpose v2
 account for most SMB file share workloads. The primary tradeoff between the two storage
 account types is cost versus performance.
 The provisioned share size, IOPS, egress, ingress, and single-file limits determine SSD file
 share performance. SSD file shares also offer   burst credits   as an insurance policy if you
 need to temporarily exceed a file share's baseline IOPS limit.
 ＂
 Create storage accounts in the same regions as connecting clients to reduce latency : The
 farther you are from the Azure Files service, the greater the latency and the more difficult
 to achieve performance scale limits. This consideration is especially true when you access
 Azure Files from on-premises environments. If possible, ensure that your storage account
 and your clients are co-located in the same Azure region. Optimize for on-premises clients
 by minimizing network latency or by using an ExpressRoute connection to extend on-
 premises networks into the Microsoft cloud over a private connection.
 ＂
 Collect performance data : Monitor workload performance, including   latency ,   availability ,
 and   usage   metrics.   Analyze logs   to diagnose problems such as timeouts and throttling.
 Create alerts   to notify you if a file share is being throttled, about to be throttled, or
 experiencing high latency.
 ＂
 Optimize for hybrid deployments : If you use Azure File Sync, sync performance depends
 on many factors: your Windows Server and the underlying disk configuration, network
 bandwidth between the server and the Azure storage, file size, total dataset size, and the
 activity on the dataset. To measure the performance of a solution that's based on Azure
 File Sync, determine the number of objects, such as files and directories, that you process
 per second.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Enable   SMB Multichannel   for SSD SMB file shares. SMB
 Multichannel allows an SMB 3.1.1 client to establish multiple
 network connections to an SMB Azure file share.
 SMB Multichannel only works when the feature is enabled on
 both client-side (your client) and service-side (Azure). On
 Windows clients, SMB Multichannel is enabled by default, but
 you need to enable it on your storage account.
 Increase throughput and IOPS while
 reducing the total cost of ownership.
 Performance benefits increase with the
 number of files that distribute load.
 Enable   Metadata caching   for SSD SMB file shares. Metadata
 caching reduces metadata latency and raises metadata scale
 limits.
 Improves latency consistency and
 available IOPS, and boosts network
 throughput.
 Use the   nconnect   client-side mount option with NFS Azure file
 shares on Linux clients. Nconnect enables you to use more
 TCP connections between the client and the Azure Files
 premium service for NFSv4.1.
 Increase performance at scale, and
 reduce the total cost of ownership for
 NFS file shares.
 Make sure your file share or storage account isn't   being
 throttled , which can result in high latency, low throughput, or
 low IOPS. Requests are throttled when the IOPS, ingress, or
 egress limits are reached.
 For standard storage accounts, throttling occurs at the
 account level. For premium file shares, throttling usually
 occurs at the share level.
 Avoid throttling to provide the best
 possible client experience.
 Azure provides an extensive set of built-in policies related to Azure Files. Some of the
 preceding recommendations can be audited through Azure policies. For example, you can
 check whether:
 Only requests from secure connections, such as HTTPS, are accepted.
 Shared key authorization is disabled.
 Network firewall rules are applied to the account.
 Diagnostic settings for Azure Files are set to stream resource logs to an Azure Monitor
 Logs workspace.
 Public network access is disabled.
 Azure File Sync is configured with private endpoints to use private DNS zones.
 For comprehensive governance, review the   Azure Policy built-in definitions for storage   and
 other policies that might affect the security of the compute layer.
 Azure policies
Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 For more information, see   Azure Files documentation .
 Azure Advisor recommendations
 Next step
Architecture best practices for Azure
 Firewall
 Azure Firewall is a cloud-native and intelligent network firewall security service that provides
 best-of-breed threat protection for your cloud workloads that run in Azure. It's a fully stateful,
 managed firewall service that has built-in high availability and unrestricted cloud scalability.
 Azure Firewall provides both east-west and north-south traffic inspection.
 This article assumes that as an architect, you've reviewed the   virtual network security options
 and chosen Azure Firewall as the network security service for your workload. The guidance in
 this article provides architectural recommendations that are mapped to the principles of the
 Azure Well-Architected Framework pillars .
 Technology scope
 This review focuses on the interrelated decisions for the following Azure resources:
 Azure Firewall
 Azure Firewall Manager
 The purpose of the Reliability pillar is to provide continued functionality by   building enough
 resilience and the ability to recover fast from failures .
 The   Reliability design principles   provide a high-level design strategy applied for individual
 components, system flows, and the system as a whole.
 Start your design strategy based on the   design review checklist for Reliability . Determine its
 relevance to your business requirements while keeping in mind the policies and the type of
 architecture that you use. Extend the strategy to include more approaches as needed.
 Reliability
 Workload design checklist
 Review the list of Azure Firewall   known issues .   Azure Firewall products maintain an
 updated list of   known issues . This list contains important information about by-design
 behavior, fixes under construction, platform limitations, and possible workarounds or
 mitigation strategies.
 ＂
 Ensure that your Azure Firewall policy adheres to Azure Firewall limits and
 recommendations.   The policy structure has limits, including the number of rules and rule
 ＂
Recommendation   Benefit
 Deploy Azure Firewall across   multiple availability zones .   Deploy Azure Firewall across multiple
 availability zones to maintain a specific level
 of resiliency. If one zone experiences an
 outage, another zone continues to serve
 traffic.
 collection groups, total policy size, source destinations, and target destinations. Be sure to
 compose your policy and stay below the   documented thresholds .
 Deploy Azure Firewall across multiple availability zones   for a higher service-level
 agreement (SLA). Azure Firewall provides different SLAs depending on whether you deploy
 the service in a single availability zone or   multiple zones . For more information, see   SLAs
 for online services   . For more information about reliability for Azure Firewall, see
 Reliability in Azure Firewall .
 ＂
 Deploy an Azure Firewall instance in each region   in multi-region environments. For
 traditional hub-and-spoke architectures, see   Multi-region considerations . For secured
 Azure Virtual WAN hubs, configure   routing intent and policies   to secure inter-hub and
 branch-to-branch communications. For failure-resistant and fault-tolerant workloads,
 consider instances of Azure Firewall and Azure Virtual Network as regional resources.
 ＂
 Monitor Azure Firewall metrics and the resource health state.   Azure Firewall integrates
 with   Azure Resource Health . Use the Resource Health check to view the health status of
 Azure Firewall and address service problems that might affect your Azure Firewall
 resource.
 ＂
 Deploy Azure Firewall in hub virtual networks or as part of Virtual WAN hubs. ＂
> [!NOTE]
 The availability of network services differs between the traditional hub-and-spoke model
 and the Virtual WAN-managed secured hubs model. For example, in a Virtual WAN hub,
 the Azure Firewall public IP can't come from a public IP prefix and can't have Azure DDoS
 Protection enabled. When you choose your model, consider your requirements across all
 five pillars of the Well-Architected Framework.
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Monitor Azure Firewall metrics   in a Log Analytics
 workspace. Closely monitor metrics that indicate the
 Azure Firewall health state, such as   throughput ,   Firewall
 health state ,   SNAT port utilization , and   AZFW latency probe
 metrics.
 Use Azure Service Health to   monitor Azure Firewall health .
 Monitor resource metrics and service health
 so you can detect when a service state
 degrades and take proactive measures to
 prevent failures.
 Enable   Resource Health   monitoring to proactively monitor
 Azure Firewall health state and receive notifications about
 potential degradations.
 Provides early warning of potential issues
 and recommended mitigation actions,
 improving operational responsiveness and
 reducing downtime.
 The purpose of the Security pillar is to provide   confidentiality, integrity, and availability
 guarantees to the workload.
 The   Security design principles   provide a high-level design strategy for achieving those goals
 by applying approaches to the technical design of Azure Firewall.
 Start your design strategy based on the   design review checklist for Security . Identify
 vulnerabilities and controls to improve the security posture. Extend the strategy to include
 more approaches as needed.
 Security
 Workload design checklist
 Send all internet traffic from your workload through a firewall or a network virtual
 appliance (NVA)   to detect and block threats. Configure user-defined routes (UDRs) to
 force traffic through Azure Firewall. For web traffic, consider using Azure Firewall as
 an explicit proxy.
 Configure supported partner software as a service (SaaS) security providers within Firewall
 Manager if you want to use these providers to protect outbound connections.
 Restrict the usage of   public IP addresses   that are directly tied to virtual machines so that
 traffic can't bypass the firewall. The Azure Cloud Adoption Framework model assigns a
 specific Azure policy to the   CORP management group   .
 Follow the Zero Trust configuration guide for Azure Firewall and Application Gateway if
 your security needs require that you implement a Zero Trust approach for web
 applications, such as adding inspection and encryption. Follow this   guide   to integrate
 ＂
Recommendation   Benefit
 Configure Azure Firewall in   forced tunneling mode   if you need to
 route all internet-bound traffic to a designated next hop instead of
 directly to the internet. This recommendation doesn't apply to
 Virtual WAN.
 Azure Firewall must have direct internet connectivity. If your
 AzureFirewallSubnet   learns a default route to your on-premises
 network via the Border Gateway Protocol, you must configure Azure
 Firewall in forced tunneling mode. You can use the forced tunneling
 feature to add another /26 address space for the Azure Firewall
 Management subnet. Name the subnet
 AzureFirewallManagementSubnet . If you have an existing Azure
 Firewall instance that you can't reconfigure in forced tunneling
 mode, create a UDR with a 0.0.0.0/0 route. Set the   NextHopType
 value as   Internet . To maintain internet connectivity, associate the
 UDR with   AzureFirewallSubnet .
 Use forced tunneling so you don't
 expose your Azure resources
 directly to the internet. This
 approach reduces the attack
 surface and minimizes the risk of
 external threats. To enforce
 corporate policies and compliance
 requirements more effectively,
 route all internet-bound traffic
 through an on-premises firewall
 or an NVA.
 Azure Firewall and Application Gateway for both traditional hub-and-spoke and Virtual
 WAN scenarios.
 For more information, see   Apply firewalls at the edge .
 Establish network perimeters   as part of your workload   segmentation strategy   to control
 the blast radius, obfuscate workload resources, and block unexpected, prohibited, and
 unsafe access. Create rules for Azure Firewall policies based on the   least-privilege access
 criteria.
 Set the public IP address to   None   to deploy a fully private data plane when you configure
 Azure Firewall in forced tunneling mode. This approach doesn't apply to Virtual WAN.
 Use fully qualified domain names (FQDN) and service tags when you define network rules
 to simplify management.
 ＂
 Use detection mechanisms   to diligently monitor for threats and signs of abuse. Take
 advantage of platform-provided detection mechanisms and measures. Enable the
 intrusion detection and prevention system (IDPS). Associate an Azure DDoS Protection
 plan with your hub virtual network. Where possible, explore capabilities that enhance
 threat analysis with AI-powered security capabilities.
 For more information, see   Detect abuse .
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Set the public IP address to   None   to deploy a fully private data
 plane when you configure Azure Firewall in forced tunneling mode.
 But the management plane still requires a public IP for management
 purposes only. The internal traffic from virtual and on-premises
 networks doesn't use that public IP.
 Create rules for Firewall policies in an   hierarchical structure   to
 overlay a central base policy. For more information, see   Use Azure
 Firewall policies to process rules .
 Create your rules based on the   least-privilege access Zero Trust
 principle
 Organize rules in a hierarchical
 structure so that granular policies
 can meet the requirements of
 specific regions. Each policy can
 contain different sets of
 Destination Network Address
 Translation (DNAT), network, and
 application rules that have specific
 priorities, actions, and processing
 orders.
 Configure supported   security partner providers   within Firewall
 Manager to protect outbound connections.
 This scenario requires Virtual WAN with a S2S VPN gateway in the
 hub because it uses an IPsec tunnel to connect to the provider's
 infrastructure. Managed security service providers might charge
 extra license fees and limit throughput on IPsec connections. You
 can also use alternative solutions, such as Zscaler Cloud Connector.
 Enable security partner providers
 in Azure Firewall to take
 advantage of best-in-breed cloud
 security offerings, which provide
 advanced protection for your
 internet traffic. These providers
 offer specialized, user-aware
 filtering and comprehensive
 threat-detection capabilities that
 enhance your overall security
 posture.
 Enable   Azure Firewall DNS proxy   configuration.
 Also configure Azure Firewall to use custom DNS for forwarding
 DNS queries.
 Enable this feature to point clients
 in the virtual networks to Azure
 Firewall as a DNS server. This
 feature protects internal DNS
 infrastructure that's not directly
 accessed and exposed.
 Configure UDRs to force traffic through Azure Firewall in a
 traditional hub-and-spoke architecture for   spoke-to-spoke ,   spoke-to-
 internet , and   spoke-to-hybrid   connectivity.
 In Virtual WAN, configure   routing intent and policies   to redirect
 private traffic or internet traffic through the Azure Firewall instance
 that's integrated into the hub.
 If you can't apply a UDR, and you only require web traffic
 redirection, use Azure Firewall as an   explicit proxy   on the outbound
 path. You can configure a proxy setting on the sending application,
 Send traffic through the firewall to
 inspect traffic and help identify
 and block malicious traffic.
 Use Azure Firewall as an explicit
 proxy for outbound traffic so that
 web traffic reaches the firewall's
 private IP address and therefore
 egresses directly from the firewall
 without using a UDR. This feature
 also facilitates the use of multiple
Recommendation   Benefit
 such as a web browser, when you configure Azure Firewall as a
 proxy.
 firewalls without modifying
 existing network routes.
 Use   FQDN filtering in network rules . You must enable the Azure
 Firewall DNS proxy configuration to use FQDNs in your network
 rules.
 Use FQDNs in Azure Firewall
 network rules so that
 administrators can manage
 domain names instead of multiple
 IP addresses, which simplifies
 management. This dynamic
 resolution ensures that firewall
 rules automatically update when
 domain IPs change.
 Use   Azure Firewall service tags   in place of specific IP addresses to
 provide selective access to specific services in   Azure , Microsoft
 Dynamics 365, and Microsoft 365.
 Use service tags in network rules
 so you can define access controls
 based on service names rather
 than specific IP addresses, which
 simplifies security management.
 Microsoft manages and updates
 these tags automatically when IP
 addresses change. This method
 ensures that your firewall rules
 remain accurate and effective
 without manual intervention.
 Use   FQDN tags   in application rules to provide selective access to
 specific Microsoft services.
 You can use an FQDN tag in application rules to allow the required
 outbound network traffic through your firewall for   specific Azure
 services, such as Microsoft 365, Windows 365, and Microsoft Intune .
 Use FQDN tags in Azure Firewall
 application rules to represent a
 group of FQDNs that are
 associated with well-known
 Microsoft services. This method
 simplifies the management of
 network security rules.
 Enable   threat intelligence   on Azure Firewall in   Alert and deny   mode.   Use threat intelligence to provide
 real-time protection against
 emerging threats, which reduces
 the risk of cyberattacks. This
 feature uses the Microsoft threat
 intelligence feed to automatically
 alert and block traffic from known
 malicious IP addresses, domains,
 and URLs.
 Enable the   IDPS   in   Alert   or   Alert and deny   mode. Consider the
 performance impact   of this feature.
 Enable IDPS filtering in Azure
 Firewall provides real-time
 monitoring and analysis of
 network traffic to detect and
 prevent malicious activities. This
 feature uses signature-based
Recommendation   Benefit
 detection to swiftly identify known
 threats and block them before
 they cause harm.
 For more information, see   Detect
 abuse .
 Use an   internal enterprise certification authority (CA)   to generate
 certificates when you use   TLS inspection   with Azure Firewall
 Premium. Use self-signed certificates only for   testing and proof of
 concept (PoC) purposes   .
 Enable TLS inspection so that
 Azure Firewall Premium
 terminates and inspects TLS
 connections to detect, alert, and
 mitigate malicious activity in
 HTTPS.
 Use Firewall Manager to create and associate an   Azure DDoS
 Protection plan   with your hub virtual network. This approach doesn't
 apply to Virtual WAN.
 Configure an Azure DDoS
 Protection plan so that you can
 centrally manage DDoS protection
 alongside your firewall policies.
 This approach streamlines how
 you manage your network security
 and simplifies how you deploy
 and monitor processes.
 Use   integration in Security Copilot   to do investigations of the
 malicious traffic.
 This integration helps analysts
 perform detailed investigations of
 the malicious traffic intercepted
 by the IDPS feature.
 Configure   explicit proxy   for outbound traffic when UDRs can't be
 applied. Configure proxy settings on sending applications (such as
 web browsers) to direct traffic through Azure Firewall's private IP
 address without requiring user-defined routes.
 Use explicit proxy to simplify
 traffic routing in scenarios where
 traditional UDR-based routing
 isn't feasible, while maintaining
 security inspection capabilities.
 Enable   DNS flow trace logs   for end-to-end visibility into DNS traffic
 and name resolution.
 These logs can be useful for verifying traffic forwarding paths for
 custom DNS configurations, or debugging DNS resolution issues
 that prevent applications from connecting to critical services.
 Provides detailed DNS flow
 visibility for troubleshooting,
 auditing, and analyzing DNS
 behavior.
 Cost Optimization focuses on   detecting spend patterns, prioritizing investments in critical
 areas, and optimizing in others   to meet the organization's budget while meeting business
 requirements.
 Cost Optimization
The   Cost Optimization design principles   provide a high-level design strategy for achieving
 those goals and making tradeoffs as necessary in the technical design related to Azure Firewall
 and its environment.
 Start your design strategy based on the   design review checklist for Cost Optimization   for
 investments. Fine-tune the design so that the workload is aligned with the budget that's
 allocated for the workload. Your design should use the right Azure capabilities, monitor
 investments, and find opportunities to optimize over time.
 Workload design checklist
 Select an Azure Firewall SKU to deploy.   Choose from three Azure Firewall SKUs:   Basic ,
 Standard , and   Premium . Use Azure Firewall Premium to secure highly sensitive
 applications, such as payment processing. Use Azure Firewall Standard if your workload
 needs a Layer 3 to Layer 7 firewall and needs autoscaling to handle peak traffic periods of
 up to 30 Gbps. Use Azure Firewall Basic if you use SMB and require up to 250 Mbps of
 throughput. You can   downgrade or upgrade between Standard and Premium SKUs . For
 more information, see   Choose the right Azure Firewall SKU .
 ＂
 Remove unused firewall deployments and optimize underused deployments.   Stop Azure
 Firewall deployments that don't need to continuously run. Identify and delete unused
 Azure Firewall deployments. To reduce operational costs, monitor and optimize firewall
 instances usage, Azure Firewall Manager policies configuration, and the number of public
 IP addresses and policies that you use.
 ＂
 Share the same instance of Azure Firewall.   You can use a central instance of Azure
 Firewall in the hub virtual network or Virtual WAN secure hub and share the same Azure
 Firewall instance across spoke virtual networks that connect to the same hub from the
 same region. Ensure that you don't have unexpected cross-region traffic in a hub-and-
 spoke topology.
 ＂
 Optimize traffic through the firewall.   Regularly review traffic that Azure Firewall
 processes. Find opportunities to reduce the amount of traffic that traverses the firewall.
 ＂
 Decrease the amount of log data that you store.   Azure Firewall can use Azure Event Hubs
 to comprehensively log the traffic's metadata and send it to Log Analytics workspaces,
 Azure Storage, or non-Microsoft solutions. All logging solutions incur costs to process
 data and provide storage. Large amounts of data can incur significant costs. Consider a
 cost-effective approach and   alternative to Log Analytics   , and estimate the cost. Consider
 whether you need to log traffic metadata for all logging categories.
 ＂
 Configuration recommendations
Recommendation   Benefit
 Stop Azure Firewall deployments that don't need to continuously
 run. You might have development or testing environments that you
 only use during business hours. For more information, see
 Deallocate and allocate Azure Firewall .
 Shut down these deployments
 during off-peak hours or when
 idle to reduce unnecessary
 expenses but maintain security
 and performance during critical
 times.
 Regularly review traffic that Azure Firewall processes, and find
 originating workload optimizations. The   top flows log , also known as
 the   fat flows log , shows the top connections that contribute to the
 highest throughput through the firewall.
 Optimize workloads that generate
 the most traffic through the
 firewall to reduce the volume of
 traffic, which decreases the load
 on the firewall and minimizes
 data-processing and bandwidth
 costs.
 Identify and delete unused Azure Firewall deployments. Analyze
 monitoring metrics   and UDRs that are associated with subnets that
 point to the firewall's private IP. Also consider other validations and
 internal documentation about your environment and deployments.
 For example, analyze any classic NAT, network, and application rules
 for Azure Firewall. And consider your settings. For example, you
 might configure the DNS proxy setting to   Disabled .
 For more information, see   Monitor Azure Firewall .
 Use this approach to detect cost-
 effective deployments over time
 and eliminate unused resources,
 which prevents unnecessary costs.
 Review your Firewall Manager policies, associations, and inheritance
 carefully to optimize cost. Policies are billed based on firewall
 associations. A policy with zero or one firewall association is free. A
 policy with multiple firewall associations is billed at a fixed rate.
 For more information, see   Firewall Manager pricing   .
 Properly use Firewall Manager and
 its policies to reduce operational
 costs, increase efficiency, and
 reduce management overhead.
 Review all the public IP addresses in your configuration, and
 disassociate and delete the ones that you don't use. Evaluate source
 network address translation (SNAT) port usage before you remove
 any IP addresses.
 For more information, see   Monitor Azure Firewall logs and metrics
 and   SNAT port usage .
 Delete unused IP addresses to
 reduce costs.
 Reduce cost through   ingestion-time transformation   in Log Analytics
 for selective firewall log processing.
 To optimize costs while maintaining security visibility, configure
 advanced filtering and data transformation before logs are stored in
 the tables prefixed with   AZFW   .
 Significant cost reduction in log
 analytics expenses for high-traffic
 environments while preserving
 relevant security events for
 analysis.
 ﾉ   Expand table
Operational Excellence primarily focuses on procedures for   development practices,
 observability, and release management .
 The   Operational Excellence design principles   provide a high-level design strategy for achieving
 those goals for the operational requirements of the workload.
 Start your design strategy based on the   design review checklist for Operational Excellence   for
 defining processes for observability, testing, and deployment related to Azure Firewall.
 Operational Excellence
 Workload design checklist
 Use   Firewall Manager   with traditional hub-and-spoke topologies or Virtual WAN
 network topologies   to deploy and manage instances of Azure Firewall. Use native security
 services for traffic governance and protection to create hub-and-spoke and transitive
 architectures. For more information, see   Network topology and connectivity .
 Migrate Azure Firewall   classic rules   to Firewall Manager policies for existing deployments.
 Use Firewall Manager to centrally manage your firewalls and policies. For more
 information, see   Migrate to Azure Firewall Premium .
 ＂
 Maintain regular backups of Azure Policy artifacts.   If you use an infrastructure-as-code
 approach to maintain Azure Firewall and all dependencies, you should have backup and
 versioning of Azure Firewall policies in place. If you don't, you can deploy a   companion
 mechanism   that's based on an external logic app to provide an effective automated
 solution.
 ＂
 Monitor Azure Firewall logs and metrics.   Take advantage of diagnostic logs for firewall
 monitoring and troubleshooting and activity logs for auditing operations.
 ＂
 Analyze monitoring data to assess the overall health of the system.   Use the built-in
 Azure Firewall monitoring workbook, familiarize yourself with Kusto Query Language (KQL)
 queries, and use the policy analytics dashboard to identify potential problems.
 ＂
 Define alerts for key events   so that operators can quickly respond to them. ＂
 Take advantage of platform-provided detection mechanisms in Azure to detect abuse.
 Integrate Azure Firewall with   Microsoft Defender for Cloud   and   Microsoft Sentinel   if
 possible. Integrate with Defender for Cloud so you can visualize the status of network
 infrastructure and network security in one place, including Azure network security across
 all virtual networks and virtual hubs in different regions in Azure. Integrate with Microsoft
 Sentinel to provide threat-detection and prevention capabilities.
 ＂
Recommendation   Benefit
 Enable   diagnostic logs   for Azure Firewall. Use
 firewall logs or workbooks to monitor Azure
 Firewall. You can also use activity logs to
 audit operations on Azure Firewall resources.
 Use the   structured firewall logs   format. Only
 use the previous   diagnostic logs format   if
 you have an existing tool that requires it.
 Don't enable both logging formats at the
 same time.
 Enable diagnostic logs to optimize your monitoring tools
 and strategies for Azure Firewall.
 Use structured firewall logs to structure log data so that
 it's easy to search, filter, and analyze. The latest
 monitoring tools are based on this type of log, so it's
 often a prerequisite.
 Use the built-in   Azure Firewall workbook   .   Use the Azure Firewall workbook to extract valuable
 insights from Azure Firewall events, analyze your
 application and network rules, and examine statistics
 about firewall activities across URLs, ports, and addresses.
 Monitor Azure Firewall logs and metrics , and
 create alerts for Azure Firewall capacity.
 Create alerts to monitor   Throughput ,   Firewall
 health state ,   SNAT port utilization , and   AZFW
 latency probe   metrics.
 Set up alerts for key events to notify operators before
 potential problems arise, help prevent disruptions, and
 initiate quick capacity adjustments.
 Regularly review the   policy analytics
 dashboard   to identify potential problems.
 Use policy analytics to analyze the impact of your Azure
 Firewall policies. Identify potential problems in your
 policies, such as meeting policy limits, improper rules,
 and improper IP groups usage. Get recommendations to
 improve your security posture and rule-processing
 performance.
 Understand KQL queries so you can use
 Azure Firewall logs to quickly analyze and
 troubleshoot problems. Azure Firewall
 provides   sample queries .
 Use KQL queries to quickly identify events inside your
 firewall and check to see which rule is triggered or which
 rule allows or blocks a request.
 Configure   customer-controlled maintenance
 with minimum 5-hour windows and daily
 recurrence.
 Predictable maintenance reduces unexpected downtime
 while ensuring firewall infrastructure receives necessary
 Configure customer-controlled maintenance   to align system updates with business
 requirements. Schedule maintenance during planned downtime windows to minimize
 disruption to critical operations, especially for applications that require persistent
 connections.
 ＂
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 Plan maintenance schedules around business
 requirements and low-traffic periods.
 Consider geographic distribution of
 maintenance windows for multi-region
 deployments.
 security updates. Aligns infrastructure maintenance with
 business availability requirements.
 Use   FQDNs in DNAT rules   to route inbound
 traffic to backend infrastructure instead of
 static IP addresses.
 Reduces operational overhead when backend
 infrastructure changes IP addresses due to scaling
 operations, deployments, or infrastructure updates.
 Configure   DNAT on private IP addresses   for
 complex hybrid and enterprise networking
 scenarios.
 Enable connectivity between networks with
 overlapping IP address ranges through port
 translation capabilities.
 This is especially useful in scenarios with overlapping IP
 ranges, common in mergers, partner networks, or multi-
 tenant environments.
 Implement   change tracking   (preview) to
 monitor configuration changes made to
 Azure Firewall Rule Collection Groups.
 Provides detailed visibility into configuration changes,
 enhancing security posture and simplifying
 troubleshooting by tracking who made what changes and
 when.
 Configure   packet capture capabilities   for
 capturing specific traffic flows with filtering
 based on protocol, flags, and custom filters.
 Use packet capture to identify blocked
 connections, and validate firewall rule
 behavior with detailed packet-level
 information for troubleshooting connectivity
 issues.
 Enables network troubleshooting and traffic analysis by
 providing detailed packet-level visibility into Azure
 Firewall traffic flows.
 Performance Efficiency is about   maintaining user experience even when there's an increase in
 load   by managing capacity. The strategy includes scaling resources, identifying and optimizing
 potential bottlenecks, and optimizing for peak performance.
 The   Performance Efficiency design principles   provide a high-level design strategy for achieving
 those capacity goals against the expected usage.
 Performance Efficiency
 Workload design checklist
Start your design strategy based on the   design review checklist for Performance Efficiency .
 Define a baseline that's based on key performance indicators for Azure Firewall.
 Optimize your Azure Firewall configuration   in accordance with the Well-Architected
 Framework   recommendations   to optimize code and infrastructure and ensure peak
 operation. To maintain an efficient and secure network, regularly review and optimize
 firewall rules. This practice helps ensure that your firewall configurations remain effective
 and up to date with the latest security threats.
 Assess policy requirements, and find opportunities to summarize IP ranges and URL lists.
 Use web categories to allow or deny outbound access in bulk to streamline management
 and enhance security. Evaluate the performance impact of IDPS in   Alert and deny   mode
 because this configuration can affect network latency and throughput. Configure public IP
 addresses to support your SNAT port requirements. Follow these practices to create a
 robust and scalable network security infrastructure.
 ＂
 Don't use Azure Firewall for intra-virtual network traffic control.   Use Azure Firewall to
 control the following types of traffic:
 Traffic across virtual networks
 Traffic between virtual networks and on-premises networks
 Outbound traffic to the internet
 Incoming non-HTTP or non-HTTPS traffic
 For intra-virtual network traffic control, use   network security groups .
 ＂
 Warm up Azure Firewall properly before performance tests.   Create initial traffic that isn't
 part of your load tests 20 minutes before your tests. Use diagnostics settings to capture
 scale-up and scale-down events. You can use the   Azure Load Testing   service to generate
 the initial traffic so you can scale up Azure Firewall to the maximum number of instances.
 ＂
 Configure an Azure Firewall subnet with a /26 address space.   You need a dedicated
 subnet for Azure Firewall. Azure Firewall provisions more capacity as it scales. A /26
 address space ensures that the firewall has enough IP addresses available to
 accommodate the scaling. Azure Firewall doesn't require a subnet that's larger than /26.
 Name the Azure Firewall subnet   AzureFirewallSubnet .
 ＂
 Don't enable advanced logging if you don't need it.   Azure Firewall provides some
 advanced logging capabilities that can incur significant costs to keep active. Instead, you
 can use these capabilities for troubleshooting purposes only and for limited amounts of
 time. Disable capabilities when you don't need them. For example,   top flows and flow
 trace logs   are expensive and can cause excessive CPU and storage usage on the Azure
 Firewall infrastructure.
 ＂
Recommendation   Benefit
 Use the   policy analytics   dashboard to
 identify ways to optimize Azure Firewall
 policies.
 Use policy analytics to identify potential problems in your
 policies, such as meeting policy limits, improper rules, and
 improper IP groups usage. Get recommendations to
 improve your security posture and rule-processing
 performance.
 Place frequently used rules early in a
 group to optimize latency for Azure
 Firewall policies that have large   rule sets .
 For more information, see   Use Azure
 Firewall policies to process rules .
 Place frequently used rules high in a rule set to optimize
 processing latency. Azure Firewall processes rules based on
 the rule type, inheritance, rule collection group priority, and
 rule collection priority. Azure Firewall processes high-priority
 rule collection groups first. Inside a rule collection group,
 Azure Firewall processes rule collections that have the
 highest priority first.
 Use IP groups to summarize IP address
 ranges and avoid exceeding   the limit of
 unique source or unique destination
 network rules . Azure Firewall treats the IP
 group as a single address when you create
 network rules.
 This approach effectively increases the number of IP
 addresses that you can cover without exceeding the limit.
 For each rule, Azure multiplies ports by IP addresses. So, if
 one rule has four IP address ranges and five ports, you
 consume 20 network rules.
 Use Azure Firewall   web categories   to allow
 or deny outbound access in bulk, instead
 of explicitly building and maintaining a
 long list of public internet sites.
 This feature dynamically categorizes web content and
 permits the creation of compact application rules, which
 reduces operational overhead.
 Evaluate the performance impact of   IDPS
 in   Alert and deny   mode. For more
 information, see   Azure Firewall
 performance .
 Enable IDPS in   Alert and deny   mode to detect and prevent
 malicious network activity. This feature might introduce a
 performance penalty. Understand the effect on your
 workload so you can plan accordingly.
 Configure Azure Firewall deployments
 with a minimum of five public IP
 addresses for deployments that are
 susceptible to   SNAT port exhaustion .
 Azure Firewall supports 2,496 ports for each public IP
 address that each back-end Azure Virtual Machine Scale
 Sets instance uses. This configuration increases the available
 SNAT ports by five times.
 By default, Azure Firewall deploys two Virtual Machine Scale
 Sets instances that support 4,992 ports for each flow
 destination IP, destination port, and TCP or UDP protocol.
 The firewall scales up to a maximum of 20 instances.
 Configure   prescaling capabilities   and
 monitor the Observed Capacity metric for
 capacity planning and visibility into
 Enables proactive capacity management based on metrics
 and allows you to set alerts for reliable scaling operations
 during expected traffic increases.
 Configuration recommendations
 ﾉ   Expand table
Recommendation   Benefit
 activity.
 Use prescaling to allocate capacity units
 for anticipated traffic increases, in
 advance.
 There's added benefit that you pay only for provisioned
 capacity units with flexibility to adjust as needs evolve.
 Azure provides an extensive set of built-in policies related to Azure Firewall and its
 dependencies. Some of the preceding recommendations can be audited through Azure Policy.
 For example, you can check whether:
 Network interfaces shouldn't have public IPs   . This policy denies network interfaces that
 are configured with a public IP. Public IP addresses allow internet resources to
 communicate inbound to Azure resources, and Azure resources can communicate
 outbound to the internet.
 All internet traffic should be routed via your deployed Azure Firewall instance   . Azure
 Security Center identifies that some of your subnets aren't protected with a next
 generation firewall. Protect your subnets from potential threats. Use Azure Firewall or a
 supported next generation firewall to restrict access to your subnets.
 For comprehensive governance, review the   Azure Policy built-in definitions for Azure Firewall
 and other policies that might affect the security of the network.
 Azure Advisor is a personalized cloud consultant that helps you follow best practices to
 optimize your Azure deployments.
 For more information, see   Azure Advisor .
 Foundational architecture that demonstrates the key recommendations:   Hub-spoke network
 topology in Azure .
 See the following resources that demonstrate the recommendations in this article.
 Azure policies
 Azure Advisor recommendations
 Example architecture
 Next steps
Use the following reference architectures as examples of how to apply this article's
 guidance to a workload:
 Hub-spoke network topology in Azure
 Azure Firewall architecture overview
 Use Azure Firewall to help protect an Azure Kubernetes Service (AKS) cluster
 Use the following resources to improve your implementation expertise:
 Azure Firewall documentation
 What is Firewall Manager?
 See other resources:
 Azure Firewall service limits, quotas, and constraints
 Azure security baseline for Azure Firewall
 Use the Azure portal to deploy and configure Azure Firewall and policy
 Configure Azure Firewall in a Virtual WAN hub
 Last updated on   11/21/2025

---
## 🔗 Related Context Links

* **Pillars**: [Reliability](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/reliability.md) | [Security](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/security.md) | [Performance Efficiency](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/performance_efficiency.md)
* **Pillar Matrix**: [Pillars Matrix](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/pillars/pillars_matrix.md)
