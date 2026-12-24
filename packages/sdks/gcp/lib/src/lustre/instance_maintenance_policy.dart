// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_maintenance_policy_maintenance_exclusion_window.dart';
import 'instance_maintenance_policy_weekly_maintenance_windows.dart';

class const InstanceMaintenancePolicy({
  /// The exclusion windows for the instance. Currently limited to 1 window.
  /// Structure is documented below.
  final pulumi.Input<InstanceMaintenancePolicyMaintenanceExclusionWindow?>?
  maintenanceExclusionWindow,

  /// The weekly maintenance windows for the instance. Currently limited to 1
  /// window.
  /// Structure is documented below.
  required final pulumi.Input<InstanceMaintenancePolicyWeeklyMaintenanceWindows>
  weeklyMaintenanceWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceExclusionWindow':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenancePolicyMaintenanceExclusionWindow,
            Map<String, dynamic>
          >(maintenanceExclusionWindow, (value) => value.toMap()),
      'weeklyMaintenanceWindows':
          pulumi.Input.mapInputValue<
            InstanceMaintenancePolicyWeeklyMaintenanceWindows,
            Map<String, dynamic>
          >(weeklyMaintenanceWindows, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceExclusionWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceExclusionWindow'],
        InstanceMaintenancePolicyMaintenanceExclusionWindow.fromMap,
      ),
      weeklyMaintenanceWindows: pulumi.decodeObjectInput(
        map['weeklyMaintenanceWindows'],
        InstanceMaintenancePolicyWeeklyMaintenanceWindows.fromMap,
      ),
    );
  }
}
