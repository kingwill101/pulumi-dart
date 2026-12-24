// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_device_aws_location.dart';
import 'get_device_location.dart';

/// Result data returned by getDevice.
class const GetDeviceResult({
  /// ARN of the device.
  final String? arn,

  /// AWS location of the device. Documented below.
  final List<GetDeviceAwsLocation>? awsLocations,

  /// Description of the device.
  final String? description,
  final String? deviceId,
  final String? globalNetworkId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Location of the device. Documented below.
  final List<GetDeviceLocation>? locations,

  /// Model of device.
  final String? model,

  /// Serial number of the device.
  final String? serialNumber,

  /// ID of the site.
  final String? siteId,

  /// Key-value tags for the device.
  final Map<String, String>? tags,

  /// Type of device.
  final String? type,

  /// Vendor of the device.
  final String? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsLocations': ?switch (awsLocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDeviceAwsLocation, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'description': ?description,
      'deviceId': ?deviceId,
      'globalNetworkId': ?globalNetworkId,
      'id': ?id,
      'locations': ?switch (locations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDeviceLocation, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'model': ?model,
      'serialNumber': ?serialNumber,
      'siteId': ?siteId,
      'tags': ?tags,
      'type': ?type,
      'vendor': ?vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsLocations: pulumi.decodeOptional(
        map['awsLocations'],
        (value) => pulumi.decodeObjectList(value, GetDeviceAwsLocation.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      deviceId: pulumi.decodeOptional(map['deviceId'], pulumi.decodeString),
      globalNetworkId: pulumi.decodeOptional(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, GetDeviceLocation.fromMap),
      ),
      model: pulumi.decodeOptional(map['model'], pulumi.decodeString),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vendor: pulumi.decodeOptional(map['vendor'], pulumi.decodeString),
    );
  }
}
