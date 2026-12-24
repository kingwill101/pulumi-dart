// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_virtual_machine_scale_set_vmrun_command_args_doc}
/// Arguments for getVirtualMachineScaleSetVMRunCommand.
/// {@endtemplate}
/// {@macro pulumi_compute_get_virtual_machine_scale_set_vmrun_command_args_doc}
class const GetVirtualMachineScaleSetVMRunCommandArgs({
  /// The expand expression to apply on the operation.
  final pulumi.Input<String?>? expand,

  /// The name of the VirtualMachineScaleSetVM
  required final pulumi.Input<String> instanceId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualMachineRunCommand
  required final pulumi.Input<String> runCommandName,

  /// The name of the VirtualMachineScaleSet
  required final pulumi.Input<String> vmScaleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'instanceId': instanceId,
      'resourceGroupName': resourceGroupName,
      'runCommandName': runCommandName,
      'vmScaleSetName': vmScaleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runCommandName: pulumi.decodeInput(
        map['runCommandName'],
        pulumi.decodeString,
      ),
      vmScaleSetName: pulumi.decodeInput(
        map['vmScaleSetName'],
        pulumi.decodeString,
      ),
    );
  }
}
