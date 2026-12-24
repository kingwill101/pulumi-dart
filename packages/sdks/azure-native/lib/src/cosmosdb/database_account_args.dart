import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytical_storage_configuration.dart';
import 'api_properties.dart';
import 'capability.dart';
import 'capacity.dart';
import 'consistency_policy.dart';
import 'continuous_mode_backup_policy.dart';
import 'cors_policy.dart';
import 'database_account_offer_type.dart';
import 'ip_address_or_range.dart';
import 'location.dart';
import 'managed_service_identity.dart';
import 'network_acl_bypass.dart';
import 'periodic_mode_backup_policy.dart';
import 'restore_parameters.dart';
import 'virtual_network_rule.dart';

/// {@template pulumi_cosmosdb_database_account_args_doc}
/// The set of arguments for DatabaseAccount.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_database_account_args_doc}
class DatabaseAccountArgs {
  /// Cosmos DB database account name.
  final pulumi.Input<String?>? accountName;

  /// Analytical storage specific properties.
  final pulumi.Input<AnalyticalStorageConfiguration?>?
  analyticalStorageConfiguration;

  /// API specific properties. Currently, supported only for MongoDB API.
  final pulumi.Input<ApiProperties?>? apiProperties;

  /// The object representing the policy for taking backups on an account.
  final pulumi.Input<dynamic>? backupPolicy;

  /// List of Cosmos DB capabilities for the account
  final pulumi.Input<List<Capability>?>? capabilities;

  /// The object that represents all properties related to capacity enforcement on an account.
  final pulumi.Input<Capacity?>? capacity;

  /// The cassandra connector offer type for the Cosmos DB database C* account.
  final pulumi.Input<dynamic>? connectorOffer;

  /// The consistency policy for the Cosmos DB account.
  final pulumi.Input<ConsistencyPolicy?>? consistencyPolicy;

  /// The CORS policy for the Cosmos DB database account.
  final pulumi.Input<List<CorsPolicy>?>? cors;

  /// Enum to indicate the mode of account creation.
  final pulumi.Input<dynamic>? createMode;

  /// Indicates the status of the Customer Managed Key feature on the account. In case there are errors, the property provides troubleshooting guidance.
  final pulumi.Input<String?>? customerManagedKeyStatus;

  /// The offer type for the database
  final pulumi.Input<DatabaseAccountOfferType> databaseAccountOfferType;

  /// The default identity for accessing key vault used in features like customer managed keys. The default identity needs to be explicitly set by the users. It can be "FirstPartyIdentity", "SystemAssignedIdentity" and more.
  final pulumi.Input<String?>? defaultIdentity;

  /// Enum to indicate default Priority Level of request for Priority Based Execution.
  final pulumi.Input<dynamic>? defaultPriorityLevel;

  /// Disable write operations on metadata resources (databases, containers, throughput) via account keys
  final pulumi.Input<bool?>? disableKeyBasedMetadataWriteAccess;

  /// Opt-out of local authentication and ensure only MSI and AAD can be used exclusively for authentication.
  final pulumi.Input<bool?>? disableLocalAuth;

  /// Flag to indicate whether to enable storage analytics.
  final pulumi.Input<bool?>? enableAnalyticalStorage;

  /// Enables automatic failover of the write region in the rare event that the region is unavailable due to an outage. Automatic failover will result in a new write region for the account and is chosen based on the failover priorities configured for the account.
  final pulumi.Input<bool?>? enableAutomaticFailover;

  /// Flag to indicate enabling/disabling of Burst Capacity feature on the account
  final pulumi.Input<bool?>? enableBurstCapacity;

  /// Enables the cassandra connector on the Cosmos DB C* account
  final pulumi.Input<bool?>? enableCassandraConnector;

  /// Flag to indicate whether Free Tier is enabled.
  final pulumi.Input<bool?>? enableFreeTier;

  /// Enables the account to write in multiple locations
  final pulumi.Input<bool?>? enableMultipleWriteLocations;

  /// Flag to indicate enabling/disabling of Partition Merge feature on the account
  final pulumi.Input<bool?>? enablePartitionMerge;

  /// Flag to indicate enabling/disabling of PerRegionPerPartitionAutoscale feature on the account
  final pulumi.Input<bool?>? enablePerRegionPerPartitionAutoscale;

  /// Flag to indicate enabling/disabling of Priority Based Execution Preview feature on the account
  final pulumi.Input<bool?>? enablePriorityBasedExecution;

  /// Identity for the resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity;

  /// List of IpRules.
  final pulumi.Input<List<IpAddressOrRange>?>? ipRules;

  /// Flag to indicate whether to enable/disable Virtual Network ACL rules.
  final pulumi.Input<bool?>? isVirtualNetworkFilterEnabled;

  /// The URI of the key vault
  final pulumi.Input<String?>? keyVaultKeyUri;

