// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_device_status_args_doc}
/// Arguments for getNetworkDeviceStatus.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_device_status_args_doc}
class const GetNetworkDeviceStatusArgs({
  /// Name of the NetworkDevice.
  required final pulumi.Input<String> networkDeviceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkDeviceName': networkDeviceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkDeviceName: pulumi.decodeInput(
        map['networkDeviceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
