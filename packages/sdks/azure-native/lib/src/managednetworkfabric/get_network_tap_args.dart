// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_tap_args_doc}
/// Arguments for getNetworkTap.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_tap_args_doc}
class const GetNetworkTapArgs({
  /// Name of the Network Tap.
  required final pulumi.Input<String> networkTapName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkTapName': networkTapName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkTapName: pulumi.decodeInput(
        map['networkTapName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
