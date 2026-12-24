// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSink.
class const GetSinkResult({
  /// ARN of the sink.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the sink.
  final String? name,
  final String? region,

  /// Random ID string that AWS generated as part of the sink ARN.
  final String? sinkId,
  final String? sinkIdentifier,

  /// Tags assigned to the sink.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'sinkId': ?sinkId,
      'sinkIdentifier': ?sinkIdentifier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sinkId: pulumi.decodeOptional(map['sinkId'], pulumi.decodeString),
      sinkIdentifier: pulumi.decodeOptional(
        map['sinkIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
