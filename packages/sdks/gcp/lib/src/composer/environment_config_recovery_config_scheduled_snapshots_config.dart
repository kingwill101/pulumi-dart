// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentConfigRecoveryConfigScheduledSnapshotsConfig({
  /// When enabled, Cloud Composer periodically saves snapshots of your environment to a Cloud Storage bucket.
  required final pulumi.Input<bool> enabled,

  /// Snapshot schedule, in the unix-cron format.
  final pulumi.Input<String?>? snapshotCreationSchedule,

  /// the URI of a bucket folder where to save the snapshot.
  final pulumi.Input<String?>? snapshotLocation,

  /// A time zone for the schedule. This value is a time offset and does not take into account daylight saving time changes. Valid values are from UTC-12 to UTC+12. Examples: UTC, UTC-01, UTC+03.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'snapshotCreationSchedule': ?snapshotCreationSchedule,
      'snapshotLocation': ?snapshotLocation,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      snapshotCreationSchedule: pulumi.decodeOptionalInput(
        map['snapshotCreationSchedule'],
        pulumi.decodeString,
      ),
      snapshotLocation: pulumi.decodeOptionalInput(
        map['snapshotLocation'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
