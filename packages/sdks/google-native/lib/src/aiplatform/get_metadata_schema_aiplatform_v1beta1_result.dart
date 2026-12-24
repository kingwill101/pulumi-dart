// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMetadataSchema.
class const GetMetadataSchemaAiplatformV1beta1Result({
  /// Timestamp when this MetadataSchema was created.
  final String? createTime,

  /// Description of the Metadata Schema
  final String? description,

  /// The resource name of the MetadataSchema.
  final String? name,

  /// The raw YAML string representation of the MetadataSchema. The combination of [MetadataSchema.version] and the schema name given by `title` in [MetadataSchema.schema] must be unique within a MetadataStore. The schema is defined as an OpenAPI 3.0.2 [MetadataSchema Object](https://github.com/OAI/OpenAPI-Specification/blob/master/versions/3.0.2.md#schemaObject)
  final String? schema,

  /// The type of the MetadataSchema. This is a property that identifies which metadata types will use the MetadataSchema.
  final String? schemaType,

  /// The version of the MetadataSchema. The version's format must match the following regular expression: `^[0-9]+.+.+$`, which would allow to order/compare different versions. Example: 1.0.0, 1.0.1, etc.
  final String? schemaVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'name': ?name,
      'schema': ?schema,
      'schemaType': ?schemaType,
      'schemaVersion': ?schemaVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptional(map['schema'], pulumi.decodeString),
      schemaType: pulumi.decodeOptional(map['schemaType'], pulumi.decodeString),
      schemaVersion: pulumi.decodeOptional(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
