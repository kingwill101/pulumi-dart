// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_global_cluster_member.dart';

/// Result data returned by getGlobalCluster.
class const GetGlobalClusterResult({
  /// RDS Global Cluster ARN
  final String? arn,

  /// Name of the automatically created database on cluster creation.
  final String? databaseName,

  /// If the Global Cluster should have deletion protection enabled. The database can't be deleted when this value is set to `true`.
  final bool? deletionProtection,

  /// Endpoint for the Global Cluster.
  final String? endpoint,

  /// Name of the database engine.
  final String? engine,

  /// Current lifecycle support status of the database engine for this Global Cluster.
  final String? engineLifecycleSupport,

  /// Version of the database engine for this Global Cluster.
  final String? engineVersion,
  final String? identifier,

  /// Set of objects containing Global Cluster members.
  final List<GetGlobalClusterMember>? members,
  final String? region,

  /// AWS Region-unique, immutable identifier for the global database cluster.
  final String? resourceId,

  /// Whether the DB cluster is encrypted.
  final bool? storageEncrypted,

  /// Map of tags assigned to the Global Cluster.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'databaseName': ?databaseName,
      'deletionProtection': ?deletionProtection,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineLifecycleSupport': ?engineLifecycleSupport,
      'engineVersion': ?engineVersion,
      'identifier': ?identifier,
      'members': ?switch (members) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGlobalClusterMember, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
      'resourceId': ?resourceId,
      'storageEncrypted': ?storageEncrypted,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      engineLifecycleSupport: pulumi.decodeOptional(
        map['engineLifecycleSupport'],
        pulumi.decodeString,
      ),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptional(map['identifier'], pulumi.decodeString),
      members: pulumi.decodeOptional(
        map['members'],
        (value) =>
            pulumi.decodeObjectList(value, GetGlobalClusterMember.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      storageEncrypted: pulumi.decodeOptional(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
