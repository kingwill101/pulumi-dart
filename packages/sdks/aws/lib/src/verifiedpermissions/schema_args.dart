// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_definition.dart';

/// {@template pulumi_verifiedpermissions_schema_schema_args_doc}
/// The set of arguments for Schema.
/// {@endtemplate}
/// {@macro pulumi_verifiedpermissions_schema_schema_args_doc}
class const SchemaArgs({
  /// Definition of the schema. See Definition below.
  required final pulumi.Input<SchemaDefinition> definition,

  /// ID of the Policy Store.
  required final pulumi.Input<String> policyStoreId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          pulumi.Input.mapInputValue<SchemaDefinition, Map<String, dynamic>>(
            definition,
            (value) => value.toMap(),
          ),
      'policyStoreId': policyStoreId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeObjectInput(
        map['definition'],
        SchemaDefinition.fromMap,
      ),
      policyStoreId: pulumi.decodeInput(
        map['policyStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
