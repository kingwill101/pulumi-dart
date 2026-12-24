// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration for scheduled snapshot creation mechanism.
class const ScheduledSnapshotsConfigResponseComposerV1beta1({
  /// Optional. Whether scheduled snapshots creation is enabled.
  required final pulumi.Input<bool> enabled,

  /// Optional. The cron expression representing the time when snapshots creation mechanism runs. This field is subject to additional validation around frequency of execution.
  required final pulumi.Input<String> snapshotCreationSchedule,

  /// Optional. The Cloud Storage location for storing automatically created snapshots.
  required final pulumi.Input<String> snapshotLocation,

  /// Optional. Time zone that sets the context to interpret snapshot_creation_schedule.
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'snapshotCreationSchedule': snapshotCreationSchedule,
      'snapshotLocation': snapshotLocation,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      snapshotCreationSchedule: pulumi.decodeInput(
        map['snapshotCreationSchedule'],
        pulumi.decodeString,
      ),
      snapshotLocation: pulumi.decodeInput(
        map['snapshotLocation'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
