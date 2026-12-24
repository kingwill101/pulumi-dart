// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_content_response.dart';

/// Result data returned by getIntegrationAccountPartner.
class const GetIntegrationAccountPartnerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The changed time.
  final String? changedTime,

  /// The partner content.
  final PartnerContentResponse? content,

  /// The created time.
  final String? createdTime,

  /// The resource id.
  final String? id,

  /// The resource location.
  final String? location,

  /// The metadata.
  final dynamic metadata,

  /// Gets the resource name.
  final String? name,

  /// The partner type.
  final String? partnerType,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Gets the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'changedTime': ?changedTime,
      'content': ?content?.toMap(),
      'createdTime': ?createdTime,
      'id': ?id,
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'partnerType': ?partnerType,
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
      content: pulumi.decodeNullableObject(
        map['content'],
        PartnerContentResponse.fromMap,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerType: pulumi.decodeOptional(
        map['partnerType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
