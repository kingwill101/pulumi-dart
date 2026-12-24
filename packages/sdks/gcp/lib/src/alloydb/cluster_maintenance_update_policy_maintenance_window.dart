// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_maintenance_update_policy_maintenance_window_start_time.dart';

class const ClusterMaintenanceUpdatePolicyMaintenanceWindow({
  /// Preferred day of the week for maintenance, e.g. MONDAY, TUESDAY, etc.
  /// Possible values are: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  required final pulumi.Input<String> day,

  /// Preferred time to start the maintenance operation on the specified day. Maintenance will start within 1 hour of this time.
  /// Structure is documented below.
  required final pulumi.Input<
    ClusterMaintenanceUpdatePolicyMaintenanceWindowStartTime
  >
  startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'startTime':
          pulumi.Input.mapInputValue<
            ClusterMaintenanceUpdatePolicyMaintenanceWindowStartTime,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        ClusterMaintenanceUpdatePolicyMaintenanceWindowStartTime.fromMap,
      ),
    );
  }
}
