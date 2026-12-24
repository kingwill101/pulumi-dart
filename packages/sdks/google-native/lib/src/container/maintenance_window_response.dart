// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_maintenance_window_response.dart';
import 'recurring_time_window_response.dart';

/// MaintenanceWindow defines the maintenance window to be used for the cluster.
class const MaintenanceWindowResponse({
  /// DailyMaintenanceWindow specifies a daily maintenance operation window.
  required final pulumi.Input<DailyMaintenanceWindowResponse>
  dailyMaintenanceWindow,

  /// Exceptions to maintenance window. Non-emergency maintenance should not occur in these windows.
  required final pulumi.Input<Map<String, String>> maintenanceExclusions,

  /// RecurringWindow specifies some number of recurring time periods for maintenance to occur. The time windows may be overlapping. If no maintenance windows are set, maintenance can occur at any time.
  required final pulumi.Input<RecurringTimeWindowResponse> recurringWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyMaintenanceWindow':
          pulumi.Input.mapInputValue<
            DailyMaintenanceWindowResponse,
            Map<String, dynamic>
          >(dailyMaintenanceWindow, (value) => value.toMap()),
      'maintenanceExclusions': maintenanceExclusions,
      'recurringWindow':
          pulumi.Input.mapInputValue<
            RecurringTimeWindowResponse,
            Map<String, dynamic>
          >(recurringWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyMaintenanceWindow: pulumi.decodeObjectInput(
        map['dailyMaintenanceWindow'],
        DailyMaintenanceWindowResponse.fromMap,
      ),
      maintenanceExclusions: pulumi.decodeInput(
        map['maintenanceExclusions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      recurringWindow: pulumi.decodeObjectInput(
        map['recurringWindow'],
        RecurringTimeWindowResponse.fromMap,
      ),
    );
  }
}
