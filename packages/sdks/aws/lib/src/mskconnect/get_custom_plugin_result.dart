// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCustomPlugin.
class const GetCustomPluginResult({
  /// the ARN of the custom plugin.
  final String? arn,

  /// a summary description of the custom plugin.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// an ID of the latest successfully created revision of the custom plugin.
  final int? latestRevision,
  final String? name,
  final String? region,

  /// the state of the custom plugin.
  final String? state,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'latestRevision': ?latestRevision,
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latestRevision: pulumi.decodeOptional(
        map['latestRevision'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
