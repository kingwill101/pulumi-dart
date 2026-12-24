// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_discoveryengine_v1beta_schema_discoveryengine_v1beta_args_doc}
/// The set of arguments for Schema.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_v1beta_schema_discoveryengine_v1beta_args_doc}
class const SchemaDiscoveryengineV1betaArgs({
  required final pulumi.Input<String> collectionId,
  required final pulumi.Input<String> dataStoreId,

  /// The JSON representation of the schema.
  final pulumi.Input<String?>? jsonSchema,
  final pulumi.Input<String?>? location,

  /// Immutable. The full resource name of the schema, in the format of `projects/{project}/locations/{location}/collections/{collection}/dataStores/{data_store}/schemas/{schema}`. This field must be a UTF-8 encoded string with a length limit of 1024 characters.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Required. The ID to use for the Schema, which will become the final component of the Schema.name. This field should conform to [RFC-1034](https://tools.ietf.org/html/rfc1034) standard with a length limit of 63 characters.
  required final pulumi.Input<String> schemaId,

  /// The structured representation of the schema.
  final pulumi.Input<Map<String, String>?>? structSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'dataStoreId': dataStoreId,
      'jsonSchema': ?jsonSchema,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'schemaId': schemaId,
      'structSchema': ?structSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      dataStoreId: pulumi.decodeInput(map['dataStoreId'], pulumi.decodeString),
      jsonSchema: pulumi.decodeOptionalInput(
        map['jsonSchema'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      schemaId: pulumi.decodeInput(map['schemaId'], pulumi.decodeString),
      structSchema: pulumi.decodeOptionalInput(
        map['structSchema'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
