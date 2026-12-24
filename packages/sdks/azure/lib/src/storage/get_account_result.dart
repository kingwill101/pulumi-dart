// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_azure_files_authentication.dart';
import 'get_account_custom_domain.dart';
import 'get_account_identity.dart';

/// Result data returned by getAccount.
class const GetAccountResult({
  /// The access tier for `BlobStorage` accounts.
  final String? accessTier,

  /// The Kind of account.
  final String? accountKind,

  /// The type of replication used for this storage account.
  final String? accountReplicationType,

  /// The Tier of this storage account.
  final String? accountTier,

  /// Can nested items in the storage account opt into allowing public access?
  final bool? allowNestedItemsToBePublic,

  /// A `azureFilesAuthentication` block as documented below.
  final List<GetAccountAzureFilesAuthentication>? azureFilesAuthentications,

  /// supports the following:
  final List<GetAccountCustomDomain>? customDomains,

  /// Which DNS endpoint type is used - either `Standard` or `AzureDnsZone`.
  final String? dnsEndpointType,

  /// Is traffic only allowed via HTTPS? See [here](https://docs.microsoft.com/azure/storage/storage-require-secure-transfer/) for more information.
  final bool? httpsTrafficOnlyEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as documented below.
  final List<GetAccountIdentity>? identities,

  /// Is infrastructure encryption enabled? See [here](https://docs.microsoft.com/azure/storage/common/infrastructure-encryption-enable/)
  /// for more information.
  final bool? infrastructureEncryptionEnabled,

  /// Is Hierarchical Namespace enabled?
  final bool? isHnsEnabled,

  /// The Azure location where the Storage Account exists
  final String? location,

  /// The minimum supported TLS version for this storage account.
  final String? minTlsVersion,

  /// The Custom Domain Name used for the Storage Account.
  final String? name,

  /// Is NFSv3 protocol enabled?
  final bool? nfsv3Enabled,

  /// The primary access key for the Storage Account.
  final String? primaryAccessKey,

  /// The connection string associated with the primary blob location
  final String? primaryBlobConnectionString,

  /// The endpoint URL for blob storage in the primary location.
  final String? primaryBlobEndpoint,

  /// The hostname with port if applicable for blob storage in the primary location.
  final String? primaryBlobHost,

  /// The internet routing endpoint URL for blob storage in the primary location.
  final String? primaryBlobInternetEndpoint,

  /// The internet routing hostname with port if applicable for blob storage in the primary location.
  final String? primaryBlobInternetHost,

  /// The microsoft routing endpoint URL for blob storage in the primary location.
  final String? primaryBlobMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for blob storage in the primary location.
  final String? primaryBlobMicrosoftHost,

  /// The connection string associated with the primary location
  final String? primaryConnectionString,

  /// The endpoint URL for DFS storage in the primary location.
  final String? primaryDfsEndpoint,

  /// The hostname with port if applicable for DFS storage in the primary location.
  final String? primaryDfsHost,

  /// The internet routing endpoint URL for DFS storage in the primary location.
  final String? primaryDfsInternetEndpoint,

  /// The internet routing hostname with port if applicable for DFS storage in the primary location.
  final String? primaryDfsInternetHost,

  /// The microsoft routing endpoint URL for DFS storage in the primary location.
  final String? primaryDfsMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for DFS storage in the primary location.
  final String? primaryDfsMicrosoftHost,

  /// The endpoint URL for file storage in the primary location.
  final String? primaryFileEndpoint,

  /// The hostname with port if applicable for file storage in the primary location.
  final String? primaryFileHost,

  /// The internet routing endpoint URL for file storage in the primary location.
  final String? primaryFileInternetEndpoint,

  /// The internet routing hostname with port if applicable for file storage in the primary location.
  final String? primaryFileInternetHost,

  /// The microsoft routing endpoint URL for file storage in the primary location.
  final String? primaryFileMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for file storage in the primary location.
  final String? primaryFileMicrosoftHost,

  /// The primary location of the Storage Account.
  final String? primaryLocation,

  /// The endpoint URL for queue storage in the primary location.
  final String? primaryQueueEndpoint,

  /// The hostname with port if applicable for queue storage in the primary location.
  final String? primaryQueueHost,

  /// The microsoft routing endpoint URL for queue storage in the primary location.
  final String? primaryQueueMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for queue storage in the primary location.
  final String? primaryQueueMicrosoftHost,

  /// The endpoint URL for table storage in the primary location.
  final String? primaryTableEndpoint,

  /// The hostname with port if applicable for table storage in the primary location.
  final String? primaryTableHost,

  /// The microsoft routing endpoint URL for table storage in the primary location.
  final String? primaryTableMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for table storage in the primary location.
  final String? primaryTableMicrosoftHost,

  /// The endpoint URL for web storage in the primary location.
  final String? primaryWebEndpoint,

  /// The hostname with port if applicable for web storage in the primary location.
  final String? primaryWebHost,

  /// The internet routing endpoint URL for web storage in the primary location.
  final String? primaryWebInternetEndpoint,

  /// The internet routing hostname with port if applicable for web storage in the primary location.
  final String? primaryWebInternetHost,

  /// The microsoft routing endpoint URL for web storage in the primary location.
  final String? primaryWebMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for web storage in the primary location.
  final String? primaryWebMicrosoftHost,

  /// The encryption key type of the queue.
  final String? queueEncryptionKeyType,
  final String? resourceGroupName,

  /// The secondary access key for the Storage Account.
  final String? secondaryAccessKey,

  /// The connection string associated with the secondary blob location
  final String? secondaryBlobConnectionString,

  /// The endpoint URL for blob storage in the secondary location.
  final String? secondaryBlobEndpoint,

  /// The hostname with port if applicable for blob storage in the secondary location.
  final String? secondaryBlobHost,

  /// The internet routing endpoint URL for blob storage in the secondary location.
  final String? secondaryBlobInternetEndpoint,

  /// The internet routing hostname with port if applicable for blob storage in the secondary location.
  final String? secondaryBlobInternetHost,

  /// The microsoft routing endpoint URL for blob storage in the secondary location.
  final String? secondaryBlobMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for blob storage in the secondary location.
  final String? secondaryBlobMicrosoftHost,

  /// The connection string associated with the secondary location
  final String? secondaryConnectionString,

  /// The endpoint URL for DFS storage in the secondary location.
  final String? secondaryDfsEndpoint,

  /// The hostname with port if applicable for DFS storage in the secondary location.
  final String? secondaryDfsHost,

  /// The internet routing endpoint URL for DFS storage in the secondary location.
  final String? secondaryDfsInternetEndpoint,

  /// The internet routing hostname with port if applicable for DFS storage in the secondary location.
  final String? secondaryDfsInternetHost,

  /// The microsoft routing endpoint URL for DFS storage in the secondary location.
  final String? secondaryDfsMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for DFS storage in the secondary location.
  final String? secondaryDfsMicrosoftHost,

  /// The endpoint URL for file storage in the secondary location.
  final String? secondaryFileEndpoint,

  /// The hostname with port if applicable for file storage in the secondary location.
  final String? secondaryFileHost,

  /// The internet routing endpoint URL for file storage in the secondary location.
  final String? secondaryFileInternetEndpoint,

  /// The internet routing hostname with port if applicable for file storage in the secondary location.
  final String? secondaryFileInternetHost,

  /// The microsoft routing endpoint URL for file storage in the secondary location.
  final String? secondaryFileMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for file storage in the secondary location.
  final String? secondaryFileMicrosoftHost,

  /// The secondary location of the Storage Account.
  final String? secondaryLocation,

  /// The endpoint URL for queue storage in the secondary location.
  final String? secondaryQueueEndpoint,

  /// The hostname with port if applicable for queue storage in the secondary location.
  final String? secondaryQueueHost,

  /// The microsoft routing endpoint URL for queue storage in the secondary location.
  final String? secondaryQueueMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for queue storage in the secondary location.
  final String? secondaryQueueMicrosoftHost,

  /// The endpoint URL for table storage in the secondary location.
  final String? secondaryTableEndpoint,

  /// The hostname with port if applicable for table storage in the secondary location.
  final String? secondaryTableHost,

  /// The microsoft routing endpoint URL for table storage in the secondary location.
  final String? secondaryTableMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for table storage in the secondary location.
  final String? secondaryTableMicrosoftHost,

  /// The endpoint URL for web storage in the secondary location.
  final String? secondaryWebEndpoint,

  /// The hostname with port if applicable for web storage in the secondary location.
  final String? secondaryWebHost,

  /// The internet routing endpoint URL for web storage in the secondary location.
  final String? secondaryWebInternetEndpoint,

  /// The internet routing hostname with port if applicable for web storage in the secondary location.
  final String? secondaryWebInternetHost,

  /// The microsoft routing endpoint URL for web storage in the secondary location.
  final String? secondaryWebMicrosoftEndpoint,

  /// The microsoft routing hostname with port if applicable for web storage in the secondary location.
  final String? secondaryWebMicrosoftHost,

  /// The encryption key type of the table.
  final String? tableEncryptionKeyType,

  /// A mapping of tags to assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?accessTier,
      'accountKind': ?accountKind,
      'accountReplicationType': ?accountReplicationType,
      'accountTier': ?accountTier,
      'allowNestedItemsToBePublic': ?allowNestedItemsToBePublic,
      'azureFilesAuthentications': ?switch (azureFilesAuthentications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountAzureFilesAuthentication,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customDomains': ?switch (customDomains) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountCustomDomain, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dnsEndpointType': ?dnsEndpointType,
      'httpsTrafficOnlyEnabled': ?httpsTrafficOnlyEnabled,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'infrastructureEncryptionEnabled': ?infrastructureEncryptionEnabled,
      'isHnsEnabled': ?isHnsEnabled,
      'location': ?location,
      'minTlsVersion': ?minTlsVersion,
      'name': ?name,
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
      'queueEncryptionKeyType': ?queueEncryptionKeyType,
      'resourceGroupName': ?resourceGroupName,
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
      'tableEncryptionKeyType': ?tableEncryptionKeyType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeOptional(map['accessTier'], pulumi.decodeString),
      accountKind: pulumi.decodeOptional(
        map['accountKind'],
        pulumi.decodeString,
      ),
      accountReplicationType: pulumi.decodeOptional(
        map['accountReplicationType'],
        pulumi.decodeString,
      ),
      accountTier: pulumi.decodeOptional(
        map['accountTier'],
        pulumi.decodeString,
      ),
      allowNestedItemsToBePublic: pulumi.decodeOptional(
        map['allowNestedItemsToBePublic'],
        pulumi.decodeBool,
      ),
      azureFilesAuthentications: pulumi.decodeOptional(
        map['azureFilesAuthentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountAzureFilesAuthentication.fromMap,
        ),
      ),
      customDomains: pulumi.decodeOptional(
        map['customDomains'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountCustomDomain.fromMap),
      ),
      dnsEndpointType: pulumi.decodeOptional(
        map['dnsEndpointType'],
        pulumi.decodeString,
      ),
      httpsTrafficOnlyEnabled: pulumi.decodeOptional(
        map['httpsTrafficOnlyEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetAccountIdentity.fromMap),
      ),
      infrastructureEncryptionEnabled: pulumi.decodeOptional(
        map['infrastructureEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      isHnsEnabled: pulumi.decodeOptional(
        map['isHnsEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minTlsVersion: pulumi.decodeOptional(
        map['minTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nfsv3Enabled: pulumi.decodeOptional(
        map['nfsv3Enabled'],
        pulumi.decodeBool,
      ),
      primaryAccessKey: pulumi.decodeOptional(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      primaryBlobConnectionString: pulumi.decodeOptional(
        map['primaryBlobConnectionString'],
        pulumi.decodeString,
      ),
      primaryBlobEndpoint: pulumi.decodeOptional(
        map['primaryBlobEndpoint'],
        pulumi.decodeString,
      ),
      primaryBlobHost: pulumi.decodeOptional(
        map['primaryBlobHost'],
        pulumi.decodeString,
      ),
      primaryBlobInternetEndpoint: pulumi.decodeOptional(
        map['primaryBlobInternetEndpoint'],
        pulumi.decodeString,
      ),
      primaryBlobInternetHost: pulumi.decodeOptional(
        map['primaryBlobInternetHost'],
        pulumi.decodeString,
      ),
      primaryBlobMicrosoftEndpoint: pulumi.decodeOptional(
        map['primaryBlobMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryBlobMicrosoftHost: pulumi.decodeOptional(
        map['primaryBlobMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryConnectionString: pulumi.decodeOptional(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryDfsEndpoint: pulumi.decodeOptional(
        map['primaryDfsEndpoint'],
        pulumi.decodeString,
      ),
      primaryDfsHost: pulumi.decodeOptional(
        map['primaryDfsHost'],
        pulumi.decodeString,
      ),
      primaryDfsInternetEndpoint: pulumi.decodeOptional(
        map['primaryDfsInternetEndpoint'],
        pulumi.decodeString,
      ),
      primaryDfsInternetHost: pulumi.decodeOptional(
        map['primaryDfsInternetHost'],
        pulumi.decodeString,
      ),
      primaryDfsMicrosoftEndpoint: pulumi.decodeOptional(
        map['primaryDfsMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryDfsMicrosoftHost: pulumi.decodeOptional(
        map['primaryDfsMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryFileEndpoint: pulumi.decodeOptional(
        map['primaryFileEndpoint'],
        pulumi.decodeString,
      ),
      primaryFileHost: pulumi.decodeOptional(
        map['primaryFileHost'],
        pulumi.decodeString,
      ),
      primaryFileInternetEndpoint: pulumi.decodeOptional(
        map['primaryFileInternetEndpoint'],
        pulumi.decodeString,
      ),
      primaryFileInternetHost: pulumi.decodeOptional(
        map['primaryFileInternetHost'],
        pulumi.decodeString,
      ),
      primaryFileMicrosoftEndpoint: pulumi.decodeOptional(
        map['primaryFileMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryFileMicrosoftHost: pulumi.decodeOptional(
        map['primaryFileMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryLocation: pulumi.decodeOptional(
        map['primaryLocation'],
        pulumi.decodeString,
      ),
      primaryQueueEndpoint: pulumi.decodeOptional(
        map['primaryQueueEndpoint'],
        pulumi.decodeString,
      ),
      primaryQueueHost: pulumi.decodeOptional(
        map['primaryQueueHost'],
        pulumi.decodeString,
      ),
      primaryQueueMicrosoftEndpoint: pulumi.decodeOptional(
        map['primaryQueueMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryQueueMicrosoftHost: pulumi.decodeOptional(
        map['primaryQueueMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryTableEndpoint: pulumi.decodeOptional(
        map['primaryTableEndpoint'],
        pulumi.decodeString,
      ),
      primaryTableHost: pulumi.decodeOptional(
        map['primaryTableHost'],
        pulumi.decodeString,
      ),
      primaryTableMicrosoftEndpoint: pulumi.decodeOptional(
        map['primaryTableMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryTableMicrosoftHost: pulumi.decodeOptional(
        map['primaryTableMicrosoftHost'],
        pulumi.decodeString,
      ),
      primaryWebEndpoint: pulumi.decodeOptional(
        map['primaryWebEndpoint'],
        pulumi.decodeString,
      ),
      primaryWebHost: pulumi.decodeOptional(
        map['primaryWebHost'],
        pulumi.decodeString,
      ),
      primaryWebInternetEndpoint: pulumi.decodeOptional(
        map['primaryWebInternetEndpoint'],
        pulumi.decodeString,
      ),
      primaryWebInternetHost: pulumi.decodeOptional(
        map['primaryWebInternetHost'],
        pulumi.decodeString,
      ),
      primaryWebMicrosoftEndpoint: pulumi.decodeOptional(
        map['primaryWebMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      primaryWebMicrosoftHost: pulumi.decodeOptional(
        map['primaryWebMicrosoftHost'],
        pulumi.decodeString,
      ),
      queueEncryptionKeyType: pulumi.decodeOptional(
        map['queueEncryptionKeyType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptional(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryBlobConnectionString: pulumi.decodeOptional(
        map['secondaryBlobConnectionString'],
        pulumi.decodeString,
      ),
      secondaryBlobEndpoint: pulumi.decodeOptional(
        map['secondaryBlobEndpoint'],
        pulumi.decodeString,
      ),
      secondaryBlobHost: pulumi.decodeOptional(
        map['secondaryBlobHost'],
        pulumi.decodeString,
      ),
      secondaryBlobInternetEndpoint: pulumi.decodeOptional(
        map['secondaryBlobInternetEndpoint'],
        pulumi.decodeString,
      ),
      secondaryBlobInternetHost: pulumi.decodeOptional(
        map['secondaryBlobInternetHost'],
        pulumi.decodeString,
      ),
      secondaryBlobMicrosoftEndpoint: pulumi.decodeOptional(
        map['secondaryBlobMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryBlobMicrosoftHost: pulumi.decodeOptional(
        map['secondaryBlobMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptional(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryDfsEndpoint: pulumi.decodeOptional(
        map['secondaryDfsEndpoint'],
        pulumi.decodeString,
      ),
      secondaryDfsHost: pulumi.decodeOptional(
        map['secondaryDfsHost'],
        pulumi.decodeString,
      ),
      secondaryDfsInternetEndpoint: pulumi.decodeOptional(
        map['secondaryDfsInternetEndpoint'],
        pulumi.decodeString,
      ),
      secondaryDfsInternetHost: pulumi.decodeOptional(
        map['secondaryDfsInternetHost'],
        pulumi.decodeString,
      ),
      secondaryDfsMicrosoftEndpoint: pulumi.decodeOptional(
        map['secondaryDfsMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryDfsMicrosoftHost: pulumi.decodeOptional(
        map['secondaryDfsMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryFileEndpoint: pulumi.decodeOptional(
        map['secondaryFileEndpoint'],
        pulumi.decodeString,
      ),
      secondaryFileHost: pulumi.decodeOptional(
        map['secondaryFileHost'],
        pulumi.decodeString,
      ),
      secondaryFileInternetEndpoint: pulumi.decodeOptional(
        map['secondaryFileInternetEndpoint'],
        pulumi.decodeString,
      ),
      secondaryFileInternetHost: pulumi.decodeOptional(
        map['secondaryFileInternetHost'],
        pulumi.decodeString,
      ),
      secondaryFileMicrosoftEndpoint: pulumi.decodeOptional(
        map['secondaryFileMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryFileMicrosoftHost: pulumi.decodeOptional(
        map['secondaryFileMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryLocation: pulumi.decodeOptional(
        map['secondaryLocation'],
        pulumi.decodeString,
      ),
      secondaryQueueEndpoint: pulumi.decodeOptional(
        map['secondaryQueueEndpoint'],
        pulumi.decodeString,
      ),
      secondaryQueueHost: pulumi.decodeOptional(
        map['secondaryQueueHost'],
        pulumi.decodeString,
      ),
      secondaryQueueMicrosoftEndpoint: pulumi.decodeOptional(
        map['secondaryQueueMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryQueueMicrosoftHost: pulumi.decodeOptional(
        map['secondaryQueueMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryTableEndpoint: pulumi.decodeOptional(
        map['secondaryTableEndpoint'],
        pulumi.decodeString,
      ),
      secondaryTableHost: pulumi.decodeOptional(
        map['secondaryTableHost'],
        pulumi.decodeString,
      ),
      secondaryTableMicrosoftEndpoint: pulumi.decodeOptional(
        map['secondaryTableMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryTableMicrosoftHost: pulumi.decodeOptional(
        map['secondaryTableMicrosoftHost'],
        pulumi.decodeString,
      ),
      secondaryWebEndpoint: pulumi.decodeOptional(
        map['secondaryWebEndpoint'],
        pulumi.decodeString,
      ),
      secondaryWebHost: pulumi.decodeOptional(
        map['secondaryWebHost'],
        pulumi.decodeString,
      ),
      secondaryWebInternetEndpoint: pulumi.decodeOptional(
        map['secondaryWebInternetEndpoint'],
        pulumi.decodeString,
      ),
      secondaryWebInternetHost: pulumi.decodeOptional(
        map['secondaryWebInternetHost'],
        pulumi.decodeString,
      ),
      secondaryWebMicrosoftEndpoint: pulumi.decodeOptional(
        map['secondaryWebMicrosoftEndpoint'],
        pulumi.decodeString,
      ),
      secondaryWebMicrosoftHost: pulumi.decodeOptional(
        map['secondaryWebMicrosoftHost'],
        pulumi.decodeString,
      ),
      tableEncryptionKeyType: pulumi.decodeOptional(
        map['tableEncryptionKeyType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
