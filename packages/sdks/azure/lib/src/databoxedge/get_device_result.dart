// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_device_device_property.dart';

/// Result data returned by getDevice.
class const GetDeviceResult({
  /// A `deviceProperties` block as defined below.
  final List<GetDeviceDeviceProperty>? deviceProperties,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Databox Edge Device should exist.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The `skuName` is comprised of two segments separated by a hyphen (e.g. `TEA_1Node_UPS_Heater-Standard`). The first segment of the `skuName` defines the `name` of the SKU. The second segment defines the `tier` of the `skuName`. For more information see the product documentation.
  final String? skuName,

  /// A mapping of tags which should be assigned to the Databox Edge Device.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceProperties': ?switch (deviceProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDeviceDeviceProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceProperties: pulumi.decodeOptional(
        map['deviceProperties'],
        (value) =>
            pulumi.decodeObjectList(value, GetDeviceDeviceProperty.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
