// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CachePatchSchedule({
  /// the Weekday name - possible values include `Monday`, `Tuesday`, `Wednesday` etc.
  required final pulumi.Input<String> dayOfWeek,

  /// The ISO 8601 timespan which specifies the amount of time the Redis Cache can be updated. Defaults to `PT5H`.
  final pulumi.Input<String?>? maintenanceWindow,

  /// the Start Hour for maintenance in UTC - possible values range from `0 - 23`.
  ///
  /// &gt; **Note:** The Patch Window lasts for `5` hours from the `startHourUtc`.
  final pulumi.Input<int?>? startHourUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'maintenanceWindow': ?maintenanceWindow,
      'startHourUtc': ?startHourUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeOptionalInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      startHourUtc: pulumi.decodeOptionalInput(
        map['startHourUtc'],
        pulumi.decodeInt,
      ),
    );
  }
}
