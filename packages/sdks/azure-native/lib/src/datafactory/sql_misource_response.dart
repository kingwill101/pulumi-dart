// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_partition_settings_response.dart';

/// A copy activity Azure SQL Managed Instance source.
class const SqlMISourceResponse({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Specifies the transaction locking behavior for the SQL source. Allowed values: ReadCommitted/ReadUncommitted/RepeatableRead/Serializable/Snapshot. The default value is ReadCommitted. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? isolationLevel,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// The partition mechanism that will be used for Sql read in parallel. Possible values include: "None", "PhysicalPartitionsOfTable", "DynamicRange". Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionOption,

  /// The settings that will be leveraged for Sql source partitioning.
  final pulumi.Input<SqlPartitionSettingsResponse?>? partitionSettings,

  /// Which additional types to produce.
  final pulumi.Input<dynamic>? produceAdditionalTypes,

  /// Query timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? queryTimeout,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// SQL reader query. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sqlReaderQuery,

  /// Name of the stored procedure for a Azure SQL Managed Instance source. This cannot be used at the same time as SqlReaderQuery. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sqlReaderStoredProcedureName,

  /// Value and type setting for stored procedure parameters. Example: "{Parameter1: {value: "1", type: "int"}}".
  final pulumi.Input<dynamic>? storedProcedureParameters,

  /// Copy source type.
  /// Expected value is 'SqlMISource'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
      'isolationLevel': ?isolationLevel,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'partitionOption': ?partitionOption,
      'partitionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlPartitionSettingsResponse,
            Map<String, dynamic>
          >(partitionSettings, (value) => value.toMap()),
      'produceAdditionalTypes': ?produceAdditionalTypes,
      'queryTimeout': ?queryTimeout,
      'sourceRetryCount': ?sourceRetryCount,
      'sourceRetryWait': ?sourceRetryWait,
      'sqlReaderQuery': ?sqlReaderQuery,
      'sqlReaderStoredProcedureName': ?sqlReaderStoredProcedureName,
      'storedProcedureParameters': ?storedProcedureParameters,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalColumns: pulumi.decodeOptionalInput(
        map['additionalColumns'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      isolationLevel: pulumi.decodeOptionalInput(
        map['isolationLevel'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      partitionOption: pulumi.decodeOptionalInput(
        map['partitionOption'],
        (value) => value,
      ),
      partitionSettings: pulumi.decodeOptionalObjectInput(
        map['partitionSettings'],
        SqlPartitionSettingsResponse.fromMap,
      ),
      produceAdditionalTypes: pulumi.decodeOptionalInput(
        map['produceAdditionalTypes'],
        (value) => value,
      ),
      queryTimeout: pulumi.decodeOptionalInput(
        map['queryTimeout'],
        (value) => value,
      ),
      sourceRetryCount: pulumi.decodeOptionalInput(
        map['sourceRetryCount'],
        (value) => value,
      ),
      sourceRetryWait: pulumi.decodeOptionalInput(
        map['sourceRetryWait'],
        (value) => value,
      ),
      sqlReaderQuery: pulumi.decodeOptionalInput(
        map['sqlReaderQuery'],
        (value) => value,
      ),
      sqlReaderStoredProcedureName: pulumi.decodeOptionalInput(
        map['sqlReaderStoredProcedureName'],
        (value) => value,
      ),
      storedProcedureParameters: pulumi.decodeOptionalInput(
        map['storedProcedureParameters'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
