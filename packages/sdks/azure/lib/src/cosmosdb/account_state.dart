// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_analytical_storage.dart';
import 'account_backup.dart';
import 'account_capability.dart';
import 'account_capacity.dart';
import 'account_consistency_policy.dart';
import 'account_cors_rule.dart';
import 'account_geo_location.dart';
import 'account_identity.dart';
import 'account_restore.dart';
import 'account_virtual_network_rule.dart';

/// Input properties used for looking up and filtering Account resources.
class const AccountState({
  final pulumi.Input<bool?>? accessKeyMetadataWritesEnabled,

  /// An `analyticalStorage` block as defined below.
  final pulumi.Input<AccountAnalyticalStorage?>? analyticalStorage,
  final pulumi.Input<bool?>? analyticalStorageEnabled,
  final pulumi.Input<bool?>? automaticFailoverEnabled,
  final pulumi.Input<AccountBackup?>? backup,
  final pulumi.Input<bool?>? burstCapacityEnabled,
  final pulumi.Input<List<AccountCapability>?>? capabilities,

  /// A `capacity` block as defined below.
  final pulumi.Input<AccountCapacity?>? capacity,
  final pulumi.Input<AccountConsistencyPolicy?>? consistencyPolicy,
  final pulumi.Input<AccountCorsRule?>? corsRule,

  /// The creation mode for the CosmosDB Account. Possible values are `Default` and `Restore`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `createMode` can only be defined when the `backup.type` is set to `Continuous`.
  final pulumi.Input<String?>? createMode,

  /// The default identity for accessing Key Vault. Possible values are `FirstPartyIdentity`, `SystemAssignedIdentity` or `UserAssignedIdentity`. Defaults to `FirstPartyIdentity`.
  final pulumi.Input<String?>? defaultIdentityType,

  /// The endpoint used to connect to the CosmosDB account.
  final pulumi.Input<String?>? endpoint,
  final pulumi.Input<bool?>? freeTierEnabled,
  final pulumi.Input<List<AccountGeoLocation>?>? geoLocations,
  final pulumi.Input<AccountIdentity?>? identity,
  final pulumi.Input<List<String>?>? ipRangeFilters,
  final pulumi.Input<bool?>? isVirtualNetworkFilterEnabled,
  final pulumi.Input<String?>? keyVaultKeyId,
  final pulumi.Input<String?>? kind,
  final pulumi.Input<bool?>? localAuthenticationDisabled,
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? managedHsmKeyId,

  /// Specifies the minimal TLS version for the CosmosDB account. Possible values are: `Tls`, `Tls11`, and `Tls12`. Defaults to `Tls12`.
  ///
  /// &gt; **Note:** Azure Services will require TLS 1.2+ by August 2025, please see this [announcement](https://azure.microsoft.com/en-us/updates/v2/update-retirement-tls1-0-tls1-1-versions-azure-services/) for more details.
  final pulumi.Input<String?>? minimalTlsVersion,
  final pulumi.Input<String?>? mongoServerVersion,
  final pulumi.Input<bool?>? multipleWriteLocationsEnabled,

  /// Specifies the name of the CosmosDB Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
  final pulumi.Input<bool?>? networkAclBypassForAzureServices,
  final pulumi.Input<List<String>?>? networkAclBypassIds,

  /// Specifies the Offer Type to use for this CosmosDB Account; currently, this can only be set to `Standard`.
  final pulumi.Input<String?>? offerType,
  final pulumi.Input<bool?>? partitionMergeEnabled,

  /// The Primary key for the CosmosDB Account.
  final pulumi.Input<String?>? primaryKey,

  /// Primary Mongodb connection string for the CosmosDB Account.
  final pulumi.Input<String?>? primaryMongodbConnectionString,

  /// The Primary read-only Key for the CosmosDB Account.
  final pulumi.Input<String?>? primaryReadonlyKey,

  /// Primary readonly Mongodb connection string for the CosmosDB Account.
  final pulumi.Input<String?>? primaryReadonlyMongodbConnectionString,

  /// Primary readonly SQL connection string for the CosmosDB Account.
  final pulumi.Input<String?>? primaryReadonlySqlConnectionString,

  /// Primary SQL connection string for the CosmosDB Account.
  final pulumi.Input<String?>? primarySqlConnectionString,
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// A list of read endpoints available for this CosmosDB account.
  final pulumi.Input<List<String>?>? readEndpoints,

  /// The name of the resource group in which the CosmosDB Account is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
  final pulumi.Input<AccountRestore?>? restore,

  /// The Secondary key for the CosmosDB Account.
  final pulumi.Input<String?>? secondaryKey,

  /// Secondary Mongodb connection string for the CosmosDB Account.
  final pulumi.Input<String?>? secondaryMongodbConnectionString,

  /// The Secondary read-only key for the CosmosDB Account.
  final pulumi.Input<String?>? secondaryReadonlyKey,

  /// Secondary readonly Mongodb connection string for the CosmosDB Account.
  final pulumi.Input<String?>? secondaryReadonlyMongodbConnectionString,

  /// Secondary readonly SQL connection string for the CosmosDB Account.
  final pulumi.Input<String?>? secondaryReadonlySqlConnectionString,

  /// Secondary SQL connection string for the CosmosDB Account.
  final pulumi.Input<String?>? secondarySqlConnectionString,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<List<AccountVirtualNetworkRule>?>? virtualNetworkRules,

  /// A list of write endpoints available for this CosmosDB account.
  final pulumi.Input<List<String>?>? writeEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyMetadataWritesEnabled': ?accessKeyMetadataWritesEnabled,
      'analyticalStorage':
          ?pulumi.Input.mapOptionalInputValue<
            AccountAnalyticalStorage,
            Map<String, dynamic>
          >(analyticalStorage, (value) => value.toMap()),
      'analyticalStorageEnabled': ?analyticalStorageEnabled,
      'automaticFailoverEnabled': ?automaticFailoverEnabled,
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            AccountBackup,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'burstCapacityEnabled': ?burstCapacityEnabled,
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountCapability>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<
                  AccountCapability,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            AccountCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'consistencyPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AccountConsistencyPolicy,
            Map<String, dynamic>
          >(consistencyPolicy, (value) => value.toMap()),
      'corsRule':
          ?pulumi.Input.mapOptionalInputValue<
            AccountCorsRule,
            Map<String, dynamic>
          >(corsRule, (value) => value.toMap()),
      'createMode': ?createMode,
      'defaultIdentityType': ?defaultIdentityType,
      'endpoint': ?endpoint,
      'freeTierEnabled': ?freeTierEnabled,
      'geoLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountGeoLocation>,
            List<Map<String, dynamic>>
          >(
            geoLocations,
            (value) =>
                pulumi.Input.encodeList<
                  AccountGeoLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AccountIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'ipRangeFilters': ?ipRangeFilters,
      'isVirtualNetworkFilterEnabled': ?isVirtualNetworkFilterEnabled,
      'keyVaultKeyId': ?keyVaultKeyId,
      'kind': ?kind,
      'localAuthenticationDisabled': ?localAuthenticationDisabled,
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'managedHsmKeyId': ?managedHsmKeyId,
      'minimalTlsVersion': ?minimalTlsVersion,
      'mongoServerVersion': ?mongoServerVersion,
      'multipleWriteLocationsEnabled': ?multipleWriteLocationsEnabled,
      'name': ?name,
      'networkAclBypassForAzureServices': ?networkAclBypassForAzureServices,
      'networkAclBypassIds': ?networkAclBypassIds,
      'offerType': ?offerType,
      'partitionMergeEnabled': ?partitionMergeEnabled,
      'primaryKey': ?primaryKey,
      'primaryMongodbConnectionString': ?primaryMongodbConnectionString,
      'primaryReadonlyKey': ?primaryReadonlyKey,
      'primaryReadonlyMongodbConnectionString':
          ?primaryReadonlyMongodbConnectionString,
      'primaryReadonlySqlConnectionString': ?primaryReadonlySqlConnectionString,
      'primarySqlConnectionString': ?primarySqlConnectionString,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'readEndpoints': ?readEndpoints,
      'resourceGroupName': ?resourceGroupName,
      'restore':
          ?pulumi.Input.mapOptionalInputValue<
            AccountRestore,
            Map<String, dynamic>
          >(restore, (value) => value.toMap()),
      'secondaryKey': ?secondaryKey,
      'secondaryMongodbConnectionString': ?secondaryMongodbConnectionString,
      'secondaryReadonlyKey': ?secondaryReadonlyKey,
      'secondaryReadonlyMongodbConnectionString':
          ?secondaryReadonlyMongodbConnectionString,
      'secondaryReadonlySqlConnectionString':
          ?secondaryReadonlySqlConnectionString,
      'secondarySqlConnectionString': ?secondarySqlConnectionString,
      'tags': ?tags,
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountVirtualNetworkRule>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  AccountVirtualNetworkRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'writeEndpoints': ?writeEndpoints,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyMetadataWritesEnabled: pulumi.decodeOptionalInput(
        map['accessKeyMetadataWritesEnabled'],
        pulumi.decodeBool,
      ),
      analyticalStorage: pulumi.decodeOptionalObjectInput(
        map['analyticalStorage'],
        AccountAnalyticalStorage.fromMap,
      ),
      analyticalStorageEnabled: pulumi.decodeOptionalInput(
        map['analyticalStorageEnabled'],
        pulumi.decodeBool,
      ),
      automaticFailoverEnabled: pulumi.decodeOptionalInput(
        map['automaticFailoverEnabled'],
        pulumi.decodeBool,
      ),
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        AccountBackup.fromMap,
      ),
      burstCapacityEnabled: pulumi.decodeOptionalInput(
        map['burstCapacityEnabled'],
        pulumi.decodeBool,
      ),
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(value, AccountCapability.fromMap),
      ),
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        AccountCapacity.fromMap,
      ),
      consistencyPolicy: pulumi.decodeOptionalObjectInput(
        map['consistencyPolicy'],
        AccountConsistencyPolicy.fromMap,
      ),
      corsRule: pulumi.decodeOptionalObjectInput(
        map['corsRule'],
        AccountCorsRule.fromMap,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        pulumi.decodeString,
      ),
      defaultIdentityType: pulumi.decodeOptionalInput(
        map['defaultIdentityType'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      freeTierEnabled: pulumi.decodeOptionalInput(
        map['freeTierEnabled'],
        pulumi.decodeBool,
      ),
      geoLocations: pulumi.decodeOptionalInput(
        map['geoLocations'],
        (value) => pulumi.decodeObjectList(value, AccountGeoLocation.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AccountIdentity.fromMap,
      ),
      ipRangeFilters: pulumi.decodeOptionalInput(
        map['ipRangeFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isVirtualNetworkFilterEnabled: pulumi.decodeOptionalInput(
        map['isVirtualNetworkFilterEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultKeyId: pulumi.decodeOptionalInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      localAuthenticationDisabled: pulumi.decodeOptionalInput(
        map['localAuthenticationDisabled'],
        pulumi.decodeBool,
      ),
      localAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedHsmKeyId: pulumi.decodeOptionalInput(
        map['managedHsmKeyId'],
        pulumi.decodeString,
      ),
      minimalTlsVersion: pulumi.decodeOptionalInput(
        map['minimalTlsVersion'],
        pulumi.decodeString,
      ),
      mongoServerVersion: pulumi.decodeOptionalInput(
        map['mongoServerVersion'],
        pulumi.decodeString,
      ),
      multipleWriteLocationsEnabled: pulumi.decodeOptionalInput(
        map['multipleWriteLocationsEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkAclBypassForAzureServices: pulumi.decodeOptionalInput(
        map['networkAclBypassForAzureServices'],
        pulumi.decodeBool,
      ),
      networkAclBypassIds: pulumi.decodeOptionalInput(
        map['networkAclBypassIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      offerType: pulumi.decodeOptionalInput(
        map['offerType'],
        pulumi.decodeString,
      ),
      partitionMergeEnabled: pulumi.decodeOptionalInput(
        map['partitionMergeEnabled'],
        pulumi.decodeBool,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      primaryMongodbConnectionString: pulumi.decodeOptionalInput(
        map['primaryMongodbConnectionString'],
        pulumi.decodeString,
      ),
      primaryReadonlyKey: pulumi.decodeOptionalInput(
        map['primaryReadonlyKey'],
        pulumi.decodeString,
      ),
      primaryReadonlyMongodbConnectionString: pulumi.decodeOptionalInput(
        map['primaryReadonlyMongodbConnectionString'],
        pulumi.decodeString,
      ),
      primaryReadonlySqlConnectionString: pulumi.decodeOptionalInput(
        map['primaryReadonlySqlConnectionString'],
        pulumi.decodeString,
      ),
      primarySqlConnectionString: pulumi.decodeOptionalInput(
        map['primarySqlConnectionString'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      readEndpoints: pulumi.decodeOptionalInput(
        map['readEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restore: pulumi.decodeOptionalObjectInput(
        map['restore'],
        AccountRestore.fromMap,
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      secondaryMongodbConnectionString: pulumi.decodeOptionalInput(
        map['secondaryMongodbConnectionString'],
        pulumi.decodeString,
      ),
      secondaryReadonlyKey: pulumi.decodeOptionalInput(
        map['secondaryReadonlyKey'],
        pulumi.decodeString,
      ),
      secondaryReadonlyMongodbConnectionString: pulumi.decodeOptionalInput(
        map['secondaryReadonlyMongodbConnectionString'],
        pulumi.decodeString,
      ),
      secondaryReadonlySqlConnectionString: pulumi.decodeOptionalInput(
        map['secondaryReadonlySqlConnectionString'],
        pulumi.decodeString,
      ),
      secondarySqlConnectionString: pulumi.decodeOptionalInput(
        map['secondarySqlConnectionString'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) =>
            pulumi.decodeObjectList(value, AccountVirtualNetworkRule.fromMap),
      ),
      writeEndpoints: pulumi.decodeOptionalInput(
        map['writeEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
