// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StorageBoxSnapshotPlan({
  /// Day of the month when the Snapshot Plan is executed. Null means every day.
  final pulumi.Input<int?>? dayOfMonth,

  /// Day of the week when the Snapshot Plan is executed. Starts at 0 for Sunday til 6 for Saturday. Note that this differs from the API, which uses 1 (Monday) through 7 (Sunday). Null means every day.
  final pulumi.Input<int?>? dayOfWeek,

  /// Hour when the Snapshot Plan is executed (UTC).
  required final pulumi.Input<int> hour,

  /// Maximum amount of Snapshots that will be created by this Snapshot Plan. Older Snapshots will be deleted.
  required final pulumi.Input<int> maxSnapshots,

  /// Minute when the Snapshot Plan is executed (UTC).
  required final pulumi.Input<int> minute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfMonth': ?dayOfMonth,
      'dayOfWeek': ?dayOfWeek,
      'hour': hour,
      'maxSnapshots': maxSnapshots,
      'minute': minute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfMonth: pulumi.decodeOptionalInput(
        map['dayOfMonth'],
        pulumi.decodeInt,
      ),
      dayOfWeek: pulumi.decodeOptionalInput(map['dayOfWeek'], pulumi.decodeInt),
      hour: pulumi.decodeInput(map['hour'], pulumi.decodeInt),
      maxSnapshots: pulumi.decodeInput(map['maxSnapshots'], pulumi.decodeInt),
      minute: pulumi.decodeInput(map['minute'], pulumi.decodeInt),
    );
  }
}
