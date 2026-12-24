// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_maintenance_update_policy_maintenance_window.dart';

class const ClusterMaintenanceUpdatePolicy({
  /// Preferred windows to perform maintenance. Currently limited to 1.
  /// Structure is documented below.
  final pulumi.Input<List<ClusterMaintenanceUpdatePolicyMaintenanceWindow>?>?
  maintenanceWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceWindows':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterMaintenanceUpdatePolicyMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            maintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMaintenanceUpdatePolicyMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceWindows: pulumi.decodeOptionalInput(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterMaintenanceUpdatePolicyMaintenanceWindow.fromMap,
        ),
      ),
    );
  }
}
