// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AssignmentVirtualMachine resources.
class const AssignmentVirtualMachineState({
  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the ID of the Maintenance Configuration Resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? maintenanceConfigurationId,

  /// Specifies the Virtual Machine ID to which the Maintenance Configuration will be assigned. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'virtualMachineId': ?virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceConfigurationId: pulumi.decodeOptionalInput(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      virtualMachineId: pulumi.decodeOptionalInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
