// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_files_identity_based_authentication_response.dart';
import 'blob_restore_status_response.dart';
import 'custom_domain_response.dart';
import 'encryption_response.dart';
import 'endpoints_response.dart';
import 'extended_location_response.dart';
import 'geo_replication_stats_response.dart';
import 'identity_response.dart';
import 'immutable_storage_account_response.dart';
import 'key_creation_time_response.dart';
import 'key_policy_response.dart';
import 'network_rule_set_response.dart';
import 'private_endpoint_connection_response.dart';
import 'routing_preference_response.dart';
import 'sas_policy_response.dart';
import 'sku_response.dart';
import 'storage_account_sku_conversion_status_response.dart';

/// Result data returned by getStorageAccount.
class const GetStorageAccountResult({
  /// Required for storage accounts where kind = BlobStorage. The access tier is used for billing. The 'Premium' access tier is the default value for premium block blobs storage account type and it cannot be changed for the premium block blobs storage account type.
  final String? accessTier,

  /// If customer initiated account migration is in progress, the value will be true else it will be null.
  final bool? accountMigrationInProgress,

  /// Allow or disallow public access to all blobs or containers in the storage account. The default interpretation is false for this property.
  final bool? allowBlobPublicAccess,

  /// Allow or disallow cross AAD tenant object replication. Set this property to true for new or existing accounts only if object replication policies will involve storage accounts in different AAD tenants. The default interpretation is false for new accounts to follow best security practices by default.
  final bool? allowCrossTenantReplication,

  /// Indicates whether the storage account permits requests to be authorized with the account access key via Shared Key. If false, then all requests, including shared access signatures, must be authorized with Azure Active Directory (Azure AD). The default value is null, which is equivalent to true.
  final bool? allowSharedKeyAccess,

  /// Restrict copy to and from Storage Accounts within an AAD tenant or with Private Links to the same VNet.
  final String? allowedCopyScope,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Provides the identity based authentication settings for Azure Files.
  final AzureFilesIdentityBasedAuthenticationResponse?
  azureFilesIdentityBasedAuthentication,

  /// Blob restore status
  final BlobRestoreStatusResponse? blobRestoreStatus,

  /// Gets the creation date and time of the storage account in UTC.
  final String? creationTime,

  /// Gets the custom domain the user assigned to this storage account.
  final CustomDomainResponse? customDomain,

  /// A boolean flag which indicates whether the default authentication is OAuth or not. The default interpretation is false for this property.
  final bool? defaultToOAuthAuthentication,

  /// Allows you to specify the type of endpoint. Set this to AzureDNSZone to create a large number of accounts in a single subscription, which creates accounts in an Azure DNS Zone and the endpoint URL will have an alphanumeric DNS Zone identifier.
  final String? dnsEndpointType,

  /// Enables extended group support with local users feature, if set to true
  final bool? enableExtendedGroups,

  /// Allows https traffic only to storage service if sets to true.
  final bool? enableHttpsTrafficOnly,

  /// NFS 3.0 protocol support enabled if set to true.
  final bool? enableNfsV3,

  /// Encryption settings to be used for server-side encryption for the storage account.
  final EncryptionResponse? encryption,

  /// The extendedLocation of the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// If the failover is in progress, the value will be true, otherwise, it will be null.
  final bool? failoverInProgress,

  /// Geo Replication Stats
  final GeoReplicationStatsResponse? geoReplicationStats,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity of the resource.
  final IdentityResponse? identity,

  /// The property is immutable and can only be set to true at the account creation time. When set to true, it enables object level immutability for all the containers in the account by default.
  final ImmutableStorageAccountResponse? immutableStorageWithVersioning,

  /// Account HierarchicalNamespace enabled if sets to true.
  final bool? isHnsEnabled,

  /// Enables local users feature, if set to true
  final bool? isLocalUserEnabled,

  /// Enables Secure File Transfer Protocol, if set to true
  final bool? isSftpEnabled,

  /// This property will be set to true or false on an event of ongoing migration. Default value is null.
  final bool? isSkuConversionBlocked,

  /// Storage account keys creation time.
  final KeyCreationTimeResponse? keyCreationTime,

  /// KeyPolicy assigned to the storage account.
  final KeyPolicyResponse? keyPolicy,

  /// Gets the Kind.
  final String? kind,

  /// Allow large file shares if sets to Enabled. It cannot be disabled once it is enabled.
  final String? largeFileSharesState,

  /// Gets the timestamp of the most recent instance of a failover to the secondary location. Only the most recent timestamp is retained. This element is not returned if there has never been a failover instance. Only available if the accountType is Standard_GRS or Standard_RAGRS.
  final String? lastGeoFailoverTime,

  /// The geo-location where the resource lives
  final String? location,

  /// Set the minimum TLS version to be permitted on requests to storage. The default interpretation is TLS 1.0 for this property. Minimum TLS version 1.3 version is not supported.
  final String? minimumTlsVersion,

  /// The name of the resource
  final String? name,

  /// Network rule set
  final NetworkRuleSetResponse? networkRuleSet,

  /// Gets the URLs that are used to perform a retrieval of a public blob, queue, or table object. Note that Standard_ZRS and Premium_LRS accounts only return the blob endpoint.
  final EndpointsResponse? primaryEndpoints,

  /// Gets the location of the primary data center for the storage account.
  final String? primaryLocation,

  /// List of private endpoint connection associated with the specified storage account
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// Gets the status of the storage account at the time the operation was called.
  final String? provisioningState,

  /// Allow, disallow, or let Network Security Perimeter configuration to evaluate public network access to Storage Account.
  final String? publicNetworkAccess,

  /// Maintains information about the network routing choice opted by the user for data transfer
  final RoutingPreferenceResponse? routingPreference,

  /// SasPolicy assigned to the storage account.
  final SasPolicyResponse? sasPolicy,

  /// Gets the URLs that are used to perform a retrieval of a public blob, queue, or table object from the secondary location of the storage account. Only available if the SKU name is Standard_RAGRS.
  final EndpointsResponse? secondaryEndpoints,

  /// Gets the location of the geo-replicated secondary for the storage account. Only available if the accountType is Standard_GRS or Standard_RAGRS.
  final String? secondaryLocation,

  /// Gets the SKU.
  final SkuResponse? sku,

  /// Gets the status indicating whether the primary location of the storage account is available or unavailable.
  final String? statusOfPrimary,

  /// Gets the status indicating whether the secondary location of the storage account is available or unavailable. Only available if the SKU name is Standard_GRS or Standard_RAGRS.
  final String? statusOfSecondary,

  /// This property is readOnly and is set by server during asynchronous storage account sku conversion operations.
  final StorageAccountSkuConversionStatusResponse?
  storageAccountSkuConversionStatus,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?accessTier,
      'accountMigrationInProgress': ?accountMigrationInProgress,
      'allowBlobPublicAccess': ?allowBlobPublicAccess,
      'allowCrossTenantReplication': ?allowCrossTenantReplication,
      'allowSharedKeyAccess': ?allowSharedKeyAccess,
      'allowedCopyScope': ?allowedCopyScope,
      'azureApiVersion': ?azureApiVersion,
      'azureFilesIdentityBasedAuthentication':
          ?azureFilesIdentityBasedAuthentication?.toMap(),
      'blobRestoreStatus': ?blobRestoreStatus?.toMap(),
      'creationTime': ?creationTime,
      'customDomain': ?customDomain?.toMap(),
      'defaultToOAuthAuthentication': ?defaultToOAuthAuthentication,
      'dnsEndpointType': ?dnsEndpointType,
      'enableExtendedGroups': ?enableExtendedGroups,
      'enableHttpsTrafficOnly': ?enableHttpsTrafficOnly,
      'enableNfsV3': ?enableNfsV3,
      'encryption': ?encryption?.toMap(),
      'extendedLocation': ?extendedLocation?.toMap(),
      'failoverInProgress': ?failoverInProgress,
      'geoReplicationStats': ?geoReplicationStats?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'immutableStorageWithVersioning': ?immutableStorageWithVersioning
          ?.toMap(),
      'isHnsEnabled': ?isHnsEnabled,
      'isLocalUserEnabled': ?isLocalUserEnabled,
      'isSftpEnabled': ?isSftpEnabled,
      'isSkuConversionBlocked': ?isSkuConversionBlocked,
      'keyCreationTime': ?keyCreationTime?.toMap(),
      'keyPolicy': ?keyPolicy?.toMap(),
      'kind': ?kind,
      'largeFileSharesState': ?largeFileSharesState,
      'lastGeoFailoverTime': ?lastGeoFailoverTime,
      'location': ?location,
      'minimumTlsVersion': ?minimumTlsVersion,
      'name': ?name,
      'networkRuleSet': ?networkRuleSet?.toMap(),
      'primaryEndpoints': ?primaryEndpoints?.toMap(),
      'primaryLocation': ?primaryLocation,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'routingPreference': ?routingPreference?.toMap(),
      'sasPolicy': ?sasPolicy?.toMap(),
      'secondaryEndpoints': ?secondaryEndpoints?.toMap(),
      'secondaryLocation': ?secondaryLocation,
      'sku': ?sku?.toMap(),
      'statusOfPrimary': ?statusOfPrimary,
      'statusOfSecondary': ?statusOfSecondary,
      'storageAccountSkuConversionStatus': ?storageAccountSkuConversionStatus
          ?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeOptional(map['accessTier'], pulumi.decodeString),
      accountMigrationInProgress: pulumi.decodeOptional(
        map['accountMigrationInProgress'],
        pulumi.decodeBool,
      ),
      allowBlobPublicAccess: pulumi.decodeOptional(
        map['allowBlobPublicAccess'],
        pulumi.decodeBool,
      ),
      allowCrossTenantReplication: pulumi.decodeOptional(
        map['allowCrossTenantReplication'],
        pulumi.decodeBool,
      ),
      allowSharedKeyAccess: pulumi.decodeOptional(
        map['allowSharedKeyAccess'],
        pulumi.decodeBool,
      ),
      allowedCopyScope: pulumi.decodeOptional(
        map['allowedCopyScope'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureFilesIdentityBasedAuthentication: pulumi.decodeNullableObject(
        map['azureFilesIdentityBasedAuthentication'],
        AzureFilesIdentityBasedAuthenticationResponse.fromMap,
      ),
      blobRestoreStatus: pulumi.decodeNullableObject(
        map['blobRestoreStatus'],
        BlobRestoreStatusResponse.fromMap,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      customDomain: pulumi.decodeNullableObject(
        map['customDomain'],
        CustomDomainResponse.fromMap,
      ),
      defaultToOAuthAuthentication: pulumi.decodeOptional(
        map['defaultToOAuthAuthentication'],
        pulumi.decodeBool,
      ),
      dnsEndpointType: pulumi.decodeOptional(
        map['dnsEndpointType'],
        pulumi.decodeString,
      ),
      enableExtendedGroups: pulumi.decodeOptional(
        map['enableExtendedGroups'],
        pulumi.decodeBool,
      ),
      enableHttpsTrafficOnly: pulumi.decodeOptional(
        map['enableHttpsTrafficOnly'],
        pulumi.decodeBool,
      ),
      enableNfsV3: pulumi.decodeOptional(map['enableNfsV3'], pulumi.decodeBool),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      failoverInProgress: pulumi.decodeOptional(
        map['failoverInProgress'],
        pulumi.decodeBool,
      ),
      geoReplicationStats: pulumi.decodeNullableObject(
        map['geoReplicationStats'],
        GeoReplicationStatsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      immutableStorageWithVersioning: pulumi.decodeNullableObject(
        map['immutableStorageWithVersioning'],
        ImmutableStorageAccountResponse.fromMap,
      ),
      isHnsEnabled: pulumi.decodeOptional(
        map['isHnsEnabled'],
        pulumi.decodeBool,
      ),
      isLocalUserEnabled: pulumi.decodeOptional(
        map['isLocalUserEnabled'],
        pulumi.decodeBool,
      ),
      isSftpEnabled: pulumi.decodeOptional(
        map['isSftpEnabled'],
        pulumi.decodeBool,
      ),
      isSkuConversionBlocked: pulumi.decodeOptional(
        map['isSkuConversionBlocked'],
        pulumi.decodeBool,
      ),
      keyCreationTime: pulumi.decodeNullableObject(
        map['keyCreationTime'],
        KeyCreationTimeResponse.fromMap,
      ),
      keyPolicy: pulumi.decodeNullableObject(
        map['keyPolicy'],
        KeyPolicyResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      largeFileSharesState: pulumi.decodeOptional(
        map['largeFileSharesState'],
        pulumi.decodeString,
      ),
      lastGeoFailoverTime: pulumi.decodeOptional(
        map['lastGeoFailoverTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minimumTlsVersion: pulumi.decodeOptional(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkRuleSet: pulumi.decodeNullableObject(
        map['networkRuleSet'],
        NetworkRuleSetResponse.fromMap,
      ),
      primaryEndpoints: pulumi.decodeNullableObject(
        map['primaryEndpoints'],
        EndpointsResponse.fromMap,
      ),
      primaryLocation: pulumi.decodeOptional(
        map['primaryLocation'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      routingPreference: pulumi.decodeNullableObject(
        map['routingPreference'],
        RoutingPreferenceResponse.fromMap,
      ),
      sasPolicy: pulumi.decodeNullableObject(
        map['sasPolicy'],
        SasPolicyResponse.fromMap,
      ),
      secondaryEndpoints: pulumi.decodeNullableObject(
        map['secondaryEndpoints'],
        EndpointsResponse.fromMap,
      ),
      secondaryLocation: pulumi.decodeOptional(
        map['secondaryLocation'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      statusOfPrimary: pulumi.decodeOptional(
        map['statusOfPrimary'],
        pulumi.decodeString,
      ),
      statusOfSecondary: pulumi.decodeOptional(
        map['statusOfSecondary'],
        pulumi.decodeString,
      ),
      storageAccountSkuConversionStatus: pulumi.decodeNullableObject(
        map['storageAccountSkuConversionStatus'],
        StorageAccountSkuConversionStatusResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
