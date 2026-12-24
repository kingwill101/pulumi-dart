// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a column field within a table schema.
class const GoogleCloudDataplexV1SchemaSchemaFieldResponse({
  /// Optional. User friendly field description. Must be less than or equal to 1024 characters.
  required final pulumi.Input<String> description,

  /// Optional. Any nested field for complex types.
  required final pulumi.Input<
    List<GoogleCloudDataplexV1SchemaSchemaFieldResponse>
  >
  fields,

  /// Additional field semantics.
  required final pulumi.Input<String> mode,

  /// The name of the field. Must contain only letters, numbers and underscores, with a maximum length of 767 characters, and must begin with a letter or underscore.
  required final pulumi.Input<String> name,

  /// The type of field.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'fields':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDataplexV1SchemaSchemaFieldResponse>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDataplexV1SchemaSchemaFieldResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': mode,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1SchemaSchemaFieldResponse.fromMap,
        ),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
