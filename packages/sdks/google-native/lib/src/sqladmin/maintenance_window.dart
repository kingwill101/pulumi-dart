// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_update_track.dart';

/// Maintenance window. This specifies when a Cloud SQL instance is restarted for system maintenance purposes.
class const MaintenanceWindow({
  /// day of week (1-7), starting on Monday.
  final pulumi.Input<int?>? day,

  /// hour of day - 0 to 23.
  final pulumi.Input<int?>? hour,

  /// This is always `sql#maintenanceWindow`.
  final pulumi.Input<String?>? kind,

  /// Maintenance timing setting: `canary` (Earlier) or `stable` (Later). [Learn more](https://cloud.google.com/sql/docs/mysql/instance-settings#maintenance-timing-2ndgen).
  final pulumi.Input<MaintenanceWindowUpdateTrack?>? updateTrack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': ?day,
      'hour': ?hour,
      'kind': ?kind,
      'updateTrack':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindowUpdateTrack,
            String
          >(updateTrack, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeOptionalInput(map['day'], pulumi.decodeInt),
      hour: pulumi.decodeOptionalInput(map['hour'], pulumi.decodeInt),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      updateTrack: pulumi.decodeEnumOptionalInput(
        map['updateTrack'],
        MaintenanceWindowUpdateTrack.fromValue,
      ),
    );
  }
}
