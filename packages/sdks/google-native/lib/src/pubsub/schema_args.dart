// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_type.dart';

/// {@template pulumi_pubsub_v1_schema_args_doc}
/// The set of arguments for Schema.
/// {@endtemplate}
/// {@macro pulumi_pubsub_v1_schema_args_doc}
class const SchemaArgs({
  /// The definition of the schema. This should contain a string representing the full definition of the schema that is a valid schema definition of the type specified in `type`.
  final pulumi.Input<String?>? definition,

  /// Name of the schema. Format is `projects/{project}/schemas/{schema}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The ID to use for the schema, which will become the final component of the schema's resource name. See https://cloud.google.com/pubsub/docs/pubsub-basics#resource_names for resource name constraints.
  final pulumi.Input<String?>? schemaId,

  /// The type of the schema definition.
  final pulumi.Input<SchemaType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition': ?definition,
      'name': ?name,
      'project': ?project,
      'schemaId': ?schemaId,
      'type': ?pulumi.Input.mapOptionalInputValue<SchemaType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeOptionalInput(
        map['definition'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(map['type'], SchemaType.fromValue),
    );
  }
}
