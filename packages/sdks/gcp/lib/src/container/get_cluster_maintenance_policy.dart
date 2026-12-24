// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_maintenance_policy_daily_maintenance_window.dart';
import 'get_cluster_maintenance_policy_disruption_budget.dart';
import 'get_cluster_maintenance_policy_maintenance_exclusion.dart';
import 'get_cluster_maintenance_policy_recurring_maintenance_window.dart';
import 'get_cluster_maintenance_policy_recurring_window.dart';

class const GetClusterMaintenancePolicy({
  /// Time window specified for daily maintenance operations. Specify startTime in RFC3339 format "HH:MM”, where HH : [00-23] and MM : [00-59] GMT.
  required final pulumi.Input<
    List<GetClusterMaintenancePolicyDailyMaintenanceWindow>
  >
  dailyMaintenanceWindows,

  /// Cluster disruption intervals for minor version and patch version upgrade
  required final pulumi.Input<List<GetClusterMaintenancePolicyDisruptionBudget>>
  disruptionBudgets,

  /// Exceptions to maintenance window. Non-emergency maintenance should not occur in these windows.
  required final pulumi.Input<
    List<GetClusterMaintenancePolicyMaintenanceExclusion>
  >
  maintenanceExclusions,

  /// Time window for recurring maintenance operations.
  required final pulumi.Input<
    List<GetClusterMaintenancePolicyRecurringMaintenanceWindow>
  >
  recurringMaintenanceWindows,

  /// Time window for recurring maintenance operations.
  required final pulumi.Input<List<GetClusterMaintenancePolicyRecurringWindow>>
  recurringWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyMaintenanceWindows':
          pulumi.Input.mapInputValue<
            List<GetClusterMaintenancePolicyDailyMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            dailyMaintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenancePolicyDailyMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disruptionBudgets':
          pulumi.Input.mapInputValue<
            List<GetClusterMaintenancePolicyDisruptionBudget>,
            List<Map<String, dynamic>>
          >(
            disruptionBudgets,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenancePolicyDisruptionBudget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceExclusions':
          pulumi.Input.mapInputValue<
            List<GetClusterMaintenancePolicyMaintenanceExclusion>,
            List<Map<String, dynamic>>
          >(
            maintenanceExclusions,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenancePolicyMaintenanceExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recurringMaintenanceWindows':
          pulumi.Input.mapInputValue<
            List<GetClusterMaintenancePolicyRecurringMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            recurringMaintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenancePolicyRecurringMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recurringWindows':
          pulumi.Input.mapInputValue<
            List<GetClusterMaintenancePolicyRecurringWindow>,
            List<Map<String, dynamic>>
          >(
            recurringWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenancePolicyRecurringWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyMaintenanceWindows: pulumi.decodeInput(
        map['dailyMaintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenancePolicyDailyMaintenanceWindow.fromMap,
        ),
      ),
      disruptionBudgets: pulumi.decodeInput(
        map['disruptionBudgets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenancePolicyDisruptionBudget.fromMap,
        ),
      ),
      maintenanceExclusions: pulumi.decodeInput(
        map['maintenanceExclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenancePolicyMaintenanceExclusion.fromMap,
        ),
      ),
      recurringMaintenanceWindows: pulumi.decodeInput(
        map['recurringMaintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenancePolicyRecurringMaintenanceWindow.fromMap,
        ),
      ),
      recurringWindows: pulumi.decodeInput(
        map['recurringWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenancePolicyRecurringWindow.fromMap,
        ),
      ),
    );
  }
}
