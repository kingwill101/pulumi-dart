// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridcompute_get_machine_run_command_args_doc}
/// Arguments for getMachineRunCommand.
/// {@endtemplate}
/// {@macro pulumi_hybridcompute_get_machine_run_command_args_doc}
class const GetMachineRunCommandArgs({
  /// The name of the hybrid machine.
  required final pulumi.Input<String> machineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the run command.
  required final pulumi.Input<String> runCommandName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineName': machineName,
      'resourceGroupName': resourceGroupName,
      'runCommandName': runCommandName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runCommandName: pulumi.decodeInput(
        map['runCommandName'],
        pulumi.decodeString,
      ),
    );
  }
}
