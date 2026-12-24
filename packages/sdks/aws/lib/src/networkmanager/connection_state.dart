// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Connection resources.
class const ConnectionState({
  /// ARN of the connection.
  final pulumi.Input<String?>? arn,

  /// ID of the second device in the connection.
  final pulumi.Input<String?>? connectedDeviceId,

  /// ID of the link for the second device.
  final pulumi.Input<String?>? connectedLinkId,

  /// Description of the connection.
  final pulumi.Input<String?>? description,

  /// ID of the first device in the connection.
  final pulumi.Input<String?>? deviceId,

  /// ID of the global network.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? globalNetworkId,

  /// ID of the link for the first device.
  final pulumi.Input<String?>? linkId,

  /// Key-value tags for the connection. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'connectedDeviceId': ?connectedDeviceId,
      'connectedLinkId': ?connectedLinkId,
      'description': ?description,
      'deviceId': ?deviceId,
      'globalNetworkId': ?globalNetworkId,
      'linkId': ?linkId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      connectedDeviceId: pulumi.decodeOptionalInput(
        map['connectedDeviceId'],
        pulumi.decodeString,
      ),
      connectedLinkId: pulumi.decodeOptionalInput(
        map['connectedLinkId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceId: pulumi.decodeOptionalInput(
        map['deviceId'],
        pulumi.decodeString,
      ),
      globalNetworkId: pulumi.decodeOptionalInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeOptionalInput(map['linkId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
