// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConnection.
class const GetConnectionResult({
  /// ARN of the connection.
  final String? arn,

  /// ID of the second device in the connection.
  final String? connectedDeviceId,

  /// ID of the link for the second device.
  final String? connectedLinkId,
  final String? connectionId,

  /// Description of the connection.
  final String? description,

  /// ID of the first device in the connection.
  final String? deviceId,
  final String? globalNetworkId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ID of the link for the first device.
  final String? linkId,

  /// Key-value tags for the connection.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'connectedDeviceId': ?connectedDeviceId,
      'connectedLinkId': ?connectedLinkId,
      'connectionId': ?connectionId,
      'description': ?description,
      'deviceId': ?deviceId,
      'globalNetworkId': ?globalNetworkId,
      'id': ?id,
      'linkId': ?linkId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      connectedDeviceId: pulumi.decodeOptional(
        map['connectedDeviceId'],
        pulumi.decodeString,
      ),
      connectedLinkId: pulumi.decodeOptional(
        map['connectedLinkId'],
        pulumi.decodeString,
      ),
      connectionId: pulumi.decodeOptional(
        map['connectionId'],
        pulumi.decodeString,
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
      linkId: pulumi.decodeOptional(map['linkId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
