// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy for retention of scheduled snapshots.
class const ResourcePolicySnapshotSchedulePolicyRetentionPolicyResponse({
  /// Maximum age of the snapshot that is allowed to be kept.
  required final pulumi.Input<int> maxRetentionDays,
  required final pulumi.Input<String> onPolicySwitch,

  /// Specifies the behavior to apply to scheduled snapshots when the source disk is deleted.
  required final pulumi.Input<String> onSourceDiskDelete,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxRetentionDays': maxRetentionDays,
      'onPolicySwitch': onPolicySwitch,
      'onSourceDiskDelete': onSourceDiskDelete,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRetentionDays: pulumi.decodeInput(
        map['maxRetentionDays'],
        pulumi.decodeInt,
      ),
      onPolicySwitch: pulumi.decodeInput(
        map['onPolicySwitch'],
        pulumi.decodeString,
      ),
      onSourceDiskDelete: pulumi.decodeInput(
        map['onSourceDiskDelete'],
        pulumi.decodeString,
      ),
    );
  }
}
