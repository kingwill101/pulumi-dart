// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterSnapshot resources.
class const ClusterSnapshotState({
  /// ARN of the snapshot.
  final pulumi.Input<String?>? arn,

  /// The cluster identifier for which you want a snapshot.
  final pulumi.Input<String?>? clusterIdentifier,

  /// KMS key ID of the encryption key that was used to encrypt data in the cluster from which the snapshot was taken.
  final pulumi.Input<String?>? kmsKeyId,

  /// The number of days that a manual snapshot is retained. If the value is `-1`, the manual snapshot is retained indefinitely. Valid values are -1 and between `1` and `3653`.
  final pulumi.Input<int?>? manualSnapshotRetentionPeriod,

  /// For manual snapshots, the Amazon Web Services account used to create or copy the snapshot. For automatic snapshots, the owner of the cluster. The owner can perform all snapshot actions, such as sharing a manual snapshot.
  final pulumi.Input<String?>? ownerAccount,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A unique identifier for the snapshot that you are requesting. This identifier must be unique for all snapshots within the Amazon Web Services account.
  final pulumi.Input<String?>? snapshotIdentifier,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterIdentifier': ?clusterIdentifier,
      'kmsKeyId': ?kmsKeyId,
      'manualSnapshotRetentionPeriod': ?manualSnapshotRetentionPeriod,
      'ownerAccount': ?ownerAccount,
      'region': ?region,
      'snapshotIdentifier': ?snapshotIdentifier,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      manualSnapshotRetentionPeriod: pulumi.decodeOptionalInput(
        map['manualSnapshotRetentionPeriod'],
        pulumi.decodeInt,
      ),
      ownerAccount: pulumi.decodeOptionalInput(
        map['ownerAccount'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotIdentifier: pulumi.decodeOptionalInput(
        map['snapshotIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
