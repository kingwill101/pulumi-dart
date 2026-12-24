// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ebs_snapshot_snapshot_args_doc}
/// The set of arguments for Snapshot.
/// {@endtemplate}
/// {@macro pulumi_ebs_snapshot_snapshot_args_doc}
class const SnapshotArgs({
  /// A description of what the snapshot is.
  final pulumi.Input<String?>? description,

  /// ARN of the Outpost on which to create a local snapshot.
  final pulumi.Input<String?>? outpostArn,

  /// Indicates whether to permanently restore an archived snapshot.
  final pulumi.Input<bool?>? permanentRestore,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the storage tier. Valid values are `archive` and `standard`. Default value is `standard`.
  final pulumi.Input<String?>? storageTier,

  /// A map of tags to assign to the snapshot. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the number of days for which to temporarily restore an archived snapshot. Required for temporary restores only. The snapshot will be automatically re-archived after this period.
  final pulumi.Input<int?>? temporaryRestoreDays,

  /// The Volume ID of which to make a snapshot.
  required final pulumi.Input<String> volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'outpostArn': ?outpostArn,
      'permanentRestore': ?permanentRestore,
      'region': ?region,
      'storageTier': ?storageTier,
      'tags': ?tags,
      'temporaryRestoreDays': ?temporaryRestoreDays,
      'volumeId': volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      permanentRestore: pulumi.decodeOptionalInput(
        map['permanentRestore'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeString),
    );
  }
}
