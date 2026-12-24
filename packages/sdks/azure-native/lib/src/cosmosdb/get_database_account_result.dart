import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytical_storage_configuration_response.dart';
import 'api_properties_response.dart';
import 'capability_response.dart';
import 'capacity_response.dart';
import 'consistency_policy_response.dart';
import 'continuous_mode_backup_policy_response.dart';
import 'cors_policy_response.dart';
import 'database_account_keys_metadata_response.dart';
import 'failover_policy_response.dart';
import 'ip_address_or_range_response.dart';
import 'location_response.dart';
import 'managed_service_identity_response.dart';
import 'periodic_mode_backup_policy_response.dart';
import 'private_endpoint_connection_response.dart';
import 'restore_parameters_response.dart';
import 'system_data_response.dart';
import 'virtual_network_rule_response.dart';

/// Result data returned by getDatabaseAccount.
class GetDatabaseAccountResult {
  /// Analytical storage specific properties.
  final AnalyticalStorageConfigurationResponse? analyticalStorageConfiguration;

  /// API specific properties.
  final ApiPropertiesResponse? apiProperties;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The object representing the policy for taking backups on an account.
  final dynamic backupPolicy;

  /// List of Cosmos DB capabilities for the account
  final List<CapabilityResponse>? capabilities;

  /// The object that represents all properties related to capacity enforcement on an account.
  final CapacityResponse? capacity;

  /// The cassandra connector offer type for the Cosmos DB database C* account.
  final String? connectorOffer;

  /// The consistency policy for the Cosmos DB database account.
  final ConsistencyPolicyResponse? consistencyPolicy;

  /// The CORS policy for the Cosmos DB database account.
  final List<CorsPolicyResponse>? cors;

  /// Enum to indicate the mode of account creation.
  final String? createMode;

  /// Indicates the status of the Customer Managed Key feature on the account. In case there are errors, the property provides troubleshooting guidance.
  final String? customerManagedKeyStatus;

  /// The offer type for the Cosmos DB database account. Default value: Standard.
  final String? databaseAccountOfferType;

  /// The default identity for accessing key vault used in features like customer managed keys. The default identity needs to be explicitly set by the users. It can be "FirstPartyIdentity", "SystemAssignedIdentity" and more.
  final String? defaultIdentity;

  /// Enum to indicate default Priority Level of request for Priority Based Execution.
  final String? defaultPriorityLevel;

  /// Disable write operations on metadata resources (databases, containers, throughput) via account keys
  final bool? disableKeyBasedMetadataWriteAccess;

  /// Opt-out of local authentication and ensure only MSI and AAD can be used exclusively for authentication.
  final bool? disableLocalAuth;

  /// The connection endpoint for the Cosmos DB database account.
  final String? documentEndpoint;

  /// Flag to indicate whether to enable storage analytics.
  final bool? enableAnalyticalStorage;

  /// Enables automatic failover of the write region in the rare event that the region is unavailable due to an outage. Automatic failover will result in a new write region for the account and is chosen based on the failover priorities configured for the account.
  final bool? enableAutomaticFailover;

  /// Flag to indicate enabling/disabling of Burst Capacity feature on the account
  final bool? enableBurstCapacity;

  /// Enables the cassandra connector on the Cosmos DB C* account
  final bool? enableCassandraConnector;

  /// Flag to indicate whether Free Tier is enabled.
  final bool? enableFreeTier;

  /// Enables the account to write in multiple locations
  final bool? enableMultipleWriteLocations;

  /// Flag to indicate enabling/disabling of Partition Merge feature on the account
  final bool? enablePartitionMerge;

  /// Flag to indicate enabling/disabling of PerRegionPerPartitionAutoscale feature on the account
  final bool? enablePerRegionPerPartitionAutoscale;

  /// Flag to indicate enabling/disabling of Priority Based Execution Preview feature on the account
  final bool? enablePriorityBasedExecution;

  /// An array that contains the regions ordered by their failover priorities.
  final List<FailoverPolicyResponse>? failoverPolicies;

  /// The unique resource identifier of the ARM resource.
  final String? id;

  /// Identity for the resource.
  final ManagedServiceIdentityResponse? identity;

  /// A unique identifier assigned to the database account
  final String? instanceId;

  /// List of IpRules.
  final List<IpAddressOrRangeResponse>? ipRules;

  /// Flag to indicate whether to enable/disable Virtual Network ACL rules.
  final bool? isVirtualNetworkFilterEnabled;

  /// The URI of the key vault
  final String? keyVaultKeyUri;

  /// The version of the Customer Managed Key currently being used by the account
  final String? keyVaultKeyUriVersion;

