// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SnapshotPolicyWeeklySchedule({
  /// List of the week days using English names when the snapshots will be created.
  required final pulumi.Input<List<String>> daysOfWeeks,

  /// Hour of the day that the snapshots will be created, valid range is from 0 to 23.
  required final pulumi.Input<int> hour,

  /// Minute of the hour that the snapshots will be created, valid range is from 0 to 59.
  required final pulumi.Input<int> minute,

  /// How many hourly snapshots to keep, valid range is from 0 to 255.
  required final pulumi.Input<int> snapshotsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeeks': daysOfWeeks,
      'hour': hour,
      'minute': minute,
      'snapshotsToKeep': snapshotsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeeks: pulumi.decodeInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hour: pulumi.decodeInput(map['hour'], pulumi.decodeInt),
      minute: pulumi.decodeInput(map['minute'], pulumi.decodeInt),
      snapshotsToKeep: pulumi.decodeInput(
        map['snapshotsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
