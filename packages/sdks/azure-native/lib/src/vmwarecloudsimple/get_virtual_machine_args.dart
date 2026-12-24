// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwarecloudsimple_get_virtual_machine_args_doc}
/// Arguments for getVirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_vmwarecloudsimple_get_virtual_machine_args_doc}
class const GetVirtualMachineArgs({
  /// The name of the resource group
  required final pulumi.Input<String> resourceGroupName,

  /// virtual machine name
  required final pulumi.Input<String> virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualMachineName': virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
