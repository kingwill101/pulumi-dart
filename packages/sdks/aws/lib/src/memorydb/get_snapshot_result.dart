// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshot_cluster_configuration.dart';

/// Result data returned by getSnapshot.
class const GetSnapshotResult({
  /// ARN of the snapshot.
  final String? arn,

  /// Configuration of the cluster from which the snapshot was taken.
  final List<GetSnapshotClusterConfiguration>? clusterConfigurations,

  /// Name of the MemoryDB cluster that this snapshot was taken from.
  final String? clusterName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN of the KMS key used to encrypt the snapshot at rest.
  final String? kmsKeyArn,

  /// Name of the cluster.
  final String? name,
  final String? region,

  /// Whether the snapshot is from an automatic backup (`automated`) or was created manually (`manual`).
  final String? source,

  /// Map of tags assigned to the snapshot.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterConfigurations': ?switch (clusterConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSnapshotClusterConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterName': ?clusterName,
      'id': ?id,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'source': ?source,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      clusterConfigurations: pulumi.decodeOptional(
        map['clusterConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotClusterConfiguration.fromMap,
        ),
      ),
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyArn: pulumi.decodeOptional(map['kmsKeyArn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
