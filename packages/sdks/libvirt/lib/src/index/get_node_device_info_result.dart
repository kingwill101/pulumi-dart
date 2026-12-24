// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_node_device_info_capability.dart';

/// Result data returned by getNodeDeviceInfo.
class const GetNodeDeviceInfoResult({
  /// Device capability details. Fields populated depend on the device type.
  final GetNodeDeviceInfoCapability? capability,

  /// Internal identifier for this data source.
  final String? id,

  /// Device name from `libvirt.getNodeDevices` data source (e.g., `pci_0000_00_1f_2`).
  final String? name,

  /// Parent device name in the device hierarchy.
  final String? parent,

  /// Sysfs path to the device.
  final String? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capability': ?capability?.toMap(),
      'id': ?id,
      'name': ?name,
      'parent': ?parent,
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capability: pulumi.decodeNullableObject(
        map['capability'],
        GetNodeDeviceInfoCapability.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
    );
  }
}
