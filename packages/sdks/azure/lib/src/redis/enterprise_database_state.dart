// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_database_module.dart';

/// Input properties used for looking up and filtering EnterpriseDatabase resources.
class const EnterpriseDatabaseState({
  /// Specifies whether redis clients can connect using TLS-encrypted or plaintext redis protocols. Possible values are `Encrypted` and `Plaintext`. Defaults to `Encrypted`. Changing this forces a new Redis Enterprise Database to be created.
  final pulumi.Input<String?>? clientProtocol,

  /// The resource id of the Redis Enterprise Cluster to deploy this Redis Enterprise Database. Changing this forces a new Redis Enterprise Database to be created.
  final pulumi.Input<String?>? clusterId,

  /// Clustering policy Specified at create time. Possible values are `EnterpriseCluster` and `OSSCluster`. Defaults to `OSSCluster`. Changing this forces a new Redis Enterprise Database to be created.
  final pulumi.Input<String?>? clusteringPolicy,

  /// Redis eviction policy possible values are `AllKeysLFU`, `AllKeysLRU`, `AllKeysRandom`, `VolatileLRU`, `VolatileLFU`, `VolatileTTL`, `VolatileRandom` and `NoEviction`. Changing this forces a new Redis Enterprise Database to be created. Defaults to `VolatileLRU`.
  final pulumi.Input<String?>? evictionPolicy,

  /// Nickname of the group of linked databases. Changing this force a new Redis Enterprise Geo Database to be created.
  final pulumi.Input<String?>? linkedDatabaseGroupNickname,

  /// A list of database resources to link with this database with a maximum of 5.
  ///
  /// &gt; **Note:** Only the newly created databases can be added to an existing geo-replication group. Existing regular databases or recreated databases cannot be added to the existing geo-replication group. Any linked database removed from the list will be forcefully unlinked. The only recommended operation is to delete after force-unlink and the recommended scenario of force-unlink is region outage. The database cannot be linked again after force-unlink.
  final pulumi.Input<List<String>?>? linkedDatabaseIds,

  /// A `module` block as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Only `RediSearch` and `RedisJSON` modules are allowed with geo-replication
  final pulumi.Input<List<EnterpriseDatabaseModule>?>? modules,

  /// The name which should be used for this Redis Enterprise Database. Currently the acceptable value for this argument is `default`. Defaults to `default`. Changing this forces a new Redis Enterprise Database to be created.
  final pulumi.Input<String?>? name,

  /// TCP port of the database endpoint. Specified at create time. Defaults to an available port. Changing this forces a new Redis Enterprise Database to be created. Defaults to `10000`.
  final pulumi.Input<int?>? port,

  /// The Primary Access Key for the Redis Enterprise Database Instance.
  final pulumi.Input<String?>? primaryAccessKey,

  /// The Secondary Access Key for the Redis Enterprise Database Instance.
  final pulumi.Input<String?>? secondaryAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientProtocol': ?clientProtocol,
      'clusterId': ?clusterId,
      'clusteringPolicy': ?clusteringPolicy,
      'evictionPolicy': ?evictionPolicy,
      'linkedDatabaseGroupNickname': ?linkedDatabaseGroupNickname,
      'linkedDatabaseIds': ?linkedDatabaseIds,
      'modules':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseDatabaseModule>,
            List<Map<String, dynamic>>
          >(
            modules,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseDatabaseModule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'port': ?port,
      'primaryAccessKey': ?primaryAccessKey,
      'secondaryAccessKey': ?secondaryAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientProtocol: pulumi.decodeOptionalInput(
        map['clientProtocol'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      clusteringPolicy: pulumi.decodeOptionalInput(
        map['clusteringPolicy'],
        pulumi.decodeString,
      ),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      linkedDatabaseGroupNickname: pulumi.decodeOptionalInput(
        map['linkedDatabaseGroupNickname'],
        pulumi.decodeString,
      ),
      linkedDatabaseIds: pulumi.decodeOptionalInput(
        map['linkedDatabaseIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modules: pulumi.decodeOptionalInput(
        map['modules'],
        (value) =>
            pulumi.decodeObjectList(value, EnterpriseDatabaseModule.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      primaryAccessKey: pulumi.decodeOptionalInput(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptionalInput(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
