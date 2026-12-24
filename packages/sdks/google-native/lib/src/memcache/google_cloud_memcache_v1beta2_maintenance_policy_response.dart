// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'weekly_maintenance_window_response_memcache_v1beta2.dart';

/// Maintenance policy per instance.
class const GoogleCloudMemcacheV1beta2MaintenancePolicyResponse({
  /// The time when the policy was created.
  required final pulumi.Input<String> createTime,

  /// Description of what this policy is for. Create/Update methods return INVALID_ARGUMENT if the length is greater than 512.
  required final pulumi.Input<String> description,

  /// The time when the policy was updated.
  required final pulumi.Input<String> updateTime,

  /// Maintenance window that is applied to resources covered by this policy. Minimum 1. For the current version, the maximum number of weekly_maintenance_windows is expected to be one.
  required final pulumi.Input<
    List<WeeklyMaintenanceWindowResponseMemcacheV1beta2>
  >
  weeklyMaintenanceWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'description': description,
      'updateTime': updateTime,
      'weeklyMaintenanceWindow':
          pulumi.Input.mapInputValue<
            List<WeeklyMaintenanceWindowResponseMemcacheV1beta2>,
            List<Map<String, dynamic>>
          >(
            weeklyMaintenanceWindow,
            (value) =>
                pulumi.Input.encodeList<
                  WeeklyMaintenanceWindowResponseMemcacheV1beta2,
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
          WeeklyMaintenanceWindowResponseMemcacheV1beta2.fromMap,
        ),
      ),
    );
  }
}