  /// The object that represents the metadata for the Account Keys of the Cosmos DB account.
  final DatabaseAccountKeysMetadataResponse? keysMetadata;

  /// Indicates the type of database account. This can only be set at database account creation.
  final String? kind;

  /// The location of the resource group to which the resource belongs.
  final String? location;

  /// An array that contains all of the locations enabled for the Cosmos DB account.
  final List<LocationResponse>? locations;

  /// Indicates the minimum allowed Tls version. The default value is Tls 1.2. Cassandra and Mongo APIs only work with Tls 1.2.
  final String? minimalTlsVersion;

  /// The name of the ARM resource.
  final String? name;

  /// Indicates what services are allowed to bypass firewall checks.
  final String? networkAclBypass;

  /// An array that contains the Resource Ids for Network Acl Bypass for the Cosmos DB account.
  final List<String>? networkAclBypassResourceIds;

  /// List of Private Endpoint Connections configured for the Cosmos DB account.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// The status of the Cosmos DB account at the time the operation was called. The status can be one of following. 'Creating' – the Cosmos DB account is being created. When an account is in Creating state, only properties that are specified as input for the Create Cosmos DB account operation are returned. 'Succeeded' – the Cosmos DB account is active for use. 'Updating' – the Cosmos DB account is being updated. 'Deleting' – the Cosmos DB account is being deleted. 'Failed' – the Cosmos DB account failed creation. 'DeletionFailed' – the Cosmos DB account deletion failed.
  final String? provisioningState;

  /// Whether requests from Public Network are allowed
  final String? publicNetworkAccess;

  /// An array that contains of the read locations enabled for the Cosmos DB account.
  final List<LocationResponse>? readLocations;

  /// Parameters to indicate the information about the restore.
  final RestoreParametersResponse? restoreParameters;

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData;

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final Map<String, String>? tags;

  /// The type of Azure resource.
  final String? type;

  /// List of Virtual Network ACL rules configured for the Cosmos DB account.
  final List<VirtualNetworkRuleResponse>? virtualNetworkRules;

  /// An array that contains the write location for the Cosmos DB account.
  final List<LocationResponse>? writeLocations;

