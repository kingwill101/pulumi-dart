// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuresphere_device_args_doc}
/// The set of arguments for Device.
/// {@endtemplate}
/// {@macro pulumi_azuresphere_device_args_doc}
class const DeviceArgs({
  /// Name of catalog
  required final pulumi.Input<String> catalogName,

  /// Name of device group.
  required final pulumi.Input<String> deviceGroupName,

  /// Device ID
  final pulumi.Input<String?>? deviceId,

  /// Device name
  final pulumi.Input<String?>? deviceName,

  /// Name of product.
  required final pulumi.Input<String> productName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogName': catalogName,
      'deviceGroupName': deviceGroupName,
      'deviceId': ?deviceId,
      'deviceName': ?deviceName,
      'productName': productName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      deviceGroupName: pulumi.decodeInput(
        map['deviceGroupName'],
        pulumi.decodeString,
      ),
      deviceId: pulumi.decodeOptionalInput(
        map['deviceId'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      productName: pulumi.decodeInput(map['productName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
