// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_maintenance_window_container_v1beta1.dart';
import 'recurring_time_window_container_v1beta1.dart';

/// MaintenanceWindow defines the maintenance window to be used for the cluster.
class const MaintenanceWindowContainerV1beta1({
  /// DailyMaintenanceWindow specifies a daily maintenance operation window.
  final pulumi.Input<DailyMaintenanceWindowContainerV1beta1?>?
  dailyMaintenanceWindow,

  /// Exceptions to maintenance window. Non-emergency maintenance should not occur in these windows.
  final pulumi.Input<Map<String, String>?>? maintenanceExclusions,

  /// RecurringWindow specifies some number of recurring time periods for maintenance to occur. The time windows may be overlapping. If no maintenance windows are set, maintenance can occur at any time.
  final pulumi.Input<RecurringTimeWindowContainerV1beta1?>? recurringWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyMaintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            DailyMaintenanceWindowContainerV1beta1,
            Map<String, dynamic>
          >(dailyMaintenanceWindow, (value) => value.toMap()),
      'maintenanceExclusions': ?maintenanceExclusions,
      'recurringWindow':
          ?pulumi.Input.mapOptionalInputValue<
            RecurringTimeWindowContainerV1beta1,
            Map<String, dynamic>
          >(recurringWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyMaintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['dailyMaintenanceWindow'],
        DailyMaintenanceWindowContainerV1beta1.fromMap,
      ),
      maintenanceExclusions: pulumi.decodeOptionalInput(
        map['maintenanceExclusions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      recurringWindow: pulumi.decodeOptionalObjectInput(
        map['recurringWindow'],
        RecurringTimeWindowContainerV1beta1.fromMap,
      ),
    );
  }
}
