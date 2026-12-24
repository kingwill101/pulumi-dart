// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_maintenance_window_response_container_v1beta1.dart';
import 'recurring_time_window_response_container_v1beta1.dart';

/// MaintenanceWindow defines the maintenance window to be used for the cluster.
class const MaintenanceWindowResponseContainerV1beta1({
  /// DailyMaintenanceWindow specifies a daily maintenance operation window.
  required final pulumi.Input<DailyMaintenanceWindowResponseContainerV1beta1>
  dailyMaintenanceWindow,

  /// Exceptions to maintenance window. Non-emergency maintenance should not occur in these windows.
  required final pulumi.Input<Map<String, String>> maintenanceExclusions,

  /// RecurringWindow specifies some number of recurring time periods for maintenance to occur. The time windows may be overlapping. If no maintenance windows are set, maintenance can occur at any time.
  required final pulumi.Input<RecurringTimeWindowResponseContainerV1beta1>
  recurringWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyMaintenanceWindow':
          pulumi.Input.mapInputValue<
            DailyMaintenanceWindowResponseContainerV1beta1,
            Map<String, dynamic>
          >(dailyMaintenanceWindow, (value) => value.toMap()),
      'maintenanceExclusions': maintenanceExclusions,
      'recurringWindow':
          pulumi.Input.mapInputValue<
            RecurringTimeWindowResponseContainerV1beta1,
            Map<String, dynamic>
          >(recurringWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyMaintenanceWindow: pulumi.decodeObjectInput(
        map['dailyMaintenanceWindow'],
        DailyMaintenanceWindowResponseContainerV1beta1.fromMap,
      ),
      maintenanceExclusions: pulumi.decodeInput(
        map['maintenanceExclusions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      recurringWindow: pulumi.decodeObjectInput(
        map['recurringWindow'],
        RecurringTimeWindowResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
