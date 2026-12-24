// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_capacity_specification.dart';
import 'table_client_side_timestamps.dart';
import 'table_comment.dart';
import 'table_encryption_specification.dart';
import 'table_point_in_time_recovery.dart';
import 'table_schema_definition.dart';
import 'table_ttl.dart';

/// Input properties used for looking up and filtering Table resources.
class const TableState({
  /// ARN of the table.
  final pulumi.Input<String?>? arn,

  /// Read/write throughput capacity mode for the table. See `capacitySpecification` below.
  final pulumi.Input<TableCapacitySpecification?>? capacitySpecification,

  /// Enables client-side timestamps for the table. By default, the setting is disabled. See `clientSideTimestamps` below.
  final pulumi.Input<TableClientSideTimestamps?>? clientSideTimestamps,

  /// Description of the table. See `comment` below.
  final pulumi.Input<TableComment?>? comment,

  /// Default Time to Live setting in seconds for the table. More information can be found in the [Developer Guide](https://docs.aws.amazon.com/keyspaces/latest/devguide/TTL-how-it-works.html#ttl-howitworks_default_ttl).
  final pulumi.Input<int?>? defaultTimeToLive,

  /// Encryption key management for encryption at rest for the table. More information can be found in the [Developer Guide](https://docs.aws.amazon.com/keyspaces/latest/devguide/EncryptionAtRest.html). See `encryptionSpecification` below.
  final pulumi.Input<TableEncryptionSpecification?>? encryptionSpecification,

  /// Name of the keyspace that the table is going to be created in.
  final pulumi.Input<String?>? keyspaceName,

  /// Enables or disables point-in-time recovery for the table. More information can be found in the [Developer Guide](https://docs.aws.amazon.com/keyspaces/latest/devguide/PointInTimeRecovery.html). See `pointInTimeRecovery` below.
  final pulumi.Input<TablePointInTimeRecovery?>? pointInTimeRecovery,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Schema of the table. See `schemaDefinition` below.
  final pulumi.Input<TableSchemaDefinition?>? schemaDefinition,

  /// Name of the table.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? tableName,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Enables Time to Live custom settings for the table. More information can be found in the [Developer Guide](https://docs.aws.amazon.com/keyspaces/latest/devguide/TTL.html). See `ttl` below.
  final pulumi.Input<TableTtl?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacitySpecification':
          ?pulumi.Input.mapOptionalInputValue<
            TableCapacitySpecification,
            Map<String, dynamic>
          >(capacitySpecification, (value) => value.toMap()),
      'clientSideTimestamps':
          ?pulumi.Input.mapOptionalInputValue<
            TableClientSideTimestamps,
            Map<String, dynamic>
          >(clientSideTimestamps, (value) => value.toMap()),
      'comment':
          ?pulumi.Input.mapOptionalInputValue<
            TableComment,
            Map<String, dynamic>
          >(comment, (value) => value.toMap()),
      'defaultTimeToLive': ?defaultTimeToLive,
      'encryptionSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            TableEncryptionSpecification,
            Map<String, dynamic>
          >(encryptionSpecification, (value) => value.toMap()),
      'keyspaceName': ?keyspaceName,
      'pointInTimeRecovery':
          ?pulumi.Input.mapOptionalInputValue<
            TablePointInTimeRecovery,
            Map<String, dynamic>
          >(pointInTimeRecovery, (value) => value.toMap()),
      'region': ?region,
      'schemaDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            TableSchemaDefinition,
            Map<String, dynamic>
          >(schemaDefinition, (value) => value.toMap()),
      'tableName': ?tableName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'ttl':
          ?pulumi.Input.mapOptionalInputValue<TableTtl, Map<String, dynamic>>(
            ttl,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacitySpecification: pulumi.decodeOptionalObjectInput(
        map['capacitySpecification'],
        TableCapacitySpecification.fromMap,
      ),
      clientSideTimestamps: pulumi.decodeOptionalObjectInput(
        map['clientSideTimestamps'],
        TableClientSideTimestamps.fromMap,
      ),
      comment: pulumi.decodeOptionalObjectInput(
        map['comment'],
        TableComment.fromMap,
      ),
      defaultTimeToLive: pulumi.decodeOptionalInput(
        map['defaultTimeToLive'],
        pulumi.decodeInt,
      ),
      encryptionSpecification: pulumi.decodeOptionalObjectInput(
        map['encryptionSpecification'],
        TableEncryptionSpecification.fromMap,
      ),
      keyspaceName: pulumi.decodeOptionalInput(
        map['keyspaceName'],
        pulumi.decodeString,
      ),
      pointInTimeRecovery: pulumi.decodeOptionalObjectInput(
        map['pointInTimeRecovery'],
        TablePointInTimeRecovery.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schemaDefinition: pulumi.decodeOptionalObjectInput(
        map['schemaDefinition'],
        TableSchemaDefinition.fromMap,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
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
      ttl: pulumi.decodeOptionalObjectInput(map['ttl'], TableTtl.fromMap),
    );
  }
}
