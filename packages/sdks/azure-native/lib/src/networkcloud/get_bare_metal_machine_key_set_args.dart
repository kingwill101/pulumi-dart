// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_bare_metal_machine_key_set_args_doc}
/// Arguments for getBareMetalMachineKeySet.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_bare_metal_machine_key_set_args_doc}
class const GetBareMetalMachineKeySetArgs({
  /// The name of the bare metal machine key set.
  required final pulumi.Input<String> bareMetalMachineKeySetName,

  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bareMetalMachineKeySetName': bareMetalMachineKeySetName,
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bareMetalMachineKeySetName: pulumi.decodeInput(
        map['bareMetalMachineKeySetName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
