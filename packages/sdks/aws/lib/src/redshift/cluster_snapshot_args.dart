// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_cluster_snapshot_cluster_snapshot_args_doc}
/// The set of arguments for ClusterSnapshot.
/// {@endtemplate}
/// {@macro pulumi_redshift_cluster_snapshot_cluster_snapshot_args_doc}
class const ClusterSnapshotArgs({
  /// The cluster identifier for which you want a snapshot.
  required final pulumi.Input<String> clusterIdentifier,

  /// The number of days that a manual snapshot is retained. If the value is `-1`, the manual snapshot is retained indefinitely. Valid values are -1 and between `1` and `3653`.
  final pulumi.Input<int?>? manualSnapshotRetentionPeriod,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A unique identifier for the snapshot that you are requesting. This identifier must be unique for all snapshots within the Amazon Web Services account.
  required final pulumi.Input<String> snapshotIdentifier,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIdentifier': clusterIdentifier,
      'manualSnapshotRetentionPeriod': ?manualSnapshotRetentionPeriod,
      'region': ?region,
      'snapshotIdentifier': snapshotIdentifier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      manualSnapshotRetentionPeriod: pulumi.decodeOptionalInput(
        map['manualSnapshotRetentionPeriod'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotIdentifier: pulumi.decodeInput(
        map['snapshotIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
