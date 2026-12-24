// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_rack_args_doc}
/// Arguments for getNetworkRack.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_rack_args_doc}
class const GetNetworkRackArgs({
  /// Name of the Network Rack.
  required final pulumi.Input<String> networkRackName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkRackName': networkRackName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkRackName: pulumi.decodeInput(
        map['networkRackName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
