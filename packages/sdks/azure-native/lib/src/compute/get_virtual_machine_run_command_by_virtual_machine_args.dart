// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_virtual_machine_run_command_by_virtual_machine_args_doc}
/// Arguments for getVirtualMachineRunCommandByVirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_compute_get_virtual_machine_run_command_by_virtual_machine_args_doc}
class const GetVirtualMachineRunCommandByVirtualMachineArgs({
  /// The expand expression to apply on the operation.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualMachineRunCommand
  required final pulumi.Input<String> runCommandName,

  /// The name of the VirtualMachine
  required final pulumi.Input<String> vmName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'runCommandName': runCommandName,
      'vmName': vmName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runCommandName: pulumi.decodeInput(
        map['runCommandName'],
        pulumi.decodeString,
      ),
      vmName: pulumi.decodeInput(map['vmName'], pulumi.decodeString),
    );
  }
}
