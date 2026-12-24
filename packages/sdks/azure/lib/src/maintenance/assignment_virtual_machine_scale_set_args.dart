// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maintenance_assignment_virtual_machine_scale_set_assignment_virtual_machine_scale_set_args_doc}
/// The set of arguments for AssignmentVirtualMachineScaleSet.
/// {@endtemplate}
/// {@macro pulumi_maintenance_assignment_virtual_machine_scale_set_assignment_virtual_machine_scale_set_args_doc}
class const AssignmentVirtualMachineScaleSetArgs({
  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the ID of the Maintenance Configuration Resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> maintenanceConfigurationId,

  /// Specifies the Virtual Machine Scale Set ID to which the Maintenance Configuration will be assigned. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineScaleSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'maintenanceConfigurationId': maintenanceConfigurationId,
      'virtualMachineScaleSetId': virtualMachineScaleSetId,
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
      virtualMachineScaleSetId: pulumi.decodeInput(
        map['virtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
