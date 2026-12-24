// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sap_table_partition_settings_response.dart';

/// A copy activity source for SAP Table source.
class const SapTableSourceResponse({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// Specifies the maximum number of rows that will be retrieved at a time when retrieving data from SAP Table. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? batchSize,

  /// Specifies the custom RFC function module that will be used to read data from SAP Table. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? customRfcReadTableFunctionModule,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// The partition mechanism that will be used for SAP table read in parallel. Possible values include: "None", "PartitionOnInt", "PartitionOnCalendarYear", "PartitionOnCalendarMonth", "PartitionOnCalendarDate", "PartitionOnTime".
  final pulumi.Input<dynamic>? partitionOption,

  /// The settings that will be leveraged for SAP table source partitioning.
  final pulumi.Input<SapTablePartitionSettingsResponse?>? partitionSettings,

  /// Query timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? queryTimeout,

  /// The fields of the SAP table that will be retrieved. For example, column0, column1. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? rfcTableFields,

  /// The options for the filtering of the SAP Table. For example, COLUMN0 EQ SOME VALUE. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? rfcTableOptions,

  /// The number of rows to be retrieved. Type: integer(or Expression with resultType integer).
  final pulumi.Input<dynamic>? rowCount,

  /// The number of rows that will be skipped. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? rowSkips,

  /// The single character that will be used as delimiter passed to SAP RFC as well as splitting the output data retrieved. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sapDataColumnDelimiter,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Copy source type.
  /// Expected value is 'SapTableSource'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'batchSize': ?batchSize,
      'customRfcReadTableFunctionModule': ?customRfcReadTableFunctionModule,
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'partitionOption': ?partitionOption,
      'partitionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SapTablePartitionSettingsResponse,
            Map<String, dynamic>
          >(partitionSettings, (value) => value.toMap()),
      'queryTimeout': ?queryTimeout,
      'rfcTableFields': ?rfcTableFields,
      'rfcTableOptions': ?rfcTableOptions,
      'rowCount': ?rowCount,
      'rowSkips': ?rowSkips,
      'sapDataColumnDelimiter': ?sapDataColumnDelimiter,
      'sourceRetryCount': ?sourceRetryCount,
      'sourceRetryWait': ?sourceRetryWait,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalColumns: pulumi.decodeOptionalInput(
        map['additionalColumns'],
        (value) => value,
      ),
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], (value) => value),
      customRfcReadTableFunctionModule: pulumi.decodeOptionalInput(
        map['customRfcReadTableFunctionModule'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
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
        SapTablePartitionSettingsResponse.fromMap,
      ),
      queryTimeout: pulumi.decodeOptionalInput(
        map['queryTimeout'],
        (value) => value,
      ),
      rfcTableFields: pulumi.decodeOptionalInput(
        map['rfcTableFields'],
        (value) => value,
      ),
      rfcTableOptions: pulumi.decodeOptionalInput(
        map['rfcTableOptions'],
        (value) => value,
      ),
      rowCount: pulumi.decodeOptionalInput(map['rowCount'], (value) => value),
      rowSkips: pulumi.decodeOptionalInput(map['rowSkips'], (value) => value),
      sapDataColumnDelimiter: pulumi.decodeOptionalInput(
        map['sapDataColumnDelimiter'],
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
