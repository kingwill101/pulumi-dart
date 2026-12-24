// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_snapshot_copy_snapshot_copy_args_doc}
/// The set of arguments for SnapshotCopy.
/// {@endtemplate}
/// {@macro pulumi_redshift_snapshot_copy_snapshot_copy_args_doc}
class const SnapshotCopyArgs({
  /// Identifier of the source cluster.
  required final pulumi.Input<String> clusterIdentifier,

  /// AWS Region to copy snapshots to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> destinationRegion,

  /// Number of days to retain newly copied snapshots in the destination AWS Region after they are copied from the source AWS Region. If the value is `-1`, the manual snapshot is retained indefinitely.
  final pulumi.Input<int?>? manualSnapshotRetentionPeriod,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Number of days to retain automated snapshots in the destination region after they are copied from the source region.
  final pulumi.Input<int?>? retentionPeriod,

  /// Name of the snapshot copy grant to use when snapshots of an AWS KMS-encrypted cluster are copied to the destination region.
  final pulumi.Input<String?>? snapshotCopyGrantName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIdentifier': clusterIdentifier,
      'destinationRegion': destinationRegion,
      'manualSnapshotRetentionPeriod': ?manualSnapshotRetentionPeriod,
      'region': ?region,
      'retentionPeriod': ?retentionPeriod,
      'snapshotCopyGrantName': ?snapshotCopyGrantName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      destinationRegion: pulumi.decodeInput(
        map['destinationRegion'],
        pulumi.decodeString,
      ),
      manualSnapshotRetentionPeriod: pulumi.decodeOptionalInput(
        map['manualSnapshotRetentionPeriod'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
      snapshotCopyGrantName: pulumi.decodeOptionalInput(
        map['snapshotCopyGrantName'],
        pulumi.decodeString,
      ),
    );
  }
}
