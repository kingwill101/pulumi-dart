// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_maintenance_policy_weekly_maintenance_window.dart';

class const ClusterMaintenancePolicy({
  /// (Output)
  /// Output only. The time when the policy was created.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond
  /// resolution and up to nine fractional digits.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// Output only. The time when the policy was last updated.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond
  /// resolution and up to nine fractional digits.
  final pulumi.Input<String?>? updateTime,

  /// Optional. Maintenance window that is applied to resources covered by this policy.
  /// Minimum 1. For the current version, the maximum number
  /// of weeklyWindow is expected to be one.
  /// Structure is documented below.
  final pulumi.Input<List<ClusterMaintenancePolicyWeeklyMaintenanceWindow>?>?
  weeklyMaintenanceWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'updateTime': ?updateTime,
      'weeklyMaintenanceWindows':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterMaintenancePolicyWeeklyMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            weeklyMaintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMaintenancePolicyWeeklyMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      weeklyMaintenanceWindows: pulumi.decodeOptionalInput(
        map['weeklyMaintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterMaintenancePolicyWeeklyMaintenanceWindow.fromMap,
        ),
      ),
    );
  }
}
