// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_day_of_week_metastore_v1beta.dart';

/// Maintenance window. This specifies when Dataproc Metastore may perform system maintenance operation to the service.
class const MaintenanceWindowMetastoreV1beta({
  /// The day of week, when the window starts.
  final pulumi.Input<MaintenanceWindowDayOfWeekMetastoreV1beta?>? dayOfWeek,

  /// The hour of day (0-23) when the window starts.
  final pulumi.Input<int?>? hourOfDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindowDayOfWeekMetastoreV1beta,
            String
          >(dayOfWeek, (value) => value.wireValue),
      'hourOfDay': ?hourOfDay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumOptionalInput(
        map['dayOfWeek'],
        MaintenanceWindowDayOfWeekMetastoreV1beta.fromValue,
      ),
      hourOfDay: pulumi.decodeOptionalInput(map['hourOfDay'], pulumi.decodeInt),
    );
  }
}
