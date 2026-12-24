// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_virtual_machine_extension_args_doc}
/// Arguments for getVirtualMachineExtension.
/// {@endtemplate}
/// {@macro pulumi_compute_get_virtual_machine_extension_args_doc}
class const GetVirtualMachineExtensionArgs({
  /// The expand expression to apply on the operation.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual machine extension.
  required final pulumi.Input<String> vmExtensionName,

  /// The name of the virtual machine.
  required final pulumi.Input<String> vmName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'vmExtensionName': vmExtensionName,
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
      vmExtensionName: pulumi.decodeInput(
        map['vmExtensionName'],
        pulumi.decodeString,
      ),
      vmName: pulumi.decodeInput(map['vmName'], pulumi.decodeString),
    );
  }
}
