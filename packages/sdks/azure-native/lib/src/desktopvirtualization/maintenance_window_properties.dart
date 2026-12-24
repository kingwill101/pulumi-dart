// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_of_week.dart';

/// Maintenance window starting hour and day of week.
class const MaintenanceWindowProperties({
  /// Day of the week.
  final pulumi.Input<DayOfWeek?>? dayOfWeek,

  /// The update start hour of the day. (0 - 23)
  final pulumi.Input<int?>? hour,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': ?pulumi.Input.mapOptionalInputValue<DayOfWeek, String>(
        dayOfWeek,
        (value) => value.wireValue,
      ),
      'hour': ?hour,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumOptionalInput(
        map['dayOfWeek'],
        DayOfWeek.fromValue,
      ),
      hour: pulumi.decodeOptionalInput(map['hour'], pulumi.decodeInt),
    );
  }
}
