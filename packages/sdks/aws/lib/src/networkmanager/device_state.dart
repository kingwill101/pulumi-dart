// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_aws_location.dart';
import 'device_location.dart';

/// Input properties used for looking up and filtering Device resources.
class const DeviceState({
  /// ARN of the device.
  final pulumi.Input<String?>? arn,

  /// AWS location of the device. Documented below.
  final pulumi.Input<DeviceAwsLocation?>? awsLocation,

  /// Description of the device.
  final pulumi.Input<String?>? description,

  /// ID of the global network.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? globalNetworkId,

  /// Location of the device. Documented below.
  final pulumi.Input<DeviceLocation?>? location,

  /// Model of device.
  final pulumi.Input<String?>? model,

  /// Serial number of the device.
  final pulumi.Input<String?>? serialNumber,

  /// ID of the site.
  final pulumi.Input<String?>? siteId,

  /// Key-value tags for the device. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of device.
  final pulumi.Input<String?>? type,

  /// Vendor of the device.
  final pulumi.Input<String?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceAwsLocation,
            Map<String, dynamic>
          >(awsLocation, (value) => value.toMap()),
      'description': ?description,
      'globalNetworkId': ?globalNetworkId,
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'model': ?model,
      'serialNumber': ?serialNumber,
      'siteId': ?siteId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'vendor': ?vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsLocation: pulumi.decodeOptionalObjectInput(
        map['awsLocation'],
        DeviceAwsLocation.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      globalNetworkId: pulumi.decodeOptionalInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalObjectInput(
        map['location'],
        DeviceLocation.fromMap,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeOptionalInput(map['siteId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
    );
  }
}
