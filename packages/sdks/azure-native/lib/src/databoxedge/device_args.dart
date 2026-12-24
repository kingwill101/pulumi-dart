// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_residency.dart';
import 'resource_identity.dart';
import 'sku.dart';

/// {@template pulumi_databoxedge_device_args_doc}
/// The set of arguments for Device.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_device_args_doc}
class const DeviceArgs({
  /// The details of data-residency related properties for this resource
  final pulumi.Input<DataResidency?>? dataResidency,

  /// The device name.
  final pulumi.Input<String?>? deviceName,

  /// Msi identity of the resource
  final pulumi.Input<ResourceIdentity?>? identity,

  /// The location of the device. This is a supported and registered Azure geographical region (for example, West US, East US, or Southeast Asia). The geographical region of a device cannot be changed once it is created, but if an identical geographical region is specified on update, the request will succeed.
  final pulumi.Input<String?>? location,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU type.
  final pulumi.Input<Sku?>? sku,

  /// The list of tags that describe the device. These tags can be used to view and group this device (across resource groups).
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataResidency':
          ?pulumi.Input.mapOptionalInputValue<
            DataResidency,
            Map<String, dynamic>
          >(dataResidency, (value) => value.toMap()),
      'deviceName': ?deviceName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataResidency: pulumi.decodeOptionalObjectInput(
        map['dataResidency'],
        DataResidency.fromMap,
      ),
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
