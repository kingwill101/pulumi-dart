// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_definition.dart';

/// Input properties used for looking up and filtering Schema resources.
class const SchemaState({
  /// Definition of the schema. See Definition below.
  final pulumi.Input<SchemaDefinition?>? definition,

  /// Namespaces of the entities referenced by this schema.
  final pulumi.Input<List<String>?>? namespaces,

  /// ID of the Policy Store.
  final pulumi.Input<String?>? policyStoreId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'namespaces': ?namespaces,
      'policyStoreId': ?policyStoreId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeOptionalObjectInput(
        map['definition'],
        SchemaDefinition.fromMap,
      ),
      namespaces: pulumi.decodeOptionalInput(
        map['namespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policyStoreId: pulumi.decodeOptionalInput(
        map['policyStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
