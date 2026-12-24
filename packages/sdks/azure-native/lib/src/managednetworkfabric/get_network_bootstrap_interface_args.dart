// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_bootstrap_interface_args_doc}
/// Arguments for getNetworkBootstrapInterface.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_bootstrap_interface_args_doc}
class const GetNetworkBootstrapInterfaceArgs({
  /// Name of the Network Bootstrap Device.
  required final pulumi.Input<String> networkBootstrapDeviceName,

  /// Name of the Network Bootstrap Interface.
  required final pulumi.Input<String> networkBootstrapInterfaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkBootstrapDeviceName': networkBootstrapDeviceName,
      'networkBootstrapInterfaceName': networkBootstrapInterfaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkBootstrapDeviceName: pulumi.decodeInput(
        map['networkBootstrapDeviceName'],
        pulumi.decodeString,
      ),
      networkBootstrapInterfaceName: pulumi.decodeInput(
        map['networkBootstrapInterfaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