  /// Indicates the type of database account. This can only be set at database account creation.
  final pulumi.Input<dynamic>? kind;

  /// The location of the resource group to which the resource belongs.
  final pulumi.Input<String?>? location;

  /// An array that contains the georeplication locations enabled for the Cosmos DB account.
  final pulumi.Input<List<Location>> locations;

  /// Indicates the minimum allowed Tls version. The default value is Tls 1.2. Cassandra and Mongo APIs only work with Tls 1.2.
  final pulumi.Input<dynamic>? minimalTlsVersion;

  /// Indicates what services are allowed to bypass firewall checks.
  final pulumi.Input<NetworkAclBypass?>? networkAclBypass;

  /// An array that contains the Resource Ids for Network Acl Bypass for the Cosmos DB account.
  final pulumi.Input<List<String>?>? networkAclBypassResourceIds;

  /// Whether requests from Public Network are allowed
  final pulumi.Input<dynamic>? publicNetworkAccess;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Parameters to indicate the information about the restore.
  final pulumi.Input<RestoreParameters?>? restoreParameters;

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final pulumi.Input<Map<String, String>?>? tags;

  /// List of Virtual Network ACL rules configured for the Cosmos DB account.
  final pulumi.Input<List<VirtualNetworkRule>?>? virtualNetworkRules;

  /// Creates a new [DatabaseAccountArgs].
  /// [accountName] Cosmos DB database account name.
  /// [analyticalStorageConfiguration] Analytical storage specific properties.
  /// [apiProperties] API specific properties. Currently, supported only for MongoDB API.
  /// [backupPolicy] The object representing the policy for taking backups on an account.
  /// [capabilities] List of Cosmos DB capabilities for the account
  /// [capacity] The object that represents all properties related to capacity enforcement on an account.
  /// [connectorOffer] The cassandra connector offer type for the Cosmos DB database C* account.
  /// [consistencyPolicy] The consistency policy for the Cosmos DB account.
  /// [cors] The CORS policy for the Cosmos DB database account.
  /// [createMode] Enum to indicate the mode of account creation.
  /// [customerManagedKeyStatus] Indicates the status of the Customer Managed Key feature on the account. In case there are errors, the property provides troubleshooting guidance.
  /// [databaseAccountOfferType] The offer type for the database
  /// [defaultIdentity] The default identity for accessing key vault used in features like customer managed keys. The default identity needs to be explicitly set by the users. It can be "FirstPartyIdentity", "SystemAssignedIdentity" and more.
  /// [defaultPriorityLevel] Enum to indicate default Priority Level of request for Priority Based Execution.
  /// [disableKeyBasedMetadataWriteAccess] Disable write operations on metadata resources (databases, containers, throughput) via account keys
  /// [disableLocalAuth] Opt-out of local authentication and ensure only MSI and AAD can be used exclusively for authentication.
  /// [enableAnalyticalStorage] Flag to indicate whether to enable storage analytics.
  /// [enableAutomaticFailover] Enables automatic failover of the write region in the rare event that the region is unavailable due to an outage. Automatic failover will result in a new write region for the account and is chosen based on the failover priorities configured for the account.
  /// [enableBurstCapacity] Flag to indicate enabling/disabling of Burst Capacity feature on the account
  /// [enableCassandraConnector] Enables the cassandra connector on the Cosmos DB C* account
  /// [enableFreeTier] Flag to indicate whether Free Tier is enabled.
  /// [enableMultipleWriteLocations] Enables the account to write in multiple locations
  /// [enablePartitionMerge] Flag to indicate enabling/disabling of Partition Merge feature on the account
  /// [enablePerRegionPerPartitionAutoscale] Flag to indicate enabling/disabling of PerRegionPerPartitionAutoscale feature on the account
  /// [enablePriorityBasedExecution] Flag to indicate enabling/disabling of Priority Based Execution Preview feature on the account
  /// [identity] Identity for the resource.
  /// [ipRules] List of IpRules.
  /// [isVirtualNetworkFilterEnabled] Flag to indicate whether to enable/disable Virtual Network ACL rules.
  /// [keyVaultKeyUri] The URI of the key vault
  /// [kind] Indicates the type of database account. This can only be set at database account creation.
  /// [location] The location of the resource group to which the resource belongs.
  /// [locations] An array that contains the georeplication locations enabled for the Cosmos DB account.
  /// [minimalTlsVersion] Indicates the minimum allowed Tls version. The default value is Tls 1.2. Cassandra and Mongo APIs only work with Tls 1.2.
  /// [networkAclBypass] Indicates what services are allowed to bypass firewall checks.
  /// [networkAclBypassResourceIds] An array that contains the Resource Ids for Network Acl Bypass for the Cosmos DB account.
  /// [publicNetworkAccess] Whether requests from Public Network are allowed
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [restoreParameters] Parameters to indicate the information about the restore.
  /// [tags] Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  /// [virtualNetworkRules] List of Virtual Network ACL rules configured for the Cosmos DB account.
  new({
    this.accountName,
    this.analyticalStorageConfiguration,
    this.apiProperties,
    this.backupPolicy,
    this.capabilities,
    this.capacity,
    this.connectorOffer,
    this.consistencyPolicy,
    this.cors,
    pulumi.Input<dynamic>? createMode,
    this.customerManagedKeyStatus,
    required this.databaseAccountOfferType,
    this.defaultIdentity,
    this.defaultPriorityLevel,
    this.disableKeyBasedMetadataWriteAccess,
    this.disableLocalAuth,
    this.enableAnalyticalStorage,
    this.enableAutomaticFailover,
    this.enableBurstCapacity,
    this.enableCassandraConnector,
    this.enableFreeTier,
    this.enableMultipleWriteLocations,
    this.enablePartitionMerge,
    this.enablePerRegionPerPartitionAutoscale,
    this.enablePriorityBasedExecution,
    this.identity,
    this.ipRules,
    this.isVirtualNetworkFilterEnabled,
    this.keyVaultKeyUri,
    pulumi.Input<dynamic>? kind,
    this.location,
    required this.locations,
    this.minimalTlsVersion,
    this.networkAclBypass,
    this.networkAclBypassResourceIds,
    this.publicNetworkAccess,
    required this.resourceGroupName,
    this.restoreParameters,
    this.tags,
    this.virtualNetworkRules,
  }) : createMode = createMode ?? pulumi.Input.fromValue('Default'),
       kind = kind ?? pulumi.Input.fromValue('GlobalDocumentDB');

