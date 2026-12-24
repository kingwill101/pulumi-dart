// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_bare_metal_machine_args_doc}
/// Arguments for getBareMetalMachine.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_bare_metal_machine_args_doc}
class const GetBareMetalMachineArgs({
  /// The name of the bare metal machine.
  required final pulumi.Input<String> bareMetalMachineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bareMetalMachineName': bareMetalMachineName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bareMetalMachineName: pulumi.decodeInput(
        map['bareMetalMachineName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
