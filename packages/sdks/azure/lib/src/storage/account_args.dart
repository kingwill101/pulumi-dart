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

/// {@template pulumi_storage_account_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_storage_account_account_args_doc}
class const AccountArgs({
  /// Defines the access tier for `BlobStorage`, `FileStorage` and `StorageV2` accounts. Valid options are `Hot`, `Cool`, `Cold`, `Smart` and `Premium`. Defaults to `Hot`.
  final pulumi.Input<String?>? accessTier,

  /// Defines the Kind of account. Valid options are `BlobStorage`, `BlockBlobStorage`, `FileStorage`, `Storage` and `StorageV2`. Defaults to `StorageV2`.
  ///
  /// &gt; **Note:** Changing the `accountKind` value from `Storage` to `StorageV2` will not trigger a force new on the storage account, it will only upgrade the existing storage account from `Storage` to `StorageV2` keeping the existing storage account in place.
  final pulumi.Input<String?>? accountKind,

  /// Defines the type of replication to use for this storage account. Valid options are `LRS`, `GRS`, `RAGRS`, `ZRS`, `GZRS` and `RAGZRS`. Changing this forces a new resource to be created when types `LRS`, `GRS` and `RAGRS` are changed to `ZRS`, `GZRS` or `RAGZRS` and vice versa.
  required final pulumi.Input<String> accountReplicationType,

  /// Defines the Tier to use for this storage account. Valid options are `Standard` and `Premium`. For `BlockBlobStorage` and `FileStorage` accounts only `Premium` is valid. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Blobs with a tier of `Premium` are of account kind `StorageV2`.
  required final pulumi.Input<String> accountTier,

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
  required final pulumi.Input<String> resourceGroupName,

  /// A `routing` block as defined below.
  final pulumi.Input<AccountRouting?>? routing,

  /// A `sasPolicy` block as defined below.
  final pulumi.Input<AccountSasPolicy?>? sasPolicy,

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
      'accountReplicationType': accountReplicationType,
      'accountTier': accountTier,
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
      'provisionedBillingModelVersion': ?provisionedBillingModelVersion,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'queueEncryptionKeyType': ?queueEncryptionKeyType,
      'queueProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AccountQueueProperties,
            Map<String, dynamic>
          >(queueProperties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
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
      accountReplicationType: pulumi.decodeInput(
        map['accountReplicationType'],
        pulumi.decodeString,
      ),
      accountTier: pulumi.decodeInput(map['accountTier'], pulumi.decodeString),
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
      resourceGroupName: pulumi.decodeInput(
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
