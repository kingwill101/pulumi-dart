// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_glue_schema_schema_args_doc}
/// The set of arguments for Schema.
/// {@endtemplate}
/// {@macro pulumi_glue_schema_schema_args_doc}
class const SchemaArgs({
  /// Compatibility mode of the schema. Values values are: `NONE`, `DISABLED`, `BACKWARD`, `BACKWARD_ALL`, `FORWARD`, `FORWARD_ALL`, `FULL`, and `FULL_ALL`.
  required final pulumi.Input<String> compatibility,

  /// Data format of the schema definition. Valid values are `AVRO`, `JSON` and `PROTOBUF`.
  required final pulumi.Input<String> dataFormat,

  /// Description of the schema.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the Glue Registry to create the schema in.
  final pulumi.Input<String?>? registryArn,

  /// Schema definition using the `dataFormat` setting for `schemaName`.
  required final pulumi.Input<String> schemaDefinition,

  /// Name of the schema.
  required final pulumi.Input<String> schemaName,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compatibility': compatibility,
      'dataFormat': dataFormat,
      'description': ?description,
      'region': ?region,
      'registryArn': ?registryArn,
      'schemaDefinition': schemaDefinition,
      'schemaName': schemaName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compatibility: pulumi.decodeInput(
        map['compatibility'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeInput(map['dataFormat'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryArn: pulumi.decodeOptionalInput(
        map['registryArn'],
        pulumi.decodeString,
      ),
      schemaDefinition: pulumi.decodeInput(
        map['schemaDefinition'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
