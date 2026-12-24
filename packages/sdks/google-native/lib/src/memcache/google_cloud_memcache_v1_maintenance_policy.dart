// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'weekly_maintenance_window.dart';

/// Maintenance policy per instance.
class const GoogleCloudMemcacheV1MaintenancePolicy({
  /// Description of what this policy is for. Create/Update methods return INVALID_ARGUMENT if the length is greater than 512.
  final pulumi.Input<String?>? description,

  /// Maintenance window that is applied to resources covered by this policy. Minimum 1. For the current version, the maximum number of weekly_maintenance_windows is expected to be one.
  required final pulumi.Input<List<WeeklyMaintenanceWindow>>
  weeklyMaintenanceWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'weeklyMaintenanceWindow':
          pulumi.Input.mapInputValue<
            List<WeeklyMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            weeklyMaintenanceWindow,
            (value) =>
                pulumi.Input.encodeList<
                  WeeklyMaintenanceWindow,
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
      weeklyMaintenanceWindow: pulumi.decodeInput(
        map['weeklyMaintenanceWindow'],
        (value) =>
            pulumi.decodeObjectList(value, WeeklyMaintenanceWindow.fromMap),
      ),
    );
  }
}
