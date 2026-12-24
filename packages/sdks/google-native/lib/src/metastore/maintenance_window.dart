// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_day_of_week.dart';

/// Maintenance window. This specifies when Dataproc Metastore may perform system maintenance operation to the service.
class const MaintenanceWindow({
  /// The day of week, when the window starts.
  final pulumi.Input<MaintenanceWindowDayOfWeek?>? dayOfWeek,

  /// The hour of day (0-23) when the window starts.
  final pulumi.Input<int?>? hourOfDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindowDayOfWeek,
            String
          >(dayOfWeek, (value) => value.wireValue),
      'hourOfDay': ?hourOfDay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumOptionalInput(
        map['dayOfWeek'],
        MaintenanceWindowDayOfWeek.fromValue,
      ),
      hourOfDay: pulumi.decodeOptionalInput(map['hourOfDay'], pulumi.decodeInt),
    );
  }
}
