// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointKinesisSettings({
  /// Shows detailed control information for table definition, column definition, and table and column changes in the Kinesis message output. Default is `false`.
  final pulumi.Input<bool?>? includeControlDetails,

  /// Include NULL and empty columns in the target. Default is `false`.
  final pulumi.Input<bool?>? includeNullAndEmpty,

  /// Shows the partition value within the Kinesis message output, unless the partition type is schema-table-type. Default is `false`.
  final pulumi.Input<bool?>? includePartitionValue,

  /// Includes any data definition language (DDL) operations that change the table in the control data. Default is `false`.
  final pulumi.Input<bool?>? includeTableAlterOperations,

  /// Provides detailed transaction information from the source database. Default is `false`.
  final pulumi.Input<bool?>? includeTransactionDetails,

  /// Output format for the records created. Default is `json`. Valid values are `json` and `json-unformatted` (a single line with no tab).
  final pulumi.Input<String?>? messageFormat,

  /// Prefixes schema and table names to partition values, when the partition type is primary-key-type. Default is `false`.
  final pulumi.Input<bool?>? partitionIncludeSchemaTable,

  /// ARN of the IAM Role with permissions to write to the Kinesis data stream.
  final pulumi.Input<String?>? serviceAccessRoleArn,

  /// ARN of the Kinesis data stream.
  final pulumi.Input<String?>? streamArn,

  /// Use up to 18 digit int instead of casting ints as doubles, available from AWS DMS version 3.5.4. Default is `false`.
  final pulumi.Input<bool?>? useLargeIntegerValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeControlDetails': ?includeControlDetails,
      'includeNullAndEmpty': ?includeNullAndEmpty,
      'includePartitionValue': ?includePartitionValue,
      'includeTableAlterOperations': ?includeTableAlterOperations,
      'includeTransactionDetails': ?includeTransactionDetails,
      'messageFormat': ?messageFormat,
      'partitionIncludeSchemaTable': ?partitionIncludeSchemaTable,
      'serviceAccessRoleArn': ?serviceAccessRoleArn,
      'streamArn': ?streamArn,
      'useLargeIntegerValue': ?useLargeIntegerValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeControlDetails: pulumi.decodeOptionalInput(
        map['includeControlDetails'],
        pulumi.decodeBool,
      ),
      includeNullAndEmpty: pulumi.decodeOptionalInput(
        map['includeNullAndEmpty'],
        pulumi.decodeBool,
      ),
      includePartitionValue: pulumi.decodeOptionalInput(
        map['includePartitionValue'],
        pulumi.decodeBool,
      ),
      includeTableAlterOperations: pulumi.decodeOptionalInput(
        map['includeTableAlterOperations'],
        pulumi.decodeBool,
      ),
      includeTransactionDetails: pulumi.decodeOptionalInput(
        map['includeTransactionDetails'],
        pulumi.decodeBool,
      ),
      messageFormat: pulumi.decodeOptionalInput(
        map['messageFormat'],
        pulumi.decodeString,
      ),
      partitionIncludeSchemaTable: pulumi.decodeOptionalInput(
        map['partitionIncludeSchemaTable'],
        pulumi.decodeBool,
      ),
      serviceAccessRoleArn: pulumi.decodeOptionalInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
      streamArn: pulumi.decodeOptionalInput(
        map['streamArn'],
        pulumi.decodeString,
      ),
      useLargeIntegerValue: pulumi.decodeOptionalInput(
        map['useLargeIntegerValue'],
        pulumi.decodeBool,
      ),
    );
  }
}