  /// Typed view of [backupPolicy].
  pulumi.Output<DatabaseAccountArgsBackupPolicyUnion?>? get backupPolicyValue =>
      switch (backupPolicy) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<DatabaseAccountArgsBackupPolicyUnion?>(
            input,
            (value) => value == null
                ? null
                : DatabaseAccountArgsBackupPolicyUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'analyticalStorageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticalStorageConfiguration,
            Map<String, dynamic>
          >(analyticalStorageConfiguration, (value) => value.toMap()),
      'apiProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ApiProperties,
            Map<String, dynamic>
          >(apiProperties, (value) => value.toMap()),
      'backupPolicy': ?backupPolicy,
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<Capability>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<Capability, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<Capacity, Map<String, dynamic>>(
            capacity,
            (value) => value.toMap(),
          ),
      'connectorOffer': ?connectorOffer,
      'consistencyPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConsistencyPolicy,
            Map<String, dynamic>
          >(consistencyPolicy, (value) => value.toMap()),
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            List<CorsPolicy>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) =>
                pulumi.Input.encodeList<CorsPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'createMode': ?createMode,
      'customerManagedKeyStatus': ?customerManagedKeyStatus,
      'databaseAccountOfferType':
          pulumi.Input.mapInputValue<DatabaseAccountOfferType, String>(
            databaseAccountOfferType,
            (value) => value.wireValue,
          ),
      'defaultIdentity': ?defaultIdentity,
      'defaultPriorityLevel': ?defaultPriorityLevel,
      'disableKeyBasedMetadataWriteAccess': ?disableKeyBasedMetadataWriteAccess,
      'disableLocalAuth': ?disableLocalAuth,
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
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpAddressOrRange>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<IpAddressOrRange, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'isVirtualNetworkFilterEnabled': ?isVirtualNetworkFilterEnabled,
      'keyVaultKeyUri': ?keyVaultKeyUri,
      'kind': ?kind,
      'location': ?location,
      'locations':
          pulumi
              .Input.mapInputValue<List<Location>, List<Map<String, dynamic>>>(
            locations,
            (value) => pulumi.Input.encodeList<Location, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'minimalTlsVersion': ?minimalTlsVersion,
      'networkAclBypass':
          ?pulumi.Input.mapOptionalInputValue<NetworkAclBypass, String>(
            networkAclBypass,
            (value) => value.wireValue,
          ),
      'networkAclBypassResourceIds': ?networkAclBypassResourceIds,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreParameters,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
      'tags': ?tags,
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkRule>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      analyticalStorageConfiguration: pulumi.decodeOptionalObjectInput(
        map['analyticalStorageConfiguration'],
        AnalyticalStorageConfiguration.fromMap,
      ),
      apiProperties: pulumi.decodeOptionalObjectInput(
        map['apiProperties'],
        ApiProperties.fromMap,
      ),
      backupPolicy: pulumi.decodeOptionalInput(
        map['backupPolicy'],
        (value) => value,
      ),
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(value, Capability.fromMap),
      ),
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        Capacity.fromMap,
      ),
      connectorOffer: pulumi.decodeOptionalInput(
        map['connectorOffer'],
        (value) => value,
      ),
      consistencyPolicy: pulumi.decodeOptionalObjectInput(
        map['consistencyPolicy'],
        ConsistencyPolicy.fromMap,
      ),
      cors: pulumi.decodeOptionalInput(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, CorsPolicy.fromMap),
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      customerManagedKeyStatus: pulumi.decodeOptionalInput(
        map['customerManagedKeyStatus'],
        pulumi.decodeString,
      ),
      databaseAccountOfferType: pulumi.decodeEnumInput(
        map['databaseAccountOfferType'],
        DatabaseAccountOfferType.fromValue,
      ),
      defaultIdentity: pulumi.decodeOptionalInput(
        map['defaultIdentity'],
        pulumi.decodeString,
      ),
      defaultPriorityLevel: pulumi.decodeOptionalInput(
        map['defaultPriorityLevel'],
        (value) => value,
      ),
      disableKeyBasedMetadataWriteAccess: pulumi.decodeOptionalInput(
        map['disableKeyBasedMetadataWriteAccess'],
        pulumi.decodeBool,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      enableAnalyticalStorage: pulumi.decodeOptionalInput(
        map['enableAnalyticalStorage'],
        pulumi.decodeBool,
      ),
      enableAutomaticFailover: pulumi.decodeOptionalInput(
        map['enableAutomaticFailover'],
        pulumi.decodeBool,
      ),
      enableBurstCapacity: pulumi.decodeOptionalInput(
        map['enableBurstCapacity'],
        pulumi.decodeBool,
      ),
      enableCassandraConnector: pulumi.decodeOptionalInput(
        map['enableCassandraConnector'],
        pulumi.decodeBool,
      ),
      enableFreeTier: pulumi.decodeOptionalInput(
        map['enableFreeTier'],
        pulumi.decodeBool,
      ),
      enableMultipleWriteLocations: pulumi.decodeOptionalInput(
        map['enableMultipleWriteLocations'],
        pulumi.decodeBool,
      ),
      enablePartitionMerge: pulumi.decodeOptionalInput(
        map['enablePartitionMerge'],
        pulumi.decodeBool,
      ),
      enablePerRegionPerPartitionAutoscale: pulumi.decodeOptionalInput(
        map['enablePerRegionPerPartitionAutoscale'],
        pulumi.decodeBool,
      ),
      enablePriorityBasedExecution: pulumi.decodeOptionalInput(
        map['enablePriorityBasedExecution'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IpAddressOrRange.fromMap),
      ),
      isVirtualNetworkFilterEnabled: pulumi.decodeOptionalInput(
        map['isVirtualNetworkFilterEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultKeyUri: pulumi.decodeOptionalInput(
        map['keyVaultKeyUri'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, Location.fromMap),
      ),
      minimalTlsVersion: pulumi.decodeOptionalInput(
        map['minimalTlsVersion'],
        (value) => value,
      ),
      networkAclBypass: pulumi.decodeEnumOptionalInput(
        map['networkAclBypass'],
        NetworkAclBypass.fromValue,
      ),
      networkAclBypassResourceIds: pulumi.decodeOptionalInput(
        map['networkAclBypassResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restoreParameters: pulumi.decodeOptionalObjectInput(
        map['restoreParameters'],
        RestoreParameters.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(value, VirtualNetworkRule.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class DatabaseAccountArgsBackupPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DatabaseAccountArgsBackupPolicyUnion item => item,
    ContinuousModeBackupPolicy item =>
      DatabaseAccountArgsBackupPolicyUnionAsContinuousModeBackupPolicy(item),
    PeriodicModeBackupPolicy item =>
      DatabaseAccountArgsBackupPolicyUnionAsPeriodicModeBackupPolicy(item),
    Map map => pulumi.decodeObject(
      map,
      DatabaseAccountArgsBackupPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DatabaseAccountArgsBackupPolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Continuous' =>
      DatabaseAccountArgsBackupPolicyUnionAsContinuousModeBackupPolicy(
        ContinuousModeBackupPolicy.fromMap(map),
      ),
    'Periodic' =>
      DatabaseAccountArgsBackupPolicyUnionAsPeriodicModeBackupPolicy(
        PeriodicModeBackupPolicy.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DatabaseAccountArgsBackupPolicyUnion discriminator',
    ),
  };
}

final class const DatabaseAccountArgsBackupPolicyUnionAsContinuousModeBackupPolicy(
  final ContinuousModeBackupPolicy value,
) extends DatabaseAccountArgsBackupPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Continuous', ...value.toMap()};
}

final class const DatabaseAccountArgsBackupPolicyUnionAsPeriodicModeBackupPolicy(
  final PeriodicModeBackupPolicy value,
) extends DatabaseAccountArgsBackupPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Periodic', ...value.toMap()};
}
