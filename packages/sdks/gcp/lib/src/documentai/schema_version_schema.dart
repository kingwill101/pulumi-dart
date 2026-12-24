// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_version_schema_entity_type.dart';
import 'schema_version_schema_metadata.dart';

class const SchemaVersionSchema({
  /// Description of the schema.
  final pulumi.Input<String?>? description,

  /// Display name to show users.
  final pulumi.Input<String?>? displayName,

  /// Document-level prompt provided by the user. This custom text is injected into the AI model's prompt to provide extra, document-wide guidance for processing.
  final pulumi.Input<String?>? documentPrompt,

  /// Entity types of the schema.
  /// Structure is documented below.
  final pulumi.Input<List<SchemaVersionSchemaEntityType>?>? entityTypes,

  /// Metadata of the schema.
  /// Structure is documented below.
  final pulumi.Input<SchemaVersionSchemaMetadata?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'documentPrompt': ?documentPrompt,
      'entityTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SchemaVersionSchemaEntityType>,
            List<Map<String, dynamic>>
          >(
            entityTypes,
            (value) =>
                pulumi.Input.encodeList<
                  SchemaVersionSchemaEntityType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaVersionSchemaMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentPrompt: pulumi.decodeOptionalInput(
        map['documentPrompt'],
        pulumi.decodeString,
      ),
      entityTypes: pulumi.decodeOptionalInput(
        map['entityTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          SchemaVersionSchemaEntityType.fromMap,
        ),
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        SchemaVersionSchemaMetadata.fromMap,
      ),
    );
  }
}
