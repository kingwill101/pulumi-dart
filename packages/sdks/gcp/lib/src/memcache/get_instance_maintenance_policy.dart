// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_maintenance_policy_weekly_maintenance_window.dart';

class const GetInstanceMaintenancePolicy({
  /// Output only. The time when the policy was created.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond
  /// resolution and up to nine fractional digits
  required final pulumi.Input<String> createTime,

  /// Optional. Description of what this policy is for.
  /// Create/Update methods return INVALID_ARGUMENT if the
  /// length is greater than 512.
  required final pulumi.Input<String> description,

  /// Output only. The time when the policy was updated.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond
  /// resolution and up to nine fractional digits.
  required final pulumi.Input<String> updateTime,

  /// Required. Maintenance window that is applied to resources covered by this policy.
  /// Minimum 1. For the current version, the maximum number of weeklyMaintenanceWindows
  /// is expected to be one.
  required final pulumi.Input<
    List<GetInstanceMaintenancePolicyWeeklyMaintenanceWindow>
  >
  weeklyMaintenanceWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'description': description,
      'updateTime': updateTime,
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
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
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
