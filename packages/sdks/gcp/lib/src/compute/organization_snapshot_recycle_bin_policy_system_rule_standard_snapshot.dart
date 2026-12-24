// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationSnapshotRecycleBinPolicySystemRuleStandardSnapshot({
  /// The retention duration for snapshots in the recycle bin after which the
  /// snapshots are automatically deleted from recycle bin.
  final pulumi.Input<int?>? retentionDurationDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'retentionDurationDays': ?retentionDurationDays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionDurationDays: pulumi.decodeOptionalInput(
        map['retentionDurationDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
