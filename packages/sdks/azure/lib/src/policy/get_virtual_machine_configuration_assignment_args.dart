// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policy_get_virtual_machine_configuration_assignment_get_virtual_machine_configuration_assignment_args_doc}
/// Arguments for getVirtualMachineConfigurationAssignment.
/// {@endtemplate}
/// {@macro pulumi_policy_get_virtual_machine_configuration_assignment_get_virtual_machine_configuration_assignment_args_doc}
class const GetVirtualMachineConfigurationAssignmentArgs({
  /// Specifies the name of the Guest Configuration Assignment.
  required final pulumi.Input<String> name,

  /// Specifies the Name of the Resource Group where the Guest Configuration Assignment exists.
  required final pulumi.Input<String> resourceGroupName,

  /// Only retrieve Policy Set Definitions from this Management Group.
  required final pulumi.Input<String> virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'virtualMachineName': virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
