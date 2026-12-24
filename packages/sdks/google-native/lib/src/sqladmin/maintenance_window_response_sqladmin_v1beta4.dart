// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Maintenance window. This specifies when a Cloud SQL instance is restarted for system maintenance purposes.
class const MaintenanceWindowResponseSqladminV1beta4({
  /// day of week (1-7), starting on Monday.
  required final pulumi.Input<int> day,

  /// hour of day - 0 to 23.
  required final pulumi.Input<int> hour,

  /// This is always `sql#maintenanceWindow`.
  required final pulumi.Input<String> kind,

  /// Maintenance timing setting: `canary` (Earlier) or `stable` (Later). [Learn more](https://cloud.google.com/sql/docs/mysql/instance-settings#maintenance-timing-2ndgen).
  required final pulumi.Input<String> updateTrack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'hour': hour,
      'kind': kind,
      'updateTrack': updateTrack,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeInt),
      hour: pulumi.decodeInput(map['hour'], pulumi.decodeInt),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      updateTrack: pulumi.decodeInput(map['updateTrack'], pulumi.decodeString),
    );
  }
}