  /// Creates a new [GetDatabaseAccountResult].
  /// [analyticalStorageConfiguration] Analytical storage specific properties.
  /// [apiProperties] API specific properties.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [backupPolicy] The object representing the policy for taking backups on an account.
  /// [capabilities] List of Cosmos DB capabilities for the account
  /// [capacity] The object that represents all properties related to capacity enforcement on an account.
  /// [connectorOffer] The cassandra connector offer type for the Cosmos DB database C* account.
  /// [consistencyPolicy] The consistency policy for the Cosmos DB database account.
  /// [cors] The CORS policy for the Cosmos DB database account.
  /// [createMode] Enum to indicate the mode of account creation.
  /// [customerManagedKeyStatus] Indicates the status of the Customer Managed Key feature on the account. In case there are errors, the property provides troubleshooting guidance.
  /// [databaseAccountOfferType] The offer type for the Cosmos DB database account. Default value: Standard.
  /// [defaultIdentity] The default identity for accessing key vault used in features like customer managed keys. The default identity needs to be explicitly set by the users. It can be "FirstPartyIdentity", "SystemAssignedIdentity" and more.
  /// [defaultPriorityLevel] Enum to indicate default Priority Level of request for Priority Based Execution.
  /// [disableKeyBasedMetadataWriteAccess] Disable write operations on metadata resources (databases, containers, throughput) via account keys
  /// [disableLocalAuth] Opt-out of local authentication and ensure only MSI and AAD can be used exclusively for authentication.
  /// [documentEndpoint] The connection endpoint for the Cosmos DB database account.
  /// [enableAnalyticalStorage] Flag to indicate whether to enable storage analytics.
  /// [enableAutomaticFailover] Enables automatic failover of the write region in the rare event that the region is unavailable due to an outage. Automatic failover will result in a new write region for the account and is chosen based on the failover priorities configured for the account.
  /// [enableBurstCapacity] Flag to indicate enabling/disabling of Burst Capacity feature on the account
  /// [enableCassandraConnector] Enables the cassandra connector on the Cosmos DB C* account
  /// [enableFreeTier] Flag to indicate whether Free Tier is enabled.
  /// [enableMultipleWriteLocations] Enables the account to write in multiple locations
  /// [enablePartitionMerge] Flag to indicate enabling/disabling of Partition Merge feature on the account
  /// [enablePerRegionPerPartitionAutoscale] Flag to indicate enabling/disabling of PerRegionPerPartitionAutoscale feature on the account
  /// [enablePriorityBasedExecution] Flag to indicate enabling/disabling of Priority Based Execution Preview feature on the account
  /// [failoverPolicies] An array that contains the regions ordered by their failover priorities.
  /// [id] The unique resource identifier of the ARM resource.
  /// [identity] Identity for the resource.
  /// [instanceId] A unique identifier assigned to the database account
  /// [ipRules] List of IpRules.
  /// [isVirtualNetworkFilterEnabled] Flag to indicate whether to enable/disable Virtual Network ACL rules.
  /// [keyVaultKeyUri] The URI of the key vault
  /// [keyVaultKeyUriVersion] The version of the Customer Managed Key currently being used by the account
  /// [keysMetadata] The object that represents the metadata for the Account Keys of the Cosmos DB account.
  /// [kind] Indicates the type of database account. This can only be set at database account creation.
  /// [location] The location of the resource group to which the resource belongs.
  /// [locations] An array that contains all of the locations enabled for the Cosmos DB account.
  /// [minimalTlsVersion] Indicates the minimum allowed Tls version. The default value is Tls 1.2. Cassandra and Mongo APIs only work with Tls 1.2.
  /// [name] The name of the ARM resource.
  /// [networkAclBypass] Indicates what services are allowed to bypass firewall checks.
  /// [networkAclBypassResourceIds] An array that contains the Resource Ids for Network Acl Bypass for the Cosmos DB account.
  /// [privateEndpointConnections] List of Private Endpoint Connections configured for the Cosmos DB account.
  /// [provisioningState] The status of the Cosmos DB account at the time the operation was called. The status can be one of following. 'Creating' – the Cosmos DB account is being created. When an account is in Creating state, only properties that are specified as input for the Create Cosmos DB account operation are returned. 'Succeeded' – the Cosmos DB account is active for use. 'Updating' – the Cosmos DB account is being updated. 'Deleting' – the Cosmos DB account is being deleted. 'Failed' – the Cosmos DB account failed creation. 'DeletionFailed' – the Cosmos DB account deletion failed.
  /// [publicNetworkAccess] Whether requests from Public Network are allowed
  /// [readLocations] An array that contains of the read locations enabled for the Cosmos DB account.
  /// [restoreParameters] Parameters to indicate the information about the restore.
  /// [systemData] The system meta data relating to this resource.
  /// [tags] Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  /// [type] The type of Azure resource.
  /// [virtualNetworkRules] List of Virtual Network ACL rules configured for the Cosmos DB account.
  /// [writeLocations] An array that contains the write location for the Cosmos DB account.
  new({
    this.analyticalStorageConfiguration,
    this.apiProperties,
    this.azureApiVersion,
    this.backupPolicy,
    this.capabilities,
    this.capacity,
    this.connectorOffer,
    this.consistencyPolicy,
    this.cors,
    String? createMode,
    this.customerManagedKeyStatus,
    this.databaseAccountOfferType,
    this.defaultIdentity,
    this.defaultPriorityLevel,
    this.disableKeyBasedMetadataWriteAccess,
    this.disableLocalAuth,
    this.documentEndpoint,
    this.enableAnalyticalStorage,
    this.enableAutomaticFailover,
    this.enableBurstCapacity,
    this.enableCassandraConnector,
    this.enableFreeTier,
    this.enableMultipleWriteLocations,
    this.enablePartitionMerge,
    this.enablePerRegionPerPartitionAutoscale,
    this.enablePriorityBasedExecution,
    this.failoverPolicies,
    this.id,
    this.identity,
    this.instanceId,
    this.ipRules,
    this.isVirtualNetworkFilterEnabled,
    this.keyVaultKeyUri,
    this.keyVaultKeyUriVersion,
    this.keysMetadata,
    String? kind,
    this.location,
    this.locations,
    this.minimalTlsVersion,
    this.name,
    this.networkAclBypass,
    this.networkAclBypassResourceIds,
    this.privateEndpointConnections,
    this.provisioningState,
    this.publicNetworkAccess,
    this.readLocations,
    this.restoreParameters,
    this.systemData,
    this.tags,
    this.type,
    this.virtualNetworkRules,
    this.writeLocations,
  }) : createMode = createMode ?? 'Default',
       kind = kind ?? 'GlobalDocumentDB';

