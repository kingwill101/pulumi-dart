// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_rds_for_oracle_partition_settings_response.dart';

/// A copy activity AmazonRdsForOracle source.
class const AmazonRdsForOracleSourceResponse({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// The decimal precision used to represent Oracle NUMBER type without precision and scale. The range is 1 to 256 and default value is 256 if not specified. Type: integer (or Expression with resultType integer). Only used for Version 2.0.
  final pulumi.Input<dynamic>? numberPrecision,

  /// The decimal scale used to represent Oracle NUMBER type without precision and scale. The range is 0 to 130 and default value is 130 if not specified. Type: integer (or Expression with resultType integer). Only used for Version 2.0.
  final pulumi.Input<dynamic>? numberScale,

  /// AmazonRdsForOracle reader query. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? oracleReaderQuery,

  /// The partition mechanism that will be used for AmazonRdsForOracle read in parallel. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionOption,

  /// The settings that will be leveraged for AmazonRdsForOracle source partitioning.
  final pulumi.Input<AmazonRdsForOraclePartitionSettingsResponse?>?
  partitionSettings,

  /// Query timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? queryTimeout,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Copy source type.
  /// Expected value is 'AmazonRdsForOracleSource'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'numberPrecision': ?numberPrecision,
      'numberScale': ?numberScale,
      'oracleReaderQuery': ?oracleReaderQuery,
      'partitionOption': ?partitionOption,
      'partitionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AmazonRdsForOraclePartitionSettingsResponse,
            Map<String, dynamic>
          >(partitionSettings, (value) => value.toMap()),
      'queryTimeout': ?queryTimeout,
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
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      numberPrecision: pulumi.decodeOptionalInput(
        map['numberPrecision'],
        (value) => value,
      ),
      numberScale: pulumi.decodeOptionalInput(
        map['numberScale'],
        (value) => value,
      ),
      oracleReaderQuery: pulumi.decodeOptionalInput(
        map['oracleReaderQuery'],
        (value) => value,
      ),
      partitionOption: pulumi.decodeOptionalInput(
        map['partitionOption'],
        (value) => value,
      ),
      partitionSettings: pulumi.decodeOptionalObjectInput(
        map['partitionSettings'],
        AmazonRdsForOraclePartitionSettingsResponse.fromMap,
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
