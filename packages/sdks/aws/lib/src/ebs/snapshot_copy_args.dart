// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ebs_snapshot_copy_snapshot_copy_args_doc}
/// The set of arguments for SnapshotCopy.
/// {@endtemplate}
/// {@macro pulumi_ebs_snapshot_copy_snapshot_copy_args_doc}
class const SnapshotCopyArgs({
  /// Specifies a completion duration to initiate a time-based snapshot copy. Time-based snapshot copy operations complete within the specified duration.  Value must be between 15 and 2880 minutes, in 15 minute increments only.
  final pulumi.Input<int?>? completionDurationMinutes,

  /// A description of what the snapshot is.
  final pulumi.Input<String?>? description,

  /// Whether the snapshot is encrypted.
  final pulumi.Input<bool?>? encrypted,

  /// The ARN for the KMS encryption key.
  final pulumi.Input<String?>? kmsKeyId,

  /// Indicates whether to permanently restore an archived snapshot.
  final pulumi.Input<bool?>? permanentRestore,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The region of the source snapshot.
  required final pulumi.Input<String> sourceRegion,

  /// The ARN for the snapshot to be copied.
  required final pulumi.Input<String> sourceSnapshotId,

  /// The name of the storage tier. Valid values are `archive` and `standard`. Default value is `standard`.
  final pulumi.Input<String?>? storageTier,

  /// A map of tags for the snapshot.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the number of days for which to temporarily restore an archived snapshot. Required for temporary restores only. The snapshot will be automatically re-archived after this period.
  final pulumi.Input<int?>? temporaryRestoreDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionDurationMinutes': ?completionDurationMinutes,
      'description': ?description,
      'encrypted': ?encrypted,
      'kmsKeyId': ?kmsKeyId,
      'permanentRestore': ?permanentRestore,
      'region': ?region,
      'sourceRegion': sourceRegion,
      'sourceSnapshotId': sourceSnapshotId,
      'storageTier': ?storageTier,
      'tags': ?tags,
      'temporaryRestoreDays': ?temporaryRestoreDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionDurationMinutes: pulumi.decodeOptionalInput(
        map['completionDurationMinutes'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      permanentRestore: pulumi.decodeOptionalInput(
        map['permanentRestore'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceRegion: pulumi.decodeInput(
        map['sourceRegion'],
        pulumi.decodeString,
      ),
      sourceSnapshotId: pulumi.decodeInput(
        map['sourceSnapshotId'],
        pulumi.decodeString,
      ),
      storageTier: pulumi.decodeOptionalInput(
        map['storageTier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      temporaryRestoreDays: pulumi.decodeOptionalInput(
        map['temporaryRestoreDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
