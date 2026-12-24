// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_virtual_machine_scale_set_get_virtual_machine_scale_set_args_doc}
/// Arguments for getVirtualMachineScaleSet.
/// {@endtemplate}
/// {@macro pulumi_compute_get_virtual_machine_scale_set_get_virtual_machine_scale_set_args_doc}
class const GetVirtualMachineScaleSetArgs({
  /// The name of this Virtual Machine Scale Set.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Virtual Machine Scale Set exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
