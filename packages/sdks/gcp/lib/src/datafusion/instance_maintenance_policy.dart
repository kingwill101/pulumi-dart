// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_maintenance_policy_maintenance_window.dart';

class const InstanceMaintenancePolicy({
  /// The maintenance window of the instance.
  /// Structure is documented below.
  final pulumi.Input<InstanceMaintenancePolicyMaintenanceWindow?>?
  maintenanceWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenancePolicyMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        InstanceMaintenancePolicyMaintenanceWindow.fromMap,
      ),
    );
  }
}
