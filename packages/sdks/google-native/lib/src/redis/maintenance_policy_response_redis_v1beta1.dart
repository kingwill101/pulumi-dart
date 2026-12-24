// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'weekly_maintenance_window_response_redis_v1beta1.dart';

/// Maintenance policy for an instance.
class const MaintenancePolicyResponseRedisV1beta1({
  /// The time when the policy was created.
  required final pulumi.Input<String> createTime,

  /// Optional. Description of what this policy is for. Create/Update methods return INVALID_ARGUMENT if the length is greater than 512.
  required final pulumi.Input<String> description,

  /// The time when the policy was last updated.
  required final pulumi.Input<String> updateTime,

  /// Optional. Maintenance window that is applied to resources covered by this policy. Minimum 1. For the current version, the maximum number of weekly_window is expected to be one.
  required final pulumi.Input<List<WeeklyMaintenanceWindowResponseRedisV1beta1>>
  weeklyMaintenanceWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'description': description,
      'updateTime': updateTime,
      'weeklyMaintenanceWindow':
          pulumi.Input.mapInputValue<
            List<WeeklyMaintenanceWindowResponseRedisV1beta1>,
            List<Map<String, dynamic>>
          >(
            weeklyMaintenanceWindow,
            (value) =>
                pulumi.Input.encodeList<
                  WeeklyMaintenanceWindowResponseRedisV1beta1,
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
      weeklyMaintenanceWindow: pulumi.decodeInput(
        map['weeklyMaintenanceWindow'],
        (value) => pulumi.decodeObjectList(
          value,
          WeeklyMaintenanceWindowResponseRedisV1beta1.fromMap,
        ),
      ),
    );
  }
}
