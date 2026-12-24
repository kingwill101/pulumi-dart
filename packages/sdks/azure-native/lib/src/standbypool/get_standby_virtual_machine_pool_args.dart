// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_standbypool_get_standby_virtual_machine_pool_args_doc}
/// Arguments for getStandbyVirtualMachinePool.
/// {@endtemplate}
/// {@macro pulumi_standbypool_get_standby_virtual_machine_pool_args_doc}
class const GetStandbyVirtualMachinePoolArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the standby virtual machine pool
  required final pulumi.Input<String> standbyVirtualMachinePoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'standbyVirtualMachinePoolName': standbyVirtualMachinePoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      standbyVirtualMachinePoolName: pulumi.decodeInput(
        map['standbyVirtualMachinePoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
