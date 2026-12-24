// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_interface_args_doc}
/// Arguments for getNetworkInterface.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_interface_args_doc}
class const GetNetworkInterfaceArgs({
  /// Name of the Network Device.
  required final pulumi.Input<String> networkDeviceName,

  /// Name of the Network Interface.
  required final pulumi.Input<String> networkInterfaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkDeviceName': networkDeviceName,
      'networkInterfaceName': networkInterfaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkDeviceName: pulumi.decodeInput(
        map['networkDeviceName'],
        pulumi.decodeString,
      ),
      networkInterfaceName: pulumi.decodeInput(
        map['networkInterfaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
