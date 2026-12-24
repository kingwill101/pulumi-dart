// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStreamKey.
class const GetStreamKeyResult({
  /// ARN of the Stream Key.
  final String? arn,
  final String? channelArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// Stream Key value.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'channelArn': ?channelArn,
      'id': ?id,
      'region': ?region,
      'tags': ?tags,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      channelArn: pulumi.decodeOptional(map['channelArn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
