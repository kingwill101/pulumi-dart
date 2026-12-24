// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAPICollection.
class const GetAPICollectionResult({
  /// Additional data regarding the API collection.
  final Map<String, String>? additionalData,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The display name of the Azure API Management API.
  final String? displayName,

  /// Resource Id
  final String? id,

  /// Resource name
  final String? name,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData': ?additionalData,
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeOptional(
        map['additionalData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
