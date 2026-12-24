// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Schema resources.
class const SchemaState({
  /// ARN of the schema.
  final pulumi.Input<String?>? arn,

  /// Compatibility mode of the schema. Values values are: `NONE`, `DISABLED`, `BACKWARD`, `BACKWARD_ALL`, `FORWARD`, `FORWARD_ALL`, `FULL`, and `FULL_ALL`.
  final pulumi.Input<String?>? compatibility,

  /// Data format of the schema definition. Valid values are `AVRO`, `JSON` and `PROTOBUF`.
  final pulumi.Input<String?>? dataFormat,

  /// Description of the schema.
  final pulumi.Input<String?>? description,

  /// Latest version of the schema associated with the returned schema definition.
  final pulumi.Input<int?>? latestSchemaVersion,

  /// Next version of the schema associated with the returned schema definition.
  final pulumi.Input<int?>? nextSchemaVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the Glue Registry to create the schema in.
  final pulumi.Input<String?>? registryArn,

  /// Name of the Glue Registry.
  final pulumi.Input<String?>? registryName,

  /// Version number of the checkpoint (the last time the compatibility mode was changed).
  final pulumi.Input<int?>? schemaCheckpoint,

  /// Schema definition using the `dataFormat` setting for `schemaName`.
  final pulumi.Input<String?>? schemaDefinition,

  /// Name of the schema.
  final pulumi.Input<String?>? schemaName,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'compatibility': ?compatibility,
      'dataFormat': ?dataFormat,
      'description': ?description,
      'latestSchemaVersion': ?latestSchemaVersion,
      'nextSchemaVersion': ?nextSchemaVersion,
      'region': ?region,
      'registryArn': ?registryArn,
      'registryName': ?registryName,
      'schemaCheckpoint': ?schemaCheckpoint,
      'schemaDefinition': ?schemaDefinition,
      'schemaName': ?schemaName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      compatibility: pulumi.decodeOptionalInput(
        map['compatibility'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeOptionalInput(
        map['dataFormat'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      latestSchemaVersion: pulumi.decodeOptionalInput(
        map['latestSchemaVersion'],
        pulumi.decodeInt,
      ),
      nextSchemaVersion: pulumi.decodeOptionalInput(
        map['nextSchemaVersion'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryArn: pulumi.decodeOptionalInput(
        map['registryArn'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeOptionalInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      schemaCheckpoint: pulumi.decodeOptionalInput(
        map['schemaCheckpoint'],
        pulumi.decodeInt,
      ),
      schemaDefinition: pulumi.decodeOptionalInput(
        map['schemaDefinition'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeOptionalInput(
        map['schemaName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
