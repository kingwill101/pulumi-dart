// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_schema_schema_field_mode.dart';
import 'google_cloud_dataplex_v1_schema_schema_field_type.dart';

/// Represents a column field within a table schema.
class const GoogleCloudDataplexV1SchemaSchemaField({
  /// Optional. User friendly field description. Must be less than or equal to 1024 characters.
  final pulumi.Input<String?>? description,

  /// Optional. Any nested field for complex types.
  final pulumi.Input<List<GoogleCloudDataplexV1SchemaSchemaField>?>? fields,

  /// Additional field semantics.
  required final pulumi.Input<GoogleCloudDataplexV1SchemaSchemaFieldMode> mode,

  /// The name of the field. Must contain only letters, numbers and underscores, with a maximum length of 767 characters, and must begin with a letter or underscore.
  required final pulumi.Input<String> name,

  /// The type of field.
  required final pulumi.Input<GoogleCloudDataplexV1SchemaSchemaFieldType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDataplexV1SchemaSchemaField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDataplexV1SchemaSchemaField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1SchemaSchemaFieldMode,
            String
          >(mode, (value) => value.wireValue),
      'name': name,
      'type':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1SchemaSchemaFieldType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1SchemaSchemaField.fromMap,
        ),
      ),
      mode: pulumi.decodeEnumInput(
        map['mode'],
        GoogleCloudDataplexV1SchemaSchemaFieldMode.fromValue,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeEnumInput(
        map['type'],
        GoogleCloudDataplexV1SchemaSchemaFieldType.fromValue,
      ),
    );
  }
}
