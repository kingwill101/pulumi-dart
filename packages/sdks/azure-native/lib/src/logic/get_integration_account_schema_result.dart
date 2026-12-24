// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link_response.dart';

/// Result data returned by getIntegrationAccountSchema.
class const GetIntegrationAccountSchemaResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The changed time.
  final String? changedTime,

  /// The content.
  final String? content,

  /// The content link.
  final ContentLinkResponse? contentLink,

  /// The content type.
  final String? contentType,

  /// The created time.
  final String? createdTime,

  /// The document name.
  final String? documentName,

  /// The file name.
  final String? fileName,

  /// The resource id.
  final String? id,

  /// The resource location.
  final String? location,

  /// The metadata.
  final dynamic metadata,

  /// Gets the resource name.
  final String? name,

  /// The schema type.
  final String? schemaType,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The target namespace of the schema.
  final String? targetNamespace,

  /// Gets the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'changedTime': ?changedTime,
      'content': ?content,
      'contentLink': ?contentLink?.toMap(),
      'contentType': ?contentType,
      'createdTime': ?createdTime,
      'documentName': ?documentName,
      'fileName': ?fileName,
      'id': ?id,
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'schemaType': ?schemaType,
      'tags': ?tags,
      'targetNamespace': ?targetNamespace,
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
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      contentLink: pulumi.decodeNullableObject(
        map['contentLink'],
        ContentLinkResponse.fromMap,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      documentName: pulumi.decodeOptional(
        map['documentName'],
        pulumi.decodeString,
      ),
      fileName: pulumi.decodeOptional(map['fileName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schemaType: pulumi.decodeOptional(map['schemaType'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetNamespace: pulumi.decodeOptional(
        map['targetNamespace'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
