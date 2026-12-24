// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_virtual_machine_scale_set_extension_args_doc}
/// Arguments for getVirtualMachineScaleSetExtension.
/// {@endtemplate}
/// {@macro pulumi_compute_get_virtual_machine_scale_set_extension_args_doc}
class const GetVirtualMachineScaleSetExtensionArgs({
  /// The expand expression to apply on the operation.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VM scale set.
  required final pulumi.Input<String> vmScaleSetName,

  /// The name of the VM scale set extension.
  required final pulumi.Input<String> vmssExtensionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'vmScaleSetName': vmScaleSetName,
      'vmssExtensionName': vmssExtensionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmScaleSetName: pulumi.decodeInput(
        map['vmScaleSetName'],
        pulumi.decodeString,
      ),
      vmssExtensionName: pulumi.decodeInput(
        map['vmssExtensionName'],
        pulumi.decodeString,
      ),
    );
  }
}
