// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_magnetic_store_write_properties.dart';
import 'table_retention_properties.dart';
import 'table_schema.dart';

/// Input properties used for looking up and filtering Table resources.
class const TableState({
  /// ARN that uniquely identifies this table.
  final pulumi.Input<String?>? arn,

  /// Name of the Timestream database.
  final pulumi.Input<String?>? databaseName,

  /// Properties to set on the table when enabling magnetic store writes. See `magneticStoreWriteProperties` Block below for more details.
  final pulumi.Input<TableMagneticStoreWriteProperties?>?
  magneticStoreWriteProperties,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Retention duration for the memory store and magnetic store. See `retentionProperties` Block below for more details. If not provided, `magneticStoreRetentionPeriodInDays` defaults to 73000 and `memoryStoreRetentionPeriodInHours` defaults to 6.
  final pulumi.Input<TableRetentionProperties?>? retentionProperties,

  /// Schema of the table. See `schema` Block below for more details.
  final pulumi.Input<TableSchema?>? schema,

  /// Name of the Timestream table.
  final pulumi.Input<String?>? tableName,

  /// Map of tags to assign to this resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'databaseName': ?databaseName,
      'magneticStoreWriteProperties':
          ?pulumi.Input.mapOptionalInputValue<
            TableMagneticStoreWriteProperties,
            Map<String, dynamic>
          >(magneticStoreWriteProperties, (value) => value.toMap()),
      'region': ?region,
      'retentionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            TableRetentionProperties,
            Map<String, dynamic>
          >(retentionProperties, (value) => value.toMap()),
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            TableSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'tableName': ?tableName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      magneticStoreWriteProperties: pulumi.decodeOptionalObjectInput(
        map['magneticStoreWriteProperties'],
        TableMagneticStoreWriteProperties.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionProperties: pulumi.decodeOptionalObjectInput(
        map['retentionProperties'],
        TableRetentionProperties.fromMap,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        TableSchema.fromMap,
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
    );
  }
}
