// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCachePatchSchedule({
  /// the Weekday name for the patch item
  required final pulumi.Input<String> dayOfWeek,

  /// The ISO 8601 timespan which specifies the amount of time the Redis Cache can be updated.
  required final pulumi.Input<String> maintenanceWindow,

  /// The Start Hour for maintenance in UTC
  required final pulumi.Input<int> startHourUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'maintenanceWindow': maintenanceWindow,
      'startHourUtc': startHourUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      startHourUtc: pulumi.decodeInput(map['startHourUtc'], pulumi.decodeInt),
    );
  }
}
