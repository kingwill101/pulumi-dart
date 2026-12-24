// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsMaintenanceWindow({
  /// Day of week (`1-7`), starting on Monday
  final pulumi.Input<int?>? day,

  /// Hour of day (`0-23`), ignored if `day` not set
  final pulumi.Input<int?>? hour,

  /// Receive updates after one week (`canary`) or after two weeks (`stable`) or after five weeks (`week5`) of notification.
  final pulumi.Input<String?>? updateTrack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': ?day,
      'hour': ?hour,
      'updateTrack': ?updateTrack,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeOptionalInput(map['day'], pulumi.decodeInt),
      hour: pulumi.decodeOptionalInput(map['hour'], pulumi.decodeInt),
      updateTrack: pulumi.decodeOptionalInput(
        map['updateTrack'],
        pulumi.decodeString,
      ),
    );
  }
}
