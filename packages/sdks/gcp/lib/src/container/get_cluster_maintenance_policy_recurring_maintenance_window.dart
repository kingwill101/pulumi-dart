// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_maintenance_policy_recurring_maintenance_window_delay_until.dart';
import 'get_cluster_maintenance_policy_recurring_maintenance_window_window_start_time.dart';

class const GetClusterMaintenancePolicyRecurringMaintenanceWindow({
  required final pulumi.Input<
    List<GetClusterMaintenancePolicyRecurringMaintenanceWindowDelayUntil>
  >
  delayUntils,
  required final pulumi.Input<String> recurrence,
  required final pulumi.Input<String> windowDuration,
  required final pulumi.Input<
    List<GetClusterMaintenancePolicyRecurringMaintenanceWindowWindowStartTime>
  >
  windowStartTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delayUntils':
          pulumi.Input.mapInputValue<
            List<
              GetClusterMaintenancePolicyRecurringMaintenanceWindowDelayUntil
            >,
            List<Map<String, dynamic>>
          >(
            delayUntils,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenancePolicyRecurringMaintenanceWindowDelayUntil,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recurrence': recurrence,
      'windowDuration': windowDuration,
      'windowStartTimes':
          pulumi.Input.mapInputValue<
            List<
              GetClusterMaintenancePolicyRecurringMaintenanceWindowWindowStartTime
            >,
            List<Map<String, dynamic>>
          >(
            windowStartTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenancePolicyRecurringMaintenanceWindowWindowStartTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delayUntils: pulumi.decodeInput(
        map['delayUntils'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenancePolicyRecurringMaintenanceWindowDelayUntil
              .fromMap,
        ),
      ),
      recurrence: pulumi.decodeInput(map['recurrence'], pulumi.decodeString),
      windowDuration: pulumi.decodeInput(
        map['windowDuration'],
        pulumi.decodeString,
      ),
      windowStartTimes: pulumi.decodeInput(
        map['windowStartTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenancePolicyRecurringMaintenanceWindowWindowStartTime
              .fromMap,
        ),
      ),
    );
  }
}
