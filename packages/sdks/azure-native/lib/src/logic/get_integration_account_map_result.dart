// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link_response.dart';
import 'integration_account_map_properties_response_parameters_schema.dart';

/// Result data returned by getIntegrationAccountMap.
class const GetIntegrationAccountMapResult({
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

  /// The resource id.
  final String? id,

  /// The resource location.
  final String? location,

  /// The map type.
  final String? mapType,

  /// The metadata.
  final dynamic metadata,

  /// Gets the resource name.
  final String? name,

  /// The parameters schema of integration account map.
  final IntegrationAccountMapPropertiesResponseParametersSchema?
  parametersSchema,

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
      'contentLink': ?contentLink?.toMap(),
      'contentType': ?contentType,
      'createdTime': ?createdTime,
      'id': ?id,
      'location': ?location,
      'mapType': ?mapType,
      'metadata': ?metadata,
      'name': ?name,
      'parametersSchema': ?parametersSchema?.toMap(),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mapType: pulumi.decodeOptional(map['mapType'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parametersSchema: pulumi.decodeNullableObject(
        map['parametersSchema'],
        IntegrationAccountMapPropertiesResponseParametersSchema.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
