// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_snapshot_copy_timeouts.dart';

/// {@template pulumi_rds_cluster_snapshot_copy_cluster_snapshot_copy_args_doc}
/// The set of arguments for ClusterSnapshotCopy.
/// {@endtemplate}
/// {@macro pulumi_rds_cluster_snapshot_copy_cluster_snapshot_copy_args_doc}
class const ClusterSnapshotCopyArgs({
  /// Whether to copy existing tags. Defaults to `false`.
  final pulumi.Input<bool?>? copyTags,

  /// Destination region to place the snapshot copy.
  final pulumi.Input<String?>? destinationRegion,

  /// KMS key ID.
  final pulumi.Input<String?>? kmsKeyId,

  /// URL that contains a Signature Version 4 signed request.
  final pulumi.Input<String?>? presignedUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS Account IDs to share the snapshot with. Use `all` to make the snapshot public.
  final pulumi.Input<List<String>?>? sharedAccounts,

  /// Identifier of the source snapshot.
  required final pulumi.Input<String> sourceDbClusterSnapshotIdentifier,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier for the snapshot.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> targetDbClusterSnapshotIdentifier,
  final pulumi.Input<ClusterSnapshotCopyTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyTags': ?copyTags,
      'destinationRegion': ?destinationRegion,
      'kmsKeyId': ?kmsKeyId,
      'presignedUrl': ?presignedUrl,
      'region': ?region,
      'sharedAccounts': ?sharedAccounts,
      'sourceDbClusterSnapshotIdentifier': sourceDbClusterSnapshotIdentifier,
      'tags': ?tags,
      'targetDbClusterSnapshotIdentifier': targetDbClusterSnapshotIdentifier,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterSnapshotCopyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyTags: pulumi.decodeOptionalInput(map['copyTags'], pulumi.decodeBool),
      destinationRegion: pulumi.decodeOptionalInput(
        map['destinationRegion'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      presignedUrl: pulumi.decodeOptionalInput(
        map['presignedUrl'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharedAccounts: pulumi.decodeOptionalInput(
        map['sharedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceDbClusterSnapshotIdentifier: pulumi.decodeInput(
        map['sourceDbClusterSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDbClusterSnapshotIdentifier: pulumi.decodeInput(
        map['targetDbClusterSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ClusterSnapshotCopyTimeouts.fromMap,
      ),
    );
  }
}
