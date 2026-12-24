// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_maintenance_update_policy_maintenance_window_start_time.dart';

class const GetClusterMaintenanceUpdatePolicyMaintenanceWindow({
  /// Preferred day of the week for maintenance, e.g. MONDAY, TUESDAY, etc. Possible values: ["MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY"]
  required final pulumi.Input<String> day,

  /// Preferred time to start the maintenance operation on the specified day. Maintenance will start within 1 hour of this time.
  required final pulumi.Input<
    List<GetClusterMaintenanceUpdatePolicyMaintenanceWindowStartTime>
  >
  startTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'startTimes':
          pulumi.Input.mapInputValue<
            List<GetClusterMaintenanceUpdatePolicyMaintenanceWindowStartTime>,
            List<Map<String, dynamic>>
          >(
            startTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenanceUpdatePolicyMaintenanceWindowStartTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      startTimes: pulumi.decodeInput(
        map['startTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenanceUpdatePolicyMaintenanceWindowStartTime.fromMap,
        ),
      ),
    );
  }
}
