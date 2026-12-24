// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_day_of_week_type.dart';

/// Start time of a 30-minute weekly maintenance window.
class const AmlFilesystemMaintenanceWindow({
  /// Day of the week on which the maintenance window will occur.
  final pulumi.Input<MaintenanceDayOfWeekType?>? dayOfWeek,

  /// The time of day (in UTC) to start the maintenance window.
  final pulumi.Input<String?>? timeOfDayUTC,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek':
          ?pulumi.Input.mapOptionalInputValue<MaintenanceDayOfWeekType, String>(
            dayOfWeek,
            (value) => value.wireValue,
          ),
      'timeOfDayUTC': ?timeOfDayUTC,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumOptionalInput(
        map['dayOfWeek'],
        MaintenanceDayOfWeekType.fromValue,
      ),
      timeOfDayUTC: pulumi.decodeOptionalInput(
        map['timeOfDayUTC'],
        pulumi.decodeString,
      ),
    );
  }
}
