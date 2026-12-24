// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuresphere_device_group_args_doc}
/// The set of arguments for DeviceGroup.
/// {@endtemplate}
/// {@macro pulumi_azuresphere_device_group_args_doc}
class const DeviceGroupArgs({
  /// Flag to define if the user allows for crash dump collection.
  final pulumi.Input<dynamic>? allowCrashDumpsCollection,

  /// Name of catalog
  required final pulumi.Input<String> catalogName,

  /// Description of the device group.
  final pulumi.Input<String?>? description,

  /// Name of device group.
  final pulumi.Input<String?>? deviceGroupName,

  /// Operating system feed type of the device group.
  final pulumi.Input<dynamic>? osFeedType,

  /// Name of product.
  required final pulumi.Input<String> productName,

  /// Regional data boundary for the device group.
  final pulumi.Input<dynamic>? regionalDataBoundary,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Update policy of the device group.
  final pulumi.Input<dynamic>? updatePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCrashDumpsCollection': ?allowCrashDumpsCollection,
      'catalogName': catalogName,
      'description': ?description,
      'deviceGroupName': ?deviceGroupName,
      'osFeedType': ?osFeedType,
      'productName': productName,
      'regionalDataBoundary': ?regionalDataBoundary,
      'resourceGroupName': resourceGroupName,
      'updatePolicy': ?updatePolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCrashDumpsCollection: pulumi.decodeOptionalInput(
        map['allowCrashDumpsCollection'],
        (value) => value,
      ),
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceGroupName: pulumi.decodeOptionalInput(
        map['deviceGroupName'],
        pulumi.decodeString,
      ),
      osFeedType: pulumi.decodeOptionalInput(
        map['osFeedType'],
        (value) => value,
      ),
      productName: pulumi.decodeInput(map['productName'], pulumi.decodeString),
      regionalDataBoundary: pulumi.decodeOptionalInput(
        map['regionalDataBoundary'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      updatePolicy: pulumi.decodeOptionalInput(
        map['updatePolicy'],
        (value) => value,
      ),
    );
  }
}
