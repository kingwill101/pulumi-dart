// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maintenance_assignment_virtual_machine_assignment_virtual_machine_args_doc}
/// The set of arguments for AssignmentVirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_maintenance_assignment_virtual_machine_assignment_virtual_machine_args_doc}
class const AssignmentVirtualMachineArgs({
  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the ID of the Maintenance Configuration Resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> maintenanceConfigurationId,

  /// Specifies the Virtual Machine ID to which the Maintenance Configuration will be assigned. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'maintenanceConfigurationId': maintenanceConfigurationId,
      'virtualMachineId': virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceConfigurationId: pulumi.decodeInput(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
