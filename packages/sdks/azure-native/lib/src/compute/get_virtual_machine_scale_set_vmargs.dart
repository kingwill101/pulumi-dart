// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_virtual_machine_scale_set_vmargs_doc}
/// Arguments for getVirtualMachineScaleSetVM.
/// {@endtemplate}
/// {@macro pulumi_compute_get_virtual_machine_scale_set_vmargs_doc}
class const GetVirtualMachineScaleSetVMArgs({
  /// The expand expression to apply on the operation. 'InstanceView' will retrieve the instance view of the virtual machine. 'UserData' will retrieve the UserData of the virtual machine.
  final pulumi.Input<String?>? expand,

  /// The instance ID of the virtual machine.
  required final pulumi.Input<String> instanceId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VM scale set.
  required final pulumi.Input<String> vmScaleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'instanceId': instanceId,
      'resourceGroupName': resourceGroupName,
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
      vmScaleSetName: pulumi.decodeInput(
        map['vmScaleSetName'],
        pulumi.decodeString,
      ),
    );
  }
}
