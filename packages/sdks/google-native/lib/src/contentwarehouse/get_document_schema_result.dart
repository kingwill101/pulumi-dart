// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_property_definition_response.dart';

/// Result data returned by getDocumentSchema.
class const GetDocumentSchemaResult({
  /// The time when the document schema is created.
  final String? createTime,

  /// Schema description.
  final String? description,

  /// Name of the schema given by the user. Must be unique per project.
  final String? displayName,

  /// Document Type, true refers the document is a folder, otherwise it is a typical document.
  final bool? documentIsFolder,

  /// The resource name of the document schema. Format: projects/{project_number}/locations/{location}/documentSchemas/{document_schema_id}. The name is ignored when creating a document schema.
  final String? name,

  /// Document details.
  final List<GoogleCloudContentwarehouseV1PropertyDefinitionResponse>?
  propertyDefinitions,

  /// The time when the document schema is last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'documentIsFolder': ?documentIsFolder,
      'name': ?name,
      'propertyDefinitions': ?switch (propertyDefinitions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudContentwarehouseV1PropertyDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentIsFolder: pulumi.decodeOptional(
        map['documentIsFolder'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      propertyDefinitions: pulumi.decodeOptional(
        map['propertyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1PropertyDefinitionResponse.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
