// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceSettingMaintenanceWindow({
  /// Day of week (1-7), starting on Monday
  required final pulumi.Input<int> day,

  /// Hour of day (0-23), ignored if day not set
  required final pulumi.Input<int> hour,

  /// Receive updates after one week (canary) or after two weeks (stable) or after five weeks (week5) of notification.
  required final pulumi.Input<String> updateTrack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'hour': hour,
      'updateTrack': updateTrack,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeInt),
      hour: pulumi.decodeInput(map['hour'], pulumi.decodeInt),
      updateTrack: pulumi.decodeInput(map['updateTrack'], pulumi.decodeString),
    );
  }
}