  /// Typed view of [backupPolicy].
  GetDatabaseAccountResultBackupPolicyUnion? get backupPolicyValue =>
      pulumi.decodeOptional(
        backupPolicy,
        GetDatabaseAccountResultBackupPolicyUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageConfiguration': ?analyticalStorageConfiguration
          ?.toMap(),
      'apiProperties': ?apiProperties?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'backupPolicy': ?backupPolicy,
      'capabilities': ?switch (capabilities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CapabilityResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'capacity': ?capacity?.toMap(),
      'connectorOffer': ?connectorOffer,
      'consistencyPolicy': ?consistencyPolicy?.toMap(),
      'cors': ?switch (cors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CorsPolicyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createMode': ?createMode,
      'customerManagedKeyStatus': ?customerManagedKeyStatus,
      'databaseAccountOfferType': ?databaseAccountOfferType,
      'defaultIdentity': ?defaultIdentity,
      'defaultPriorityLevel': ?defaultPriorityLevel,
      'disableKeyBasedMetadataWriteAccess': ?disableKeyBasedMetadataWriteAccess,
      'disableLocalAuth': ?disableLocalAuth,
      'documentEndpoint': ?documentEndpoint,
      'enableAnalyticalStorage': ?enableAnalyticalStorage,
      'enableAutomaticFailover': ?enableAutomaticFailover,
      'enableBurstCapacity': ?enableBurstCapacity,
      'enableCassandraConnector': ?enableCassandraConnector,
      'enableFreeTier': ?enableFreeTier,
      'enableMultipleWriteLocations': ?enableMultipleWriteLocations,
      'enablePartitionMerge': ?enablePartitionMerge,
      'enablePerRegionPerPartitionAutoscale':
          ?enablePerRegionPerPartitionAutoscale,
      'enablePriorityBasedExecution': ?enablePriorityBasedExecution,
      'failoverPolicies': ?switch (failoverPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<FailoverPolicyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'identity': ?identity?.toMap(),
      'instanceId': ?instanceId,
      'ipRules': ?switch (ipRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            IpAddressOrRangeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'isVirtualNetworkFilterEnabled': ?isVirtualNetworkFilterEnabled,
      'keyVaultKeyUri': ?keyVaultKeyUri,
      'keyVaultKeyUriVersion': ?keyVaultKeyUriVersion,
      'keysMetadata': ?keysMetadata?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'locations': ?switch (locations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<LocationResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'minimalTlsVersion': ?minimalTlsVersion,
      'name': ?name,
      'networkAclBypass': ?networkAclBypass,
      'networkAclBypassResourceIds': ?networkAclBypassResourceIds,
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
      'readLocations': ?switch (readLocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<LocationResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'restoreParameters': ?restoreParameters?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualNetworkRules': ?switch (virtualNetworkRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualNetworkRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'writeLocations': ?switch (writeLocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<LocationResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticalStorageConfiguration: pulumi.decodeNullableObject(
        map['analyticalStorageConfiguration'],
        AnalyticalStorageConfigurationResponse.fromMap,
      ),
      apiProperties: pulumi.decodeNullableObject(
        map['apiProperties'],
        ApiPropertiesResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backupPolicy: pulumi.decodeOptional(
        map['backupPolicy'],
        (value) => value,
      ),
      capabilities: pulumi.decodeOptional(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(value, CapabilityResponse.fromMap),
      ),
      capacity: pulumi.decodeNullableObject(
        map['capacity'],
        CapacityResponse.fromMap,
      ),
      connectorOffer: pulumi.decodeOptional(
        map['connectorOffer'],
        pulumi.decodeString,
      ),
      consistencyPolicy: pulumi.decodeNullableObject(
        map['consistencyPolicy'],
        ConsistencyPolicyResponse.fromMap,
      ),
      cors: pulumi.decodeOptional(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, CorsPolicyResponse.fromMap),
      ),
      createMode: pulumi.decodeOptional(map['createMode'], pulumi.decodeString),
      customerManagedKeyStatus: pulumi.decodeOptional(
        map['customerManagedKeyStatus'],
        pulumi.decodeString,
      ),
      databaseAccountOfferType: pulumi.decodeOptional(
        map['databaseAccountOfferType'],
        pulumi.decodeString,
      ),
      defaultIdentity: pulumi.decodeOptional(
        map['defaultIdentity'],
        pulumi.decodeString,
      ),
      defaultPriorityLevel: pulumi.decodeOptional(
        map['defaultPriorityLevel'],
        pulumi.decodeString,
      ),
      disableKeyBasedMetadataWriteAccess: pulumi.decodeOptional(
        map['disableKeyBasedMetadataWriteAccess'],
        pulumi.decodeBool,
      ),
      disableLocalAuth: pulumi.decodeOptional(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      documentEndpoint: pulumi.decodeOptional(
        map['documentEndpoint'],
        pulumi.decodeString,
      ),
      enableAnalyticalStorage: pulumi.decodeOptional(
        map['enableAnalyticalStorage'],
        pulumi.decodeBool,
      ),
      enableAutomaticFailover: pulumi.decodeOptional(
        map['enableAutomaticFailover'],
        pulumi.decodeBool,
      ),
      enableBurstCapacity: pulumi.decodeOptional(
        map['enableBurstCapacity'],
        pulumi.decodeBool,
      ),
      enableCassandraConnector: pulumi.decodeOptional(
        map['enableCassandraConnector'],
        pulumi.decodeBool,
      ),
      enableFreeTier: pulumi.decodeOptional(
        map['enableFreeTier'],
        pulumi.decodeBool,
      ),
      enableMultipleWriteLocations: pulumi.decodeOptional(
        map['enableMultipleWriteLocations'],
        pulumi.decodeBool,
      ),
      enablePartitionMerge: pulumi.decodeOptional(
        map['enablePartitionMerge'],
        pulumi.decodeBool,
      ),
      enablePerRegionPerPartitionAutoscale: pulumi.decodeOptional(
        map['enablePerRegionPerPartitionAutoscale'],
        pulumi.decodeBool,
      ),
      enablePriorityBasedExecution: pulumi.decodeOptional(
        map['enablePriorityBasedExecution'],
        pulumi.decodeBool,
      ),
      failoverPolicies: pulumi.decodeOptional(
        map['failoverPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, FailoverPolicyResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      ipRules: pulumi.decodeOptional(
        map['ipRules'],
        (value) =>
            pulumi.decodeObjectList(value, IpAddressOrRangeResponse.fromMap),
      ),
      isVirtualNetworkFilterEnabled: pulumi.decodeOptional(
        map['isVirtualNetworkFilterEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultKeyUri: pulumi.decodeOptional(
        map['keyVaultKeyUri'],
        pulumi.decodeString,
      ),
      keyVaultKeyUriVersion: pulumi.decodeOptional(
        map['keyVaultKeyUriVersion'],
        pulumi.decodeString,
      ),
      keysMetadata: pulumi.decodeNullableObject(
        map['keysMetadata'],
        DatabaseAccountKeysMetadataResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, LocationResponse.fromMap),
      ),
      minimalTlsVersion: pulumi.decodeOptional(
        map['minimalTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAclBypass: pulumi.decodeOptional(
        map['networkAclBypass'],
        pulumi.decodeString,
      ),
      networkAclBypassResourceIds: pulumi.decodeOptional(
        map['networkAclBypassResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      readLocations: pulumi.decodeOptional(
        map['readLocations'],
        (value) => pulumi.decodeObjectList(value, LocationResponse.fromMap),
      ),
      restoreParameters: pulumi.decodeNullableObject(
        map['restoreParameters'],
        RestoreParametersResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkRules: pulumi.decodeOptional(
        map['virtualNetworkRules'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualNetworkRuleResponse.fromMap),
      ),
      writeLocations: pulumi.decodeOptional(
        map['writeLocations'],
        (value) => pulumi.decodeObjectList(value, LocationResponse.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetDatabaseAccountResultBackupPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDatabaseAccountResultBackupPolicyUnion item => item,
    ContinuousModeBackupPolicyResponse item =>
      GetDatabaseAccountResultBackupPolicyUnionAsContinuousModeBackupPolicyResponse(
        item,
      ),
    PeriodicModeBackupPolicyResponse item =>
      GetDatabaseAccountResultBackupPolicyUnionAsPeriodicModeBackupPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetDatabaseAccountResultBackupPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetDatabaseAccountResultBackupPolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Continuous' =>
      GetDatabaseAccountResultBackupPolicyUnionAsContinuousModeBackupPolicyResponse(
        ContinuousModeBackupPolicyResponse.fromMap(map),
      ),
    'Periodic' =>
      GetDatabaseAccountResultBackupPolicyUnionAsPeriodicModeBackupPolicyResponse(
        PeriodicModeBackupPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetDatabaseAccountResultBackupPolicyUnion discriminator',
    ),
  };
}

final class const GetDatabaseAccountResultBackupPolicyUnionAsContinuousModeBackupPolicyResponse(
  final ContinuousModeBackupPolicyResponse value,
) extends GetDatabaseAccountResultBackupPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Continuous', ...value.toMap()};
}

final class const GetDatabaseAccountResultBackupPolicyUnionAsPeriodicModeBackupPolicyResponse(
  final PeriodicModeBackupPolicyResponse value,
) extends GetDatabaseAccountResultBackupPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Periodic', ...value.toMap()};
}
