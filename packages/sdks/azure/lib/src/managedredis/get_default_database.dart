// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_default_database_module.dart';

class const GetDefaultDatabase({
  /// Whether access key authentication is enabled for the database.
  required final pulumi.Input<bool> accessKeysAuthenticationEnabled,

  /// The client protocol used by the database (either `Encrypted` or `Plaintext`).
  required final pulumi.Input<String> clientProtocol,

  /// The clustering policy used by the database.
  required final pulumi.Input<String> clusteringPolicy,

  /// The Redis eviction policy used by the database.
  required final pulumi.Input<String> evictionPolicy,

  /// The name of the geo-replication group.
  required final pulumi.Input<String> geoReplicationGroupName,

  /// A list of linked database IDs for geo-replication.
  required final pulumi.Input<List<String>> geoReplicationLinkedDatabaseIds,

  /// The ID of the Managed Redis Database Instance.
  required final pulumi.Input<String> id,

  /// A list of `module` blocks as defined below.
  required final pulumi.Input<List<GetDefaultDatabaseModule>> modules,

  /// The frequency of Append Only File (AOF) backups.
  required final pulumi.Input<String> persistenceAppendOnlyFileBackupFrequency,

  /// The frequency of Redis Database (RDB) backups.
  required final pulumi.Input<String> persistenceRedisDatabaseBackupFrequency,

  /// The TCP port of the database endpoint.
  required final pulumi.Input<int> port,

  /// The Primary Access Key for the Managed Redis Database instance.
  required final pulumi.Input<String> primaryAccessKey,

  /// The Secondary Access Key for the Managed Redis Database instance.
  required final pulumi.Input<String> secondaryAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeysAuthenticationEnabled': accessKeysAuthenticationEnabled,
      'clientProtocol': clientProtocol,
      'clusteringPolicy': clusteringPolicy,
      'evictionPolicy': evictionPolicy,
      'geoReplicationGroupName': geoReplicationGroupName,
      'geoReplicationLinkedDatabaseIds': geoReplicationLinkedDatabaseIds,
      'id': id,
      'modules':
          pulumi.Input.mapInputValue<
            List<GetDefaultDatabaseModule>,
            List<Map<String, dynamic>>
          >(
            modules,
            (value) =>
                pulumi.Input.encodeList<
                  GetDefaultDatabaseModule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'persistenceAppendOnlyFileBackupFrequency':
          persistenceAppendOnlyFileBackupFrequency,
      'persistenceRedisDatabaseBackupFrequency':
          persistenceRedisDatabaseBackupFrequency,
      'port': port,
      'primaryAccessKey': primaryAccessKey,
      'secondaryAccessKey': secondaryAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeysAuthenticationEnabled: pulumi.decodeInput(
        map['accessKeysAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      clientProtocol: pulumi.decodeInput(
        map['clientProtocol'],
        pulumi.decodeString,
      ),
      clusteringPolicy: pulumi.decodeInput(
        map['clusteringPolicy'],
        pulumi.decodeString,
      ),
      evictionPolicy: pulumi.decodeInput(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      geoReplicationGroupName: pulumi.decodeInput(
        map['geoReplicationGroupName'],
        pulumi.decodeString,
      ),
      geoReplicationLinkedDatabaseIds: pulumi.decodeInput(
        map['geoReplicationLinkedDatabaseIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modules: pulumi.decodeInput(
        map['modules'],
        (value) =>
            pulumi.decodeObjectList(value, GetDefaultDatabaseModule.fromMap),
      ),
      persistenceAppendOnlyFileBackupFrequency: pulumi.decodeInput(
        map['persistenceAppendOnlyFileBackupFrequency'],
        pulumi.decodeString,
      ),
      persistenceRedisDatabaseBackupFrequency: pulumi.decodeInput(
        map['persistenceRedisDatabaseBackupFrequency'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      primaryAccessKey: pulumi.decodeInput(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeInput(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
