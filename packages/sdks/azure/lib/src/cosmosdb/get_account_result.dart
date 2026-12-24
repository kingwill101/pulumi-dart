// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_capability.dart';
import 'get_account_consistency_policy.dart';
import 'get_account_geo_location.dart';
import 'get_account_virtual_network_rule.dart';

/// Result data returned by getAccount.
class const GetAccountResult({
  /// If automatic failover is enabled for this CosmosDB Account.
  final bool? automaticFailoverEnabled,

  /// Capabilities enabled on this Cosmos DB account.
  final List<GetAccountCapability>? capabilities,
  final List<GetAccountConsistencyPolicy>? consistencyPolicies,

  /// The endpoint used to connect to the CosmosDB account.
  final String? endpoint,

  /// If Free Tier pricing option is enabled for this CosmosDB Account. You can have up to one free tier Azure Cosmos DB account per Azure subscription.
  final bool? freeTierEnabled,
  final List<GetAccountGeoLocation>? geoLocations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The current IP Filter for this CosmosDB account
  final String? ipRangeFilter,

  /// If virtual network filtering is enabled for this Cosmos DB account.
  final bool? isVirtualNetworkFilterEnabled,

  /// The Key Vault key URI for CMK encryption.
  final String? keyVaultKeyId,

  /// The Kind of the CosmosDB account.
  final String? kind,

  /// The name of the Azure region hosting replicated data.
  final String? location,

  /// If multiple write locations are enabled for this Cosmos DB account.
  final bool? multipleWriteLocationsEnabled,
  final String? name,

  /// The Offer Type to used by this CosmosDB Account.
  final String? offerType,

  /// The primary key for the CosmosDB account.
  final String? primaryKey,

  /// The primary Mongodb connection string for the CosmosDB account.
  final String? primaryMongodbConnectionString,

  /// The primary read-only Key for the CosmosDB account.
  final String? primaryReadonlyKey,

  /// The primary readonly Mongodb connection string for the CosmosDB account.
  final String? primaryReadonlyMongodbConnectionString,

  /// The primary read-only SQL connection string for the CosmosDB account.
  final String? primaryReadonlySqlConnectionString,

  /// The primary SQL connection string for the CosmosDB Account.
  final String? primarySqlConnectionString,

  /// A list of read endpoints available for this CosmosDB account.
  final List<String>? readEndpoints,
  final String? resourceGroupName,

  /// The secondary key for the CosmosDB account.
  final String? secondaryKey,

  /// The secondary Mongodb connection string for the CosmosDB account.
  final String? secondaryMongodbConnectionString,

  /// The secondary read-only key for the CosmosDB account.
  final String? secondaryReadonlyKey,

  /// The secondary readonly Mongodb connection string for the CosmosDB account.
  final String? secondaryReadonlyMongodbConnectionString,

  /// The secondary read-only SQL connection string for the CosmosDB account.
  final String? secondaryReadonlySqlConnectionString,

  /// The secondary SQL connection string for the CosmosDB Account.
  final String? secondarySqlConnectionString,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// Subnets that are allowed to access this CosmosDB account.
  final List<GetAccountVirtualNetworkRule>? virtualNetworkRules,

  /// A list of write endpoints available for this CosmosDB account.
  final List<String>? writeEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticFailoverEnabled': ?automaticFailoverEnabled,
      'capabilities': ?switch (capabilities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountCapability, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'consistencyPolicies': ?switch (consistencyPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountConsistencyPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'endpoint': ?endpoint,
      'freeTierEnabled': ?freeTierEnabled,
      'geoLocations': ?switch (geoLocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountGeoLocation, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ipRangeFilter': ?ipRangeFilter,
      'isVirtualNetworkFilterEnabled': ?isVirtualNetworkFilterEnabled,
      'keyVaultKeyId': ?keyVaultKeyId,
      'kind': ?kind,
      'location': ?location,
      'multipleWriteLocationsEnabled': ?multipleWriteLocationsEnabled,
      'name': ?name,
      'offerType': ?offerType,
      'primaryKey': ?primaryKey,
      'primaryMongodbConnectionString': ?primaryMongodbConnectionString,
      'primaryReadonlyKey': ?primaryReadonlyKey,
      'primaryReadonlyMongodbConnectionString':
          ?primaryReadonlyMongodbConnectionString,
      'primaryReadonlySqlConnectionString': ?primaryReadonlySqlConnectionString,
      'primarySqlConnectionString': ?primarySqlConnectionString,
      'readEndpoints': ?readEndpoints,
      'resourceGroupName': ?resourceGroupName,
      'secondaryKey': ?secondaryKey,
      'secondaryMongodbConnectionString': ?secondaryMongodbConnectionString,
      'secondaryReadonlyKey': ?secondaryReadonlyKey,
      'secondaryReadonlyMongodbConnectionString':
          ?secondaryReadonlyMongodbConnectionString,
      'secondaryReadonlySqlConnectionString':
          ?secondaryReadonlySqlConnectionString,
      'secondarySqlConnectionString': ?secondarySqlConnectionString,
      'tags': ?tags,
      'virtualNetworkRules': ?switch (virtualNetworkRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountVirtualNetworkRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'writeEndpoints': ?writeEndpoints,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticFailoverEnabled: pulumi.decodeOptional(
        map['automaticFailoverEnabled'],
        pulumi.decodeBool,
      ),
      capabilities: pulumi.decodeOptional(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(value, GetAccountCapability.fromMap),
      ),
      consistencyPolicies: pulumi.decodeOptional(
        map['consistencyPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountConsistencyPolicy.fromMap),
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      freeTierEnabled: pulumi.decodeOptional(
        map['freeTierEnabled'],
        pulumi.decodeBool,
      ),
      geoLocations: pulumi.decodeOptional(
        map['geoLocations'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountGeoLocation.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipRangeFilter: pulumi.decodeOptional(
        map['ipRangeFilter'],
        pulumi.decodeString,
      ),
      isVirtualNetworkFilterEnabled: pulumi.decodeOptional(
        map['isVirtualNetworkFilterEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultKeyId: pulumi.decodeOptional(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      multipleWriteLocationsEnabled: pulumi.decodeOptional(
        map['multipleWriteLocationsEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offerType: pulumi.decodeOptional(map['offerType'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      primaryMongodbConnectionString: pulumi.decodeOptional(
        map['primaryMongodbConnectionString'],
        pulumi.decodeString,
      ),
      primaryReadonlyKey: pulumi.decodeOptional(
        map['primaryReadonlyKey'],
        pulumi.decodeString,
      ),
      primaryReadonlyMongodbConnectionString: pulumi.decodeOptional(
        map['primaryReadonlyMongodbConnectionString'],
        pulumi.decodeString,
      ),
      primaryReadonlySqlConnectionString: pulumi.decodeOptional(
        map['primaryReadonlySqlConnectionString'],
        pulumi.decodeString,
      ),
      primarySqlConnectionString: pulumi.decodeOptional(
        map['primarySqlConnectionString'],
        pulumi.decodeString,
      ),
      readEndpoints: pulumi.decodeOptional(
        map['readEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      secondaryMongodbConnectionString: pulumi.decodeOptional(
        map['secondaryMongodbConnectionString'],
        pulumi.decodeString,
      ),
      secondaryReadonlyKey: pulumi.decodeOptional(
        map['secondaryReadonlyKey'],
        pulumi.decodeString,
      ),
      secondaryReadonlyMongodbConnectionString: pulumi.decodeOptional(
        map['secondaryReadonlyMongodbConnectionString'],
        pulumi.decodeString,
      ),
      secondaryReadonlySqlConnectionString: pulumi.decodeOptional(
        map['secondaryReadonlySqlConnectionString'],
        pulumi.decodeString,
      ),
      secondarySqlConnectionString: pulumi.decodeOptional(
        map['secondarySqlConnectionString'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkRules: pulumi.decodeOptional(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountVirtualNetworkRule.fromMap,
        ),
      ),
      writeEndpoints: pulumi.decodeOptional(
        map['writeEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
