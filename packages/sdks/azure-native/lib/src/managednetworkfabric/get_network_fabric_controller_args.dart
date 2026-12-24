// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_fabric_controller_args_doc}
/// Arguments for getNetworkFabricController.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_fabric_controller_args_doc}
class const GetNetworkFabricControllerArgs({
  /// Name of the Network Fabric Controller.
  required final pulumi.Input<String> networkFabricControllerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFabricControllerName': networkFabricControllerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFabricControllerName: pulumi.decodeInput(
        map['networkFabricControllerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
