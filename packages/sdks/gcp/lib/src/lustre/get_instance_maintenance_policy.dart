// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_maintenance_policy_maintenance_exclusion_window.dart';
import 'get_instance_maintenance_policy_weekly_maintenance_window.dart';

class const GetInstanceMaintenancePolicy({
  /// The exclusion windows for the instance. Currently limited to 1 window.
  required final pulumi.Input<
    List<GetInstanceMaintenancePolicyMaintenanceExclusionWindow>
  >
  maintenanceExclusionWindows,

  /// The weekly maintenance windows for the instance. Currently limited to 1
  /// window.
  required final pulumi.Input<
    List<GetInstanceMaintenancePolicyWeeklyMaintenanceWindow>
  >
  weeklyMaintenanceWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceExclusionWindows':
          pulumi.Input.mapInputValue<
            List<GetInstanceMaintenancePolicyMaintenanceExclusionWindow>,
            List<Map<String, dynamic>>
          >(
            maintenanceExclusionWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceMaintenancePolicyMaintenanceExclusionWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weeklyMaintenanceWindows':
          pulumi.Input.mapInputValue<
            List<GetInstanceMaintenancePolicyWeeklyMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            weeklyMaintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceMaintenancePolicyWeeklyMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceExclusionWindows: pulumi.decodeInput(
        map['maintenanceExclusionWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMaintenancePolicyMaintenanceExclusionWindow.fromMap,
        ),
      ),
      weeklyMaintenanceWindows: pulumi.decodeInput(
        map['weeklyMaintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMaintenancePolicyWeeklyMaintenanceWindow.fromMap,
        ),
      ),
    );
  }
}
