// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIntegrationAccountSession.
class const GetIntegrationAccountSessionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The changed time.
  final String? changedTime,

  /// The session content.
  final dynamic content,

  /// The created time.
  final String? createdTime,

  /// The resource id.
  final String? id,

  /// The resource location.
  final String? location,

  /// Gets the resource name.
  final String? name,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Gets the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'changedTime': ?changedTime,
      'content': ?content,
      'createdTime': ?createdTime,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      changedTime: pulumi.decodeOptional(
        map['changedTime'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptional(map['content'], (value) => value),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
