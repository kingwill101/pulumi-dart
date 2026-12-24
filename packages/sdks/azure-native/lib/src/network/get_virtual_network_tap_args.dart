// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_tap_args_doc}
/// Arguments for getVirtualNetworkTap.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_tap_args_doc}
class const GetVirtualNetworkTapArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of virtual network tap.
  required final pulumi.Input<String> tapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'tapName': tapName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tapName: pulumi.decodeInput(map['tapName'], pulumi.decodeString),
    );
  }
}
