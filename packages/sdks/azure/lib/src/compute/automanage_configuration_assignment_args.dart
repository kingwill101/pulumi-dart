// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_automanage_configuration_assignment_automanage_configuration_assignment_args_doc}
/// The set of arguments for AutomanageConfigurationAssignment.
/// {@endtemplate}
/// {@macro pulumi_compute_automanage_configuration_assignment_automanage_configuration_assignment_args_doc}
class const AutomanageConfigurationAssignmentArgs({
  /// The ARM resource ID of the Automanage Configuration to assign to the Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<String> configurationId,

  /// The ARM resource ID of the Virtual Machine to assign the Automanage Configuration to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationId': configurationId,
      'virtualMachineId': virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationId: pulumi.decodeInput(
        map['configurationId'],
        pulumi.decodeString,
      ),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
