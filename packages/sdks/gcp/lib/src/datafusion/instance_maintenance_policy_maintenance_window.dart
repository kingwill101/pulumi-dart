// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_maintenance_policy_maintenance_window_recurring_time_window.dart';

class const InstanceMaintenancePolicyMaintenanceWindow({
  /// The recurring time window of the maintenance window.
  /// Structure is documented below.
  required final pulumi.Input<
    InstanceMaintenancePolicyMaintenanceWindowRecurringTimeWindow
  >
  recurringTimeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurringTimeWindow':
          pulumi.Input.mapInputValue<
            InstanceMaintenancePolicyMaintenanceWindowRecurringTimeWindow,
            Map<String, dynamic>
          >(recurringTimeWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurringTimeWindow: pulumi.decodeObjectInput(
        map['recurringTimeWindow'],
        InstanceMaintenancePolicyMaintenanceWindowRecurringTimeWindow.fromMap,
      ),
    );
  }
}
