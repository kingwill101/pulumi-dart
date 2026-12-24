// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_edge_machine_args_doc}
/// Arguments for getEdgeMachine.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_edge_machine_args_doc}
class const GetEdgeMachineArgs({
  /// Name of Device
  required final pulumi.Input<String> edgeMachineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeMachineName': edgeMachineName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeMachineName: pulumi.decodeInput(
        map['edgeMachineName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
