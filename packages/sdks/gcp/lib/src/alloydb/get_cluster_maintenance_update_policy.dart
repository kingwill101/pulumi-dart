// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_maintenance_update_policy_maintenance_window.dart';

class const GetClusterMaintenanceUpdatePolicy({
  /// Preferred windows to perform maintenance. Currently limited to 1.
  required final pulumi.Input<
    List<GetClusterMaintenanceUpdatePolicyMaintenanceWindow>
  >
  maintenanceWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceWindows':
          pulumi.Input.mapInputValue<
            List<GetClusterMaintenanceUpdatePolicyMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            maintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenanceUpdatePolicyMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceWindows: pulumi.decodeInput(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenanceUpdatePolicyMaintenanceWindow.fromMap,
        ),
      ),
    );
  }
}
