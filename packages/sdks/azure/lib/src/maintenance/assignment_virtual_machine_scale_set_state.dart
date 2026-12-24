// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AssignmentVirtualMachineScaleSet resources.
class const AssignmentVirtualMachineScaleSetState({
  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the ID of the Maintenance Configuration Resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? maintenanceConfigurationId,

  /// Specifies the Virtual Machine Scale Set ID to which the Maintenance Configuration will be assigned. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualMachineScaleSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'virtualMachineScaleSetId': ?virtualMachineScaleSetId,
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
      virtualMachineScaleSetId: pulumi.decodeOptionalInput(
        map['virtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
