// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_network_device_args_doc}
/// The set of arguments for NetworkDevice.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_device_args_doc}
class const NetworkDeviceArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// The host name of the device.
  final pulumi.Input<String?>? hostName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the Network Device.
  final pulumi.Input<String?>? networkDeviceName,

  /// Network Device SKU name.
  final pulumi.Input<String?>? networkDeviceSku,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Serial number of the device. Format of serial Number - Make;Model;HardwareRevisionId;SerialNumber.
  required final pulumi.Input<String> serialNumber,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'hostName': ?hostName,
      'location': ?location,
      'networkDeviceName': ?networkDeviceName,
      'networkDeviceSku': ?networkDeviceSku,
      'resourceGroupName': resourceGroupName,
      'serialNumber': serialNumber,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkDeviceName: pulumi.decodeOptionalInput(
        map['networkDeviceName'],
        pulumi.decodeString,
      ),
      networkDeviceSku: pulumi.decodeOptionalInput(
        map['networkDeviceSku'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
