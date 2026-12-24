// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'weekly_maintenance_window_redis_v1beta1.dart';

/// Maintenance policy for an instance.
class const MaintenancePolicyRedisV1beta1({
  /// Optional. Description of what this policy is for. Create/Update methods return INVALID_ARGUMENT if the length is greater than 512.
  final pulumi.Input<String?>? description,

  /// Optional. Maintenance window that is applied to resources covered by this policy. Minimum 1. For the current version, the maximum number of weekly_window is expected to be one.
  final pulumi.Input<List<WeeklyMaintenanceWindowRedisV1beta1>?>?
  weeklyMaintenanceWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'weeklyMaintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            List<WeeklyMaintenanceWindowRedisV1beta1>,
            List<Map<String, dynamic>>
          >(
            weeklyMaintenanceWindow,
            (value) =>
                pulumi.Input.encodeList<
                  WeeklyMaintenanceWindowRedisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      weeklyMaintenanceWindow: pulumi.decodeOptionalInput(
        map['weeklyMaintenanceWindow'],
        (value) => pulumi.decodeObjectList(
          value,
          WeeklyMaintenanceWindowRedisV1beta1.fromMap,
        ),
      ),
    );
  }
}
