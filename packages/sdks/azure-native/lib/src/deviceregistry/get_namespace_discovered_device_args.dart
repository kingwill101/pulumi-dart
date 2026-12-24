// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceregistry_get_namespace_discovered_device_args_doc}
/// Arguments for getNamespaceDiscoveredDevice.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_get_namespace_discovered_device_args_doc}
class const GetNamespaceDiscoveredDeviceArgs({
  /// The name of the discovered device.
  required final pulumi.Input<String> discoveredDeviceName,

  /// The name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveredDeviceName': discoveredDeviceName,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveredDeviceName: pulumi.decodeInput(
        map['discoveredDeviceName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
