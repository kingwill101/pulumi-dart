// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_bootstrap_device_args_doc}
/// Arguments for getNetworkBootstrapDevice.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_bootstrap_device_args_doc}
class const GetNetworkBootstrapDeviceArgs({
  /// Name of the Network Bootstrap Device.
  required final pulumi.Input<String> networkBootstrapDeviceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkBootstrapDeviceName': networkBootstrapDeviceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkBootstrapDeviceName: pulumi.decodeInput(
        map['networkBootstrapDeviceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
