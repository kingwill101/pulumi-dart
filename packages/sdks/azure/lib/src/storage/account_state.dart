// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_azure_files_authentication.dart';
import 'account_blob_properties.dart';
import 'account_custom_domain.dart';
import 'account_customer_managed_key.dart';
import 'account_identity.dart';
import 'account_immutability_policy.dart';
import 'account_network_rules.dart';
import 'account_queue_properties.dart';
import 'account_routing.dart';
import 'account_sas_policy.dart';
import 'account_share_properties.dart';
import 'account_static_website.dart';

/// Input properties used for looking up and filtering Account resources.
class const AccountState({
  /// Defines the access tier for `BlobStorage`, `FileStorage` and `StorageV2` accounts. Valid options are `Hot`, `Cool`, `Cold`, `Smart` and `Premium`. Defaults to `Hot`.
  final pulumi.Input<String?>? accessTier,

  /// Defines the Kind of account. Valid options are `BlobStorage`, `BlockBlobStorage`, `FileStorage`, `Storage` and `StorageV2`. Defaults to `StorageV2`.
  ///
  /// &gt; **Note:** Changing the `accountKind` value from `Storage` to `StorageV2` will not trigger a force new on the storage account, it will only upgrade the existing storage account from `Storage` to `StorageV2` keeping the existing storage account in place.
  final pulumi.Input<String?>? accountKind,

  /// Defines the type of replication to use for this storage account. Valid options are `LRS`, `GRS`, `RAGRS`, `ZRS`, `GZRS` and `RAGZRS`. Changing this forces a new resource to be created when types `LRS`, `GRS` and `RAGRS` are changed to `ZRS`, `GZRS` or `RAGZRS` and vice versa.
  final pulumi.Input<String?>? accountReplicationType,

  /// Defines the Tier to use for this storage account. Valid options are `Standard` and `Premium`. For `BlockBlobStorage` and `FileStorage` accounts only `Premium` is valid. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Blobs with a tier of `Premium` are of account kind `StorageV2`.
  final pulumi.Input<String?>? accountTier,

  /// Allow or disallow nested items within this Account to opt into being public. Defaults to `true`.
  ///
  /// &gt; **Note:** At this time `allowNestedItemsToBePublic` is only supported in the Public Cloud, China Cloud, and US Government Cloud.
  final pulumi.Input<bool?>? allowNestedItemsToBePublic,

  /// The permitted scope for copy operations between storage accounts. Possible values are `AAD`, `PrivateLink` and `All`.
  final pulumi.Input<String?>? allowedCopyScope,

  /// A `azureFilesAuthentication` block as defined below.
  final pulumi.Input<AccountAzureFilesAuthentication?>?
  azureFilesAuthentication,

  /// A `blobProperties` block as defined below.
  final pulumi.Input<AccountBlobProperties?>? blobProperties,

  /// Should cross Tenant replication be enabled? Defaults to `false`.
  final pulumi.Input<bool?>? crossTenantReplicationEnabled,

  /// A `customDomain` block as documented below.
  final pulumi.Input<AccountCustomDomain?>? customDomain,

  /// A `customerManagedKey` block as documented below.
  ///
  /// &gt; **Note:** It's possible to define a Customer Managed Key both within either the `customerManagedKey` block or by using the `azure.storage.CustomerManagedKey` resource. However, it's not possible to use both methods to manage a Customer Managed Key for a Storage Account, since these will conflict. When using the `azure.storage.CustomerManagedKey` resource, you will need to use `ignoreChanges` on the `customerManagedKey` block.
  final pulumi.Input<AccountCustomerManagedKey?>? customerManagedKey,

  /// Default to Azure Active Directory authorization in the Azure portal when accessing the Storage Account. The default value is `false`
  final pulumi.Input<bool?>? defaultToOauthAuthentication,

  /// Specifies which DNS endpoint type to use. Possible values are `Standard` and `AzureDnsZone`. Defaults to `Standard`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Azure DNS zone support requires `PartitionedDns` feature to be enabled. To enable this feature for your subscription, use the following command: `az feature register --namespace "Microsoft.Storage" --name "PartitionedDns"`.
  final pulumi.Input<String?>? dnsEndpointType,

  /// Specifies the Edge Zone within the Azure Region where this Storage Account should exist. Changing this forces a new Storage Account to be created.
  final pulumi.Input<String?>? edgeZone,

  /// Boolean flag which forces HTTPS if enabled, see [here](https://docs.microsoft.com/azure/storage/storage-require-secure-transfer/) for more information. Defaults to `true`.
  final pulumi.Input<bool?>? httpsTrafficOnlyEnabled,

  /// An `identity` block as defined below.
  final pulumi.Input<AccountIdentity?>? identity,

  /// An `immutabilityPolicy` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<AccountImmutabilityPolicy?>? immutabilityPolicy,

  /// Is infrastructure encryption enabled? Changing this forces a new resource to be created. Defaults to `false`.
  ///
  /// &gt; **Note:** This can only be `true` when `accountKind` is `StorageV2` or when `accountTier` is `Premium` *and* `accountKind` is one of `BlockBlobStorage` or `FileStorage`.
  final pulumi.Input<bool?>? infrastructureEncryptionEnabled,

  /// Is Hierarchical Namespace enabled? This can be used with Azure Data Lake Storage Gen 2 ([see here for more information](https://docs.microsoft.com/azure/storage/blobs/data-lake-storage-quickstart-create-account/)). Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This can only be `true` when `accountTier` is `Standard` or when `accountTier` is `Premium` *and* `accountKind` is `BlockBlobStorage`
  final pulumi.Input<bool?>? isHnsEnabled,

  /// Are Large File Shares Enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** Large File Shares are enabled by default when using an `accountKind` of `FileStorage`.
  final pulumi.Input<bool?>? largeFileShareEnabled,

  /// Is Local User Enabled? Defaults to `true`.
  final pulumi.Input<bool?>? localUserEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The minimum supported TLS version for the storage account. Possible values are `TLS1_0`, `TLS1_1` and `TLS1_2`. Defaults to `TLS1_2` for new storage accounts.
  ///
  /// &gt; **Note:** Azure Services will require TLS 1.2+ by August 2025, please see this [announcement](https://azure.microsoft.com/en-us/updates/v2/update-retirement-tls1-0-tls1-1-versions-azure-services/) for more.
  ///
  /// &gt; **Note:** At this time `minTlsVersion` is only supported in the Public Cloud, China Cloud, and US Government Cloud.
  final pulumi.Input<String?>? minTlsVersion,

  /// Specifies the name of the storage account. Only lowercase Alphanumeric characters allowed. Changing this forces a new resource to be created. This must be unique across the entire Azure service, not just within the resource group.
  final pulumi.Input<String?>? name,

  /// A `networkRules` block as documented below.
  final pulumi.Input<AccountNetworkRules?>? networkRules,

  /// Is NFSv3 protocol enabled? Changing this forces a new resource to be created. Defaults to `false`.
  ///
  /// &gt; **Note:** This can only be `true` when `accountTier` is `Standard` and `accountKind` is `StorageV2`, or `accountTier` is `Premium` and `accountKind` is `BlockBlobStorage`. Additionally, the `isHnsEnabled` is `true` and `accountReplicationType` must be `LRS` or `RAGRS`.
  final pulumi.Input<bool?>? nfsv3Enabled,

  /// The primary access key for the storage account.
  final pulumi.Input<String?>? primaryAccessKey,

  /// The connection string associated with the primary blob location.
  final pulumi.Input<String?>? primaryBlobConnectionString,

  /// The endpoint URL for blob storage in the primary location.
  final pulumi.Input<String?>? primaryBlobEndpoint,

  /// The hostname with port if applicable for blob storage in the primary location.
  final pulumi.Input<String?>? primaryBlobHost,

  /// The internet routing endpoint URL for blob storage in the primary location.
  final pulumi.Input<String?>? primaryBlobInternetEndpoint,

  /// The internet routing hostname with port if applicable for blob storage in the primary location.
  final pulumi.Input<String?>? primaryBlobInternetHost,

  /// The microsoft routing endpoint URL for blob storage in the primary location.
  final pulumi.Input<String?>? primaryBlobMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for blob storage in the primary location.
  final pulumi.Input<String?>? primaryBlobMicrosoftHost,

  /// The connection string associated with the primary location.
  final pulumi.Input<String?>? primaryConnectionString,

  /// The endpoint URL for DFS storage in the primary location.
  final pulumi.Input<String?>? primaryDfsEndpoint,

  /// The hostname with port if applicable for DFS storage in the primary location.
  final pulumi.Input<String?>? primaryDfsHost,

  /// The internet routing endpoint URL for DFS storage in the primary location.
  final pulumi.Input<String?>? primaryDfsInternetEndpoint,

  /// The internet routing hostname with port if applicable for DFS storage in the primary location.
  final pulumi.Input<String?>? primaryDfsInternetHost,

  /// The microsoft routing endpoint URL for DFS storage in the primary location.
  final pulumi.Input<String?>? primaryDfsMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for DFS storage in the primary location.
  final pulumi.Input<String?>? primaryDfsMicrosoftHost,

  /// The endpoint URL for file storage in the primary location.
  final pulumi.Input<String?>? primaryFileEndpoint,

  /// The hostname with port if applicable for file storage in the primary location.
  final pulumi.Input<String?>? primaryFileHost,

  /// The internet routing endpoint URL for file storage in the primary location.
  final pulumi.Input<String?>? primaryFileInternetEndpoint,

  /// The internet routing hostname with port if applicable for file storage in the primary location.
  final pulumi.Input<String?>? primaryFileInternetHost,

  /// The microsoft routing endpoint URL for file storage in the primary location.
  final pulumi.Input<String?>? primaryFileMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for file storage in the primary location.
  final pulumi.Input<String?>? primaryFileMicrosoftHost,

  /// The primary location of the storage account.
  final pulumi.Input<String?>? primaryLocation,

  /// The endpoint URL for queue storage in the primary location.
  final pulumi.Input<String?>? primaryQueueEndpoint,

  /// The hostname with port if applicable for queue storage in the primary location.
  final pulumi.Input<String?>? primaryQueueHost,

  /// The microsoft routing endpoint URL for queue storage in the primary location.
  final pulumi.Input<String?>? primaryQueueMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for queue storage in the primary location.
  final pulumi.Input<String?>? primaryQueueMicrosoftHost,

  /// The endpoint URL for table storage in the primary location.
  final pulumi.Input<String?>? primaryTableEndpoint,

  /// The hostname with port if applicable for table storage in the primary location.
  final pulumi.Input<String?>? primaryTableHost,

  /// The microsoft routing endpoint URL for table storage in the primary location.
  final pulumi.Input<String?>? primaryTableMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for table storage in the primary location.
  final pulumi.Input<String?>? primaryTableMicrosoftHost,

  /// The endpoint URL for web storage in the primary location.
  final pulumi.Input<String?>? primaryWebEndpoint,

  /// The hostname with port if applicable for web storage in the primary location.
  final pulumi.Input<String?>? primaryWebHost,

  /// The internet routing endpoint URL for web storage in the primary location.
  final pulumi.Input<String?>? primaryWebInternetEndpoint,

  /// The internet routing hostname with port if applicable for web storage in the primary location.
  final pulumi.Input<String?>? primaryWebInternetHost,

  /// The microsoft routing endpoint URL for web storage in the primary location.
  final pulumi.Input<String?>? primaryWebMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for web storage in the primary location.
  final pulumi.Input<String?>? primaryWebMicrosoftHost,

  /// Specifies the version of the **provisioned** billing model (e.g. when `accountKind = "FileStorage"` for Storage File). Possible value is `V2`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? provisionedBillingModelVersion,

  /// Whether the public network access is enabled? Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The encryption type of the queue service. Possible values are `Service` and `Account`. Changing this forces a new resource to be created. Default value is `Service`.
  final pulumi.Input<String?>? queueEncryptionKeyType,

  /// A `queueProperties` block as defined below.
  ///
  /// &gt; **Note:** `queueProperties` can only be configured when `accountTier` is set to `Standard` and `accountKind` is set to either `Storage` or `StorageV2`.
  final pulumi.Input<AccountQueueProperties?>? queueProperties,

  /// The name of the resource group in which to create the storage account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `routing` block as defined below.
  final pulumi.Input<AccountRouting?>? routing,

  /// A `sasPolicy` block as defined below.
  final pulumi.Input<AccountSasPolicy?>? sasPolicy,

  /// The secondary access key for the storage account.
  final pulumi.Input<String?>? secondaryAccessKey,

  /// The connection string associated with the secondary blob location.
  final pulumi.Input<String?>? secondaryBlobConnectionString,

  /// The endpoint URL for blob storage in the secondary location.
  final pulumi.Input<String?>? secondaryBlobEndpoint,

  /// The hostname with port if applicable for blob storage in the secondary location.
  final pulumi.Input<String?>? secondaryBlobHost,

  /// The internet routing endpoint URL for blob storage in the secondary location.
  final pulumi.Input<String?>? secondaryBlobInternetEndpoint,

  /// The internet routing hostname with port if applicable for blob storage in the secondary location.
  final pulumi.Input<String?>? secondaryBlobInternetHost,

  /// The microsoft routing endpoint URL for blob storage in the secondary location.
  final pulumi.Input<String?>? secondaryBlobMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for blob storage in the secondary location.
  final pulumi.Input<String?>? secondaryBlobMicrosoftHost,

  /// The connection string associated with the secondary location.
  final pulumi.Input<String?>? secondaryConnectionString,

  /// The endpoint URL for DFS storage in the secondary location.
  final pulumi.Input<String?>? secondaryDfsEndpoint,

  /// The hostname with port if applicable for DFS storage in the secondary location.
  final pulumi.Input<String?>? secondaryDfsHost,

  /// The internet routing endpoint URL for DFS storage in the secondary location.
  final pulumi.Input<String?>? secondaryDfsInternetEndpoint,

  /// The internet routing hostname with port if applicable for DFS storage in the secondary location.
  final pulumi.Input<String?>? secondaryDfsInternetHost,

  /// The microsoft routing endpoint URL for DFS storage in the secondary location.
  final pulumi.Input<String?>? secondaryDfsMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for DFS storage in the secondary location.
  final pulumi.Input<String?>? secondaryDfsMicrosoftHost,

  /// The endpoint URL for file storage in the secondary location.
  final pulumi.Input<String?>? secondaryFileEndpoint,

  /// The hostname with port if applicable for file storage in the secondary location.
  final pulumi.Input<String?>? secondaryFileHost,

  /// The internet routing endpoint URL for file storage in the secondary location.
  final pulumi.Input<String?>? secondaryFileInternetEndpoint,

  /// The internet routing hostname with port if applicable for file storage in the secondary location.
  final pulumi.Input<String?>? secondaryFileInternetHost,

  /// The microsoft routing endpoint URL for file storage in the secondary location.
  final pulumi.Input<String?>? secondaryFileMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for file storage in the secondary location.
  final pulumi.Input<String?>? secondaryFileMicrosoftHost,

  /// The secondary location of the storage account.
  final pulumi.Input<String?>? secondaryLocation,

  /// The endpoint URL for queue storage in the secondary location.
  final pulumi.Input<String?>? secondaryQueueEndpoint,

  /// The hostname with port if applicable for queue storage in the secondary location.
  final pulumi.Input<String?>? secondaryQueueHost,

  /// The microsoft routing endpoint URL for queue storage in the secondary location.
  final pulumi.Input<String?>? secondaryQueueMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for queue storage in the secondary location.
  final pulumi.Input<String?>? secondaryQueueMicrosoftHost,

  /// The endpoint URL for table storage in the secondary location.
  final pulumi.Input<String?>? secondaryTableEndpoint,

  /// The hostname with port if applicable for table storage in the secondary location.
  final pulumi.Input<String?>? secondaryTableHost,

  /// The microsoft routing endpoint URL for table storage in the secondary location.
  final pulumi.Input<String?>? secondaryTableMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for table storage in the secondary location.
  final pulumi.Input<String?>? secondaryTableMicrosoftHost,

  /// The endpoint URL for web storage in the secondary location.
  final pulumi.Input<String?>? secondaryWebEndpoint,

  /// The hostname with port if applicable for web storage in the secondary location.
  final pulumi.Input<String?>? secondaryWebHost,

  /// The internet routing endpoint URL for web storage in the secondary location.
  final pulumi.Input<String?>? secondaryWebInternetEndpoint,

  /// The internet routing hostname with port if applicable for web storage in the secondary location.
  final pulumi.Input<String?>? secondaryWebInternetHost,

  /// The microsoft routing endpoint URL for web storage in the secondary location.
  final pulumi.Input<String?>? secondaryWebMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for web storage in the secondary location.
  final pulumi.Input<String?>? secondaryWebMicrosoftHost,

  /// Boolean, enable SFTP for the storage account
  ///
  /// &gt; **Note:** SFTP support requires `isHnsEnabled` set to `true`. [More information on SFTP support can be found here](https://learn.microsoft.com/azure/storage/blobs/secure-file-transfer-protocol-support). Defaults to `false`
  final pulumi.Input<bool?>? sftpEnabled,

  /// A `shareProperties` block as defined below.
  ///
  /// &gt; **Note:** `shareProperties` can only be configured when either `accountTier` is `Standard` and `accountKind` is either `Storage` or `StorageV2` - or when `accountTier` is `Premium` and `accountKind` is `FileStorage`.
  final pulumi.Input<AccountShareProperties?>? shareProperties,

  /// Indicates whether the storage account permits requests to be authorized with the account access key via Shared Key. If false, then all requests, including shared access signatures, must be authorized with Azure Active Directory (Azure AD). Defaults to `true`.
  ///
  /// &gt; **Note:** Terraform uses Shared Key Authorisation to provision Storage Containers, Blobs and other items - when Shared Key Access is disabled, you will need to enable the `storageUseAzuread` flag in the Provider block to use Azure AD for authentication, however not all Azure Storage services support Active Directory authentication.
  final pulumi.Input<bool?>? sharedAccessKeyEnabled,

  /// A `staticWebsite` block as defined below.
  ///
  /// &gt; **Note:** `staticWebsite` can only be set when the `accountKind` is set to `StorageV2` or `BlockBlobStorage`.
  ///
  /// &gt; **Note:** If `staticWebsite` is specified, the service will automatically create a `azure.storage.Container` named `$web`.
  final pulumi.Input<AccountStaticWebsite?>? staticWebsite,

  /// The encryption type of the table service. Possible values are `Service` and `Account`. Changing this forces a new resource to be created. Default value is `Service`.
  ///
  /// &gt; **Note:** `queueEncryptionKeyType` and `tableEncryptionKeyType` cannot be set to `Account` when `accountKind` is set `Storage`
  final pulumi.Input<String?>? tableEncryptionKeyType,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?accessTier,
      'accountKind': ?accountKind,
      'accountReplicationType': ?accountReplicationType,
      'accountTier': ?accountTier,
      'allowNestedItemsToBePublic': ?allowNestedItemsToBePublic,
      'allowedCopyScope': ?allowedCopyScope,
      'azureFilesAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            AccountAzureFilesAuthentication,
            Map<String, dynamic>
          >(azureFilesAuthentication, (value) => value.toMap()),
      'blobProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AccountBlobProperties,
            Map<String, dynamic>
          >(blobProperties, (value) => value.toMap()),
      'crossTenantReplicationEnabled': ?crossTenantReplicationEnabled,
      'customDomain':
          ?pulumi.Input.mapOptionalInputValue<
            AccountCustomDomain,
            Map<String, dynamic>
          >(customDomain, (value) => value.toMap()),
      'customerManagedKey':
          ?pulumi.Input.mapOptionalInputValue<
            AccountCustomerManagedKey,
            Map<String, dynamic>
          >(customerManagedKey, (value) => value.toMap()),
      'defaultToOauthAuthentication': ?defaultToOauthAuthentication,
      'dnsEndpointType': ?dnsEndpointType,
      'edgeZone': ?edgeZone,
      'httpsTrafficOnlyEnabled': ?httpsTrafficOnlyEnabled,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AccountIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'immutabilityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AccountImmutabilityPolicy,
            Map<String, dynamic>
          >(immutabilityPolicy, (value) => value.toMap()),
      'infrastructureEncryptionEnabled': ?infrastructureEncryptionEnabled,
      'isHnsEnabled': ?isHnsEnabled,
      'largeFileShareEnabled': ?largeFileShareEnabled,
      'localUserEnabled': ?localUserEnabled,
      'location': ?location,
      'minTlsVersion': ?minTlsVersion,
      'name': ?name,
      'networkRules':
          ?pulumi.Input.mapOptionalInputValue<
            AccountNetworkRules,
            Map<String, dynamic>
          >(networkRules, (value) => value.toMap()),
      'nfsv3Enabled': ?nfsv3Enabled,
      'primaryAccessKey': ?primaryAccessKey,
      'primaryBlobConnectionString': ?primaryBlobConnectionString,
      'primaryBlobEndpoint': ?primaryBlobEndpoint,
      'primaryBlobHost': ?primaryBlobHost,
      'primaryBlobInternetEndpoint': ?primaryBlobInternetEndpoint,
      'primaryBlobInternetHost': ?primaryBlobInternetHost,
      'primaryBlobMicrosoftEndpoint': ?primaryBlobMicrosoftEndpoint,
      'primaryBlobMicrosoftHost': ?primaryBlobMicrosoftHost,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryDfsEndpoint': ?primaryDfsEndpoint,
      'primaryDfsHost': ?primaryDfsHost,
      'primaryDfsInternetEndpoint': ?primaryDfsInternetEndpoint,
      'primaryDfsInternetHost': ?primaryDfsInternetHost,
      'primaryDfsMicrosoftEndpoint': ?primaryDfsMicrosoftEndpoint,
      'primaryDfsMicrosoftHost': ?primaryDfsMicrosoftHost,
      'primaryFileEndpoint': ?primaryFileEndpoint,
      'primaryFileHost': ?primaryFileHost,
      'primaryFileInternetEndpoint': ?primaryFileInternetEndpoint,
      'primaryFileInternetHost': ?primaryFileInternetHost,
      'primaryFileMicrosoftEndpoint': ?primaryFileMicrosoftEndpoint,
      'primaryFileMicrosoftHost': ?primaryFileMicrosoftHost,
      'primaryLocation': ?primaryLocation,
      'primaryQueueEndpoint': ?primaryQueueEndpoint,
      'primaryQueueHost': ?primaryQueueHost,
      'primaryQueueMicrosoftEndpoint': ?primaryQueueMicrosoftEndpoint,
      'primaryQueueMicrosoftHost': ?primaryQueueMicrosoftHost,
      'primaryTableEndpoint': ?primaryTableEndpoint,
      'primaryTableHost': ?primaryTableHost,
      'primaryTableMicrosoftEndpoint': ?primaryTableMicrosoftEndpoint,
      'primaryTableMicrosoftHost': ?primaryTableMicrosoftHost,
      'primaryWebEndpoint': ?primaryWebEndpoint,
      'primaryWebHost': ?primaryWebHost,
      'primaryWebInternetEndpoint': ?primaryWebInternetEndpoint,
      'primaryWebInternetHost': ?primaryWebInternetHost,
      'primaryWebMicrosoftEndpoint': ?primaryWebMicrosoftEndpoint,
      'primaryWebMicrosoftHost': ?primaryWebMicrosoftHost,
      'provisionedBillingModelVersion': ?provisionedBillingModelVersion,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'queueEncryptionKeyType': ?queueEncryptionKeyType,
      'queueProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AccountQueueProperties,
            Map<String, dynamic>
          >(queueProperties, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'routing':
          ?pulumi.Input.mapOptionalInputValue<
            AccountRouting,
            Map<String, dynamic>
          >(routing, (value) => value.toMap()),
      'sasPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AccountSasPolicy,
            Map<String, dynamic>
          >(sasPolicy, (value) => value.toMap()),
      'secondaryAccessKey': ?secondaryAccessKey,
      'secondaryBlobConnectionString': ?secondaryBlobConnectionString,
      'secondaryBlobEndpoint': ?secondaryBlobEndpoint,
      'secondaryBlobHost': ?secondaryBlobHost,
      'secondaryBlobInternetEndpoint': ?secondaryBlobInternetEndpoint,
      'secondaryBlobInternetHost': ?secondaryBlobInternetHost,
      'secondaryBlobMicrosoftEndpoint': ?secondaryBlobMicrosoftEndpoint,
      'secondaryBlobMicrosoftHost': ?secondaryBlobMicrosoftHost,
      'secondaryConnectionString': ?secondaryConnectionString,
      'secondaryDfsEndpoint': ?secondaryDfsEndpoint,
      'secondaryDfsHost': ?secondaryDfsHost,
      'secondaryDfsInternetEndpoint': ?secondaryDfsInternetEndpoint,
      'secondaryDfsInternetHost': ?secondaryDfsInternetHost,
      'secondaryDfsMicrosoftEndpoint': ?secondaryDfsMicrosoftEndpoint,
      'secondaryDfsMicrosoftHost': ?secondaryDfsMicrosoftHost,
      'secondaryFileEndpoint': ?secondaryFileEndpoint,
      'secondaryFileHost': ?secondaryFileHost,
      'secondaryFileInternetEndpoint': ?secondaryFileInternetEndpoint,
      'secondaryFileInternetHost': ?secondaryFileInternetHost,
      'secondaryFileMicrosoftEndpoint': ?secondaryFileMicrosoftEndpoint,
      'secondaryFileMicrosoftHost': ?secondaryFileMicrosoftHost,
      'secondaryLocation': ?secondaryLocation,
      'secondaryQueueEndpoint': ?secondaryQueueEndpoint,
      'secondaryQueueHost': ?secondaryQueueHost,
      'secondaryQueueMicrosoftEndpoint': ?secondaryQueueMicrosoftEndpoint,
      'secondaryQueueMicrosoftHost': ?secondaryQueueMicrosoftHost,
      'secondaryTableEndpoint': ?secondaryTableEndpoint,
      'secondaryTableHost': ?secondaryTableHost,
      'secondaryTableMicrosoftEndpoint': ?secondaryTableMicrosoftEndpoint,
      'secondaryTableMicrosoftHost': ?secondaryTableMicrosoftHost,
      'secondaryWebEndpoint': ?secondaryWebEndpoint,
      'secondaryWebHost': ?secondaryWebHost,
      'secondaryWebInternetEndpoint': ?secondaryWebInternetEndpoint,
      'secondaryWebInternetHost': ?secondaryWebInternetHost,
      'secondaryWebMicrosoftEndpoint': ?secondaryWebMicrosoftEndpoint,
      'secondaryWebMicrosoftHost': ?secondaryWebMicrosoftHost,
      'sftpEnabled': ?sftpEnabled,
      'shareProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AccountShareProperties,
            Map<String, dynamic>
          >(shareProperties, (value) => value.toMap()),
      'sharedAccessKeyEnabled': ?sharedAccessKeyEnabled,
      'staticWebsite':
          ?pulumi.Input.mapOptionalInputValue<
            AccountStaticWebsite,
            Map<String, dynamic>
          >(staticWebsite, (value) => value.toMap()),
      'tableEncryptionKeyType': ?tableEncryptionKeyType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeOptionalInput(
        map['accessTier'],
        pulumi.decodeString,
      ),
      accountKind: pulumi.decodeOptionalInput(
        map['accountKind'],
        pulumi.decodeString,
      ),
      accountReplicationType: pulumi.decodeOptionalInput(
        map['accountReplicationType'],
        pulumi.decodeString,
      ),
      accountTier: pulumi.decodeOptionalInput(
        map['accountTier'],
        pulumi.decodeString,
      ),
      allowNestedItemsToBePublic: pulumi.decodeOptionalInput(
        map['allowNestedItemsToBePublic'],
        pulumi.decodeBool,
      ),
      allowedCopyScope: pulumi.decodeOptionalInput(
        map['allowedCopyScope'],
        pulumi.decodeString,
      ),
      azureFilesAuthentication: pulumi.decodeOptionalObjectInput(
        map['azureFilesAuthentication'],
        AccountAzureFilesAuthentication.fromMap,
      ),
      blobProperties: pulumi.decodeOptionalObjectInput(
        map['blobProperties'],
        AccountBlobProperties.fromMap,
      ),
      crossTenantReplicationEnabled: pulumi.decodeOptionalInput(
        map['crossTenantReplicationEnabled'],
        pulumi.decodeBool,
      ),
      customDomain: pulumi.decodeOptionalObjectInput(
        map['customDomain'],
        AccountCustomDomain.fromMap,
      ),
      customerManagedKey: pulumi.decodeOptionalObjectInput(
        map['customerManagedKey'],
        AccountCustomerManagedKey.fromMap,
      ),
      defaultToOauthAuthentication: pulumi.decodeOptionalInput(
        map['defaultToOauthAuthentication'],
        pulumi.decodeBool,
      ),
      dnsEndpointType: pulumi.decodeOptionalInput(
        map['dnsEndpointType'],
        pulumi.decodeString,
      ),
      edgeZone: pulumi.decodeOptionalInput(
        map['edgeZone'],
        pulumi.decodeString,
      ),
      httpsTrafficOnlyEnabled: pulumi.decodeOptionalInput(
        map['httpsTrafficOnlyEnabled'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AccountIdentity.fromMap,
      ),
      immutabilityPolicy: pulumi.decodeOptionalObjectInput(
        map['immutabilityPolicy'],
        AccountImmutabilityPolicy.fromMap,
      ),
      infrastructureEncryptionEnabled: pulumi.decodeOptionalInput(
        map['infrastructureEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      isHnsEnabled: pulumi.decodeOptionalInput(
        map['isHnsEnabled'],
        pulumi.decodeBool,
      ),
      largeFileShareEnabled: pulumi.decodeOptionalInput(
        map['largeFileShareEnabled'],
        pulumi.decodeBool,
      ),
      localUserEnabled: pulumi.decodeOptionalInput(
        map['localUserEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minTlsVersion: pulumi.decodeOptionalInput(
        map['minTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkRules: pulumi.decodeOptionalObjectInput(
        map['networkRules'],
        AccountNetworkRules.fromMap,
      ),
      nfsv3Enabled: pulumi.decodeOptionalInput(
        map['nfsv3Enabled'],
        pulumi.decodeBool,
      ),
      primaryAccessKey: pulumi.decodeOptionalInput(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      primaryBlobConnectionString: pulumi.decodeOptionalInput(
        map['primaryBlobConnectionString'],
        pulumi.decodeString,
      ),
      primaryBlobEndpoint: pulumi.decodeOptionalInput(
        map['primaryBlobEndpoint'],
        pulumi.decodeString,
      ),
      primaryBlobHost: pulumi.decodeOptionalInput(
        map['primaryBlobHost'],
        pulumi.decodeString,
      ),
      primaryBlobInternetEndpoint: pulumi.decodeOptionalInput(
        map['primaryBlobInternetEndpoint'],
        pulumi.decodeString,
      ),
      primaryBlobInternetHost: pulumi.decodeOptionalInput(
        map['primaryBlobInternetHost'],
        pulumi.decodeString,
      ),
      primaryBlobMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['primaryBlobMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryBlobMicrosoftHost: pulumi.decodeOptionalInput(
        map['primaryBlobMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryConnectionString: pulumi.decodeOptionalInput(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryDfsEndpoint: pulumi.decodeOptionalInput(
        map['primaryDfsEndpoint'],
        pulumi.decodeString,
      ),
      primaryDfsHost: pulumi.decodeOptionalInput(
        map['primaryDfsHost'],
        pulumi.decodeString,
      ),
      primaryDfsInternetEndpoint: pulumi.decodeOptionalInput(
        map['primaryDfsInternetEndpoint'],
        pulumi.decodeString,
      ),
      primaryDfsInternetHost: pulumi.decodeOptionalInput(
        map['primaryDfsInternetHost'],
        pulumi.decodeString,
      ),
      primaryDfsMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['primaryDfsMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryDfsMicrosoftHost: pulumi.decodeOptionalInput(
        map['primaryDfsMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryFileEndpoint: pulumi.decodeOptionalInput(
        map['primaryFileEndpoint'],
        pulumi.decodeString,
      ),
      primaryFileHost: pulumi.decodeOptionalInput(
        map['primaryFileHost'],
        pulumi.decodeString,
      ),
      primaryFileInternetEndpoint: pulumi.decodeOptionalInput(
        map['primaryFileInternetEndpoint'],
        pulumi.decodeString,
      ),
      primaryFileInternetHost: pulumi.decodeOptionalInput(
        map['primaryFileInternetHost'],
        pulumi.decodeString,
      ),
      primaryFileMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['primaryFileMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryFileMicrosoftHost: pulumi.decodeOptionalInput(
        map['primaryFileMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryLocation: pulumi.decodeOptionalInput(
        map['primaryLocation'],
        pulumi.decodeString,
      ),
      primaryQueueEndpoint: pulumi.decodeOptionalInput(
        map['primaryQueueEndpoint'],
        pulumi.decodeString,
      ),
      primaryQueueHost: pulumi.decodeOptionalInput(
        map['primaryQueueHost'],
        pulumi.decodeString,
      ),
      primaryQueueMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['primaryQueueMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryQueueMicrosoftHost: pulumi.decodeOptionalInput(
        map['primaryQueueMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryTableEndpoint: pulumi.decodeOptionalInput(
        map['primaryTableEndpoint'],
        pulumi.decodeString,
      ),
      primaryTableHost: pulumi.decodeOptionalInput(
        map['primaryTableHost'],
        pulumi.decodeString,
      ),
      primaryTableMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['primaryTableMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryTableMicrosoftHost: pulumi.decodeOptionalInput(
        map['primaryTableMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryWebEndpoint: pulumi.decodeOptionalInput(
        map['primaryWebEndpoint'],
        pulumi.decodeString,
      ),
      primaryWebHost: pulumi.decodeOptionalInput(
        map['primaryWebHost'],
        pulumi.decodeString,
      ),
      primaryWebInternetEndpoint: pulumi.decodeOptionalInput(
        map['primaryWebInternetEndpoint'],
        pulumi.decodeString,
      ),
      primaryWebInternetHost: pulumi.decodeOptionalInput(
        map['primaryWebInternetHost'],
        pulumi.decodeString,
      ),
      primaryWebMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['primaryWebMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryWebMicrosoftHost: pulumi.decodeOptionalInput(
        map['primaryWebMicrosoftHost'],
        pulumi.decodeString,
      ),
      provisionedBillingModelVersion: pulumi.decodeOptionalInput(
        map['provisionedBillingModelVersion'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      queueEncryptionKeyType: pulumi.decodeOptionalInput(
        map['queueEncryptionKeyType'],
        pulumi.decodeString,
      ),
      queueProperties: pulumi.decodeOptionalObjectInput(
        map['queueProperties'],
        AccountQueueProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routing: pulumi.decodeOptionalObjectInput(
        map['routing'],
        AccountRouting.fromMap,
      ),
      sasPolicy: pulumi.decodeOptionalObjectInput(
        map['sasPolicy'],
        AccountSasPolicy.fromMap,
      ),
      secondaryAccessKey: pulumi.decodeOptionalInput(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryBlobConnectionString: pulumi.decodeOptionalInput(
        map['secondaryBlobConnectionString'],
        pulumi.decodeString,
      ),
      secondaryBlobEndpoint: pulumi.decodeOptionalInput(
        map['secondaryBlobEndpoint'],
        pulumi.decodeString,
      ),
      secondaryBlobHost: pulumi.decodeOptionalInput(
        map['secondaryBlobHost'],
        pulumi.decodeString,
      ),
      secondaryBlobInternetEndpoint: pulumi.decodeOptionalInput(
        map['secondaryBlobInternetEndpoint'],
        pulumi.decodeString,
      ),
      secondaryBlobInternetHost: pulumi.decodeOptionalInput(
        map['secondaryBlobInternetHost'],
        pulumi.decodeString,
      ),
      secondaryBlobMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['secondaryBlobMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryBlobMicrosoftHost: pulumi.decodeOptionalInput(
        map['secondaryBlobMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptionalInput(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryDfsEndpoint: pulumi.decodeOptionalInput(
        map['secondaryDfsEndpoint'],
        pulumi.decodeString,
      ),
      secondaryDfsHost: pulumi.decodeOptionalInput(
        map['secondaryDfsHost'],
        pulumi.decodeString,
      ),
      secondaryDfsInternetEndpoint: pulumi.decodeOptionalInput(
        map['secondaryDfsInternetEndpoint'],
        pulumi.decodeString,
      ),
      secondaryDfsInternetHost: pulumi.decodeOptionalInput(
        map['secondaryDfsInternetHost'],
        pulumi.decodeString,
      ),
      secondaryDfsMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['secondaryDfsMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryDfsMicrosoftHost: pulumi.decodeOptionalInput(
        map['secondaryDfsMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryFileEndpoint: pulumi.decodeOptionalInput(
        map['secondaryFileEndpoint'],
        pulumi.decodeString,
      ),
      secondaryFileHost: pulumi.decodeOptionalInput(
        map['secondaryFileHost'],
        pulumi.decodeString,
      ),
      secondaryFileInternetEndpoint: pulumi.decodeOptionalInput(
        map['secondaryFileInternetEndpoint'],
        pulumi.decodeString,
      ),
      secondaryFileInternetHost: pulumi.decodeOptionalInput(
        map['secondaryFileInternetHost'],
        pulumi.decodeString,
      ),
      secondaryFileMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['secondaryFileMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryFileMicrosoftHost: pulumi.decodeOptionalInput(
        map['secondaryFileMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryLocation: pulumi.decodeOptionalInput(
        map['secondaryLocation'],
        pulumi.decodeString,
      ),
      secondaryQueueEndpoint: pulumi.decodeOptionalInput(
        map['secondaryQueueEndpoint'],
        pulumi.decodeString,
      ),
      secondaryQueueHost: pulumi.decodeOptionalInput(
        map['secondaryQueueHost'],
        pulumi.decodeString,
      ),
      secondaryQueueMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['secondaryQueueMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryQueueMicrosoftHost: pulumi.decodeOptionalInput(
        map['secondaryQueueMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryTableEndpoint: pulumi.decodeOptionalInput(
        map['secondaryTableEndpoint'],
        pulumi.decodeString,
      ),
      secondaryTableHost: pulumi.decodeOptionalInput(
        map['secondaryTableHost'],
        pulumi.decodeString,
      ),
      secondaryTableMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['secondaryTableMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryTableMicrosoftHost: pulumi.decodeOptionalInput(
        map['secondaryTableMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryWebEndpoint: pulumi.decodeOptionalInput(
        map['secondaryWebEndpoint'],
        pulumi.decodeString,
      ),
      secondaryWebHost: pulumi.decodeOptionalInput(
        map['secondaryWebHost'],
        pulumi.decodeString,
      ),
      secondaryWebInternetEndpoint: pulumi.decodeOptionalInput(
        map['secondaryWebInternetEndpoint'],
        pulumi.decodeString,
      ),
      secondaryWebInternetHost: pulumi.decodeOptionalInput(
        map['secondaryWebInternetHost'],
        pulumi.decodeString,
      ),
      secondaryWebMicrosoftEndpoint: pulumi.decodeOptionalInput(
        map['secondaryWebMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryWebMicrosoftHost: pulumi.decodeOptionalInput(
        map['secondaryWebMicrosoftHost'],
        pulumi.decodeString,
      ),
      sftpEnabled: pulumi.decodeOptionalInput(
        map['sftpEnabled'],
        pulumi.decodeBool,
      ),
      shareProperties: pulumi.decodeOptionalObjectInput(
        map['shareProperties'],
        AccountShareProperties.fromMap,
      ),
      sharedAccessKeyEnabled: pulumi.decodeOptionalInput(
        map['sharedAccessKeyEnabled'],
        pulumi.decodeBool,
      ),
      staticWebsite: pulumi.decodeOptionalObjectInput(
        map['staticWebsite'],
        AccountStaticWebsite.fromMap,
      ),
      tableEncryptionKeyType: pulumi.decodeOptionalInput(
        map['tableEncryptionKeyType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
