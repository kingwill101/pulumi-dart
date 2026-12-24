// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeSnapshotPolicyMonthlySchedule({
  /// Set the day or days of the month to make a snapshot (1-31). Accepts a comma separated number of days. Defaults to '1'.
  final pulumi.Input<String?>? daysOfMonth,

  /// Set the hour to create the snapshot (0-23), defaults to midnight (0).
  final pulumi.Input<int?>? hour,

  /// Set the minute of the hour to create the snapshot (0-59), defaults to the top of the hour (0).
  final pulumi.Input<int?>? minute,

  /// The maximum number of snapshots to keep for the monthly schedule
  required final pulumi.Input<int> snapshotsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfMonth': ?daysOfMonth,
      'hour': ?hour,
      'minute': ?minute,
      'snapshotsToKeep': snapshotsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfMonth: pulumi.decodeOptionalInput(
        map['daysOfMonth'],
        pulumi.decodeString,
      ),
      hour: pulumi.decodeOptionalInput(map['hour'], pulumi.decodeInt),
      minute: pulumi.decodeOptionalInput(map['minute'], pulumi.decodeInt),
      snapshotsToKeep: pulumi.decodeInput(
        map['snapshotsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
