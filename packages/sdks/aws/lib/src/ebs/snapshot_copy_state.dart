// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SnapshotCopy resources.
class const SnapshotCopyState({
  /// ARN of the EBS Snapshot.
  final pulumi.Input<String?>? arn,

  /// Specifies a completion duration to initiate a time-based snapshot copy. Time-based snapshot copy operations complete within the specified duration.  Value must be between 15 and 2880 minutes, in 15 minute increments only.
  final pulumi.Input<int?>? completionDurationMinutes,

  /// The data encryption key identifier for the snapshot.
  final pulumi.Input<String?>? dataEncryptionKeyId,

  /// A description of what the snapshot is.
  final pulumi.Input<String?>? description,

  /// Whether the snapshot is encrypted.
  final pulumi.Input<bool?>? encrypted,

  /// The ARN for the KMS encryption key.
  final pulumi.Input<String?>? kmsKeyId,
  final pulumi.Input<String?>? outpostArn,

  /// Value from an Amazon-maintained list (`amazon`, `aws-marketplace`, `microsoft`) of snapshot owners.
  final pulumi.Input<String?>? ownerAlias,

  /// The AWS account ID of the snapshot owner.
  final pulumi.Input<String?>? ownerId,

  /// Indicates whether to permanently restore an archived snapshot.
  final pulumi.Input<bool?>? permanentRestore,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The region of the source snapshot.
  final pulumi.Input<String?>? sourceRegion,

  /// The ARN for the snapshot to be copied.
  final pulumi.Input<String?>? sourceSnapshotId,

  /// The name of the storage tier. Valid values are `archive` and `standard`. Default value is `standard`.
  final pulumi.Input<String?>? storageTier,

  /// A map of tags for the snapshot.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Specifies the number of days for which to temporarily restore an archived snapshot. Required for temporary restores only. The snapshot will be automatically re-archived after this period.
  final pulumi.Input<int?>? temporaryRestoreDays,
  final pulumi.Input<String?>? volumeId,

  /// The size of the drive in GiBs.
  final pulumi.Input<int?>? volumeSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'completionDurationMinutes': ?completionDurationMinutes,
      'dataEncryptionKeyId': ?dataEncryptionKeyId,
      'description': ?description,
      'encrypted': ?encrypted,
      'kmsKeyId': ?kmsKeyId,
      'outpostArn': ?outpostArn,
      'ownerAlias': ?ownerAlias,
      'ownerId': ?ownerId,
      'permanentRestore': ?permanentRestore,
      'region': ?region,
      'sourceRegion': ?sourceRegion,
      'sourceSnapshotId': ?sourceSnapshotId,
      'storageTier': ?storageTier,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'temporaryRestoreDays': ?temporaryRestoreDays,
      'volumeId': ?volumeId,
      'volumeSize': ?volumeSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      completionDurationMinutes: pulumi.decodeOptionalInput(
        map['completionDurationMinutes'],
        pulumi.decodeInt,
      ),
      dataEncryptionKeyId: pulumi.decodeOptionalInput(
        map['dataEncryptionKeyId'],
        pulumi.decodeString,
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
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      ownerAlias: pulumi.decodeOptionalInput(
        map['ownerAlias'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      permanentRestore: pulumi.decodeOptionalInput(
        map['permanentRestore'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceRegion: pulumi.decodeOptionalInput(
        map['sourceRegion'],
        pulumi.decodeString,
      ),
      sourceSnapshotId: pulumi.decodeOptionalInput(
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      temporaryRestoreDays: pulumi.decodeOptionalInput(
        map['temporaryRestoreDays'],
        pulumi.decodeInt,
      ),
      volumeId: pulumi.decodeOptionalInput(
        map['volumeId'],
        pulumi.decodeString,
      ),
      volumeSize: pulumi.decodeOptionalInput(
        map['volumeSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
