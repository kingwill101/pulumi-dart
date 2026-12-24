// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_property_definition.dart';

/// {@template pulumi_contentwarehouse_v1_document_schema_args_doc}
/// The set of arguments for DocumentSchema.
/// {@endtemplate}
/// {@macro pulumi_contentwarehouse_v1_document_schema_args_doc}
class const DocumentSchemaArgs({
  /// Schema description.
  final pulumi.Input<String?>? description,

  /// Name of the schema given by the user. Must be unique per project.
  required final pulumi.Input<String> displayName,

  /// Document Type, true refers the document is a folder, otherwise it is a typical document.
  final pulumi.Input<bool?>? documentIsFolder,
  final pulumi.Input<String?>? location,

  /// The resource name of the document schema. Format: projects/{project_number}/locations/{location}/documentSchemas/{document_schema_id}. The name is ignored when creating a document schema.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Document details.
  final pulumi.Input<List<GoogleCloudContentwarehouseV1PropertyDefinition>?>?
  propertyDefinitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'documentIsFolder': ?documentIsFolder,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'propertyDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudContentwarehouseV1PropertyDefinition>,
            List<Map<String, dynamic>>
          >(
            propertyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1PropertyDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      documentIsFolder: pulumi.decodeOptionalInput(
        map['documentIsFolder'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      propertyDefinitions: pulumi.decodeOptionalInput(
        map['propertyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1PropertyDefinition.fromMap,
        ),
      ),
    );
  }
}
