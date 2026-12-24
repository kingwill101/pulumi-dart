// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSchema.
class const GetSchemaDiscoveryengineV1betaResult({
  /// The JSON representation of the schema.
  final String? jsonSchema,

  /// Immutable. The full resource name of the schema, in the format of `projects/{project}/locations/{location}/collections/{collection}/dataStores/{data_store}/schemas/{schema}`. This field must be a UTF-8 encoded string with a length limit of 1024 characters.
  final String? name,

  /// The structured representation of the schema.
  final Map<String, String>? structSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonSchema': ?jsonSchema,
      'name': ?name,
      'structSchema': ?structSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonSchema: pulumi.decodeOptional(map['jsonSchema'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      structSchema: pulumi.decodeOptional(
        map['structSchema'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
