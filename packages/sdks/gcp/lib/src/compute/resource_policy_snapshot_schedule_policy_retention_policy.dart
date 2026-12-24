// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourcePolicySnapshotSchedulePolicyRetentionPolicy({
  /// Maximum age of the snapshot that is allowed to be kept.
  required final pulumi.Input<int> maxRetentionDays,

  /// Specifies the behavior to apply to scheduled snapshots when
  /// the source disk is deleted.
  /// Default value is `KEEP_AUTO_SNAPSHOTS`.
  /// Possible values are: `KEEP_AUTO_SNAPSHOTS`, `APPLY_RETENTION_POLICY`.
  final pulumi.Input<String?>? onSourceDiskDelete,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxRetentionDays': maxRetentionDays,
      'onSourceDiskDelete': ?onSourceDiskDelete,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRetentionDays: pulumi.decodeInput(
        map['maxRetentionDays'],
        pulumi.decodeInt,
      ),
      onSourceDiskDelete: pulumi.decodeOptionalInput(
        map['onSourceDiskDelete'],
        pulumi.decodeString,
      ),
    );
  }
}
