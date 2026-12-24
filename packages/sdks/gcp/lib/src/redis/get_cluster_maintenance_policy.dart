// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_maintenance_policy_weekly_maintenance_window.dart';

class const GetClusterMaintenancePolicy({
  /// Output only. The time when the policy was created.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond
  /// resolution and up to nine fractional digits.
  required final pulumi.Input<String> createTime,

  /// Output only. The time when the policy was last updated.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond
  /// resolution and up to nine fractional digits.
  required final pulumi.Input<String> updateTime,

  /// Optional. Maintenance window that is applied to resources covered by this policy.
  /// Minimum 1. For the current version, the maximum number
  /// of weeklyWindow is expected to be one.
  required final pulumi.Input<
    List<GetClusterMaintenancePolicyWeeklyMaintenanceWindow>
  >
  weeklyMaintenanceWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'updateTime': updateTime,
      'weeklyMaintenanceWindows':
          pulumi.Input.mapInputValue<
            List<GetClusterMaintenancePolicyWeeklyMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            weeklyMaintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenancePolicyWeeklyMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
      weeklyMaintenanceWindows: pulumi.decodeInput(
        map['weeklyMaintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenancePolicyWeeklyMaintenanceWindow.fromMap,
        ),
      ),
    );
  }
}
