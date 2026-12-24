// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A copy activity source for SAP Business Warehouse Open Hub Destination source.
class const SapOpenHubSourceResponse({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// The ID of request for delta loading. Once it is set, only data with requestId larger than the value of this property will be retrieved. The default value is 0. Type: integer (or Expression with resultType integer ).
  final pulumi.Input<dynamic>? baseRequestId,

  /// Specifies the custom RFC function module that will be used to read data from SAP Table. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? customRfcReadTableFunctionModule,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Whether to exclude the records of the last request. The default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? excludeLastRequest,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Query timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? queryTimeout,

  /// The single character that will be used as delimiter passed to SAP RFC as well as splitting the output data retrieved. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sapDataColumnDelimiter,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Copy source type.
  /// Expected value is 'SapOpenHubSource'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'baseRequestId': ?baseRequestId,
      'customRfcReadTableFunctionModule': ?customRfcReadTableFunctionModule,
      'disableMetricsCollection': ?disableMetricsCollection,
      'excludeLastRequest': ?excludeLastRequest,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'queryTimeout': ?queryTimeout,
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
      baseRequestId: pulumi.decodeOptionalInput(
        map['baseRequestId'],
        (value) => value,
      ),
      customRfcReadTableFunctionModule: pulumi.decodeOptionalInput(
        map['customRfcReadTableFunctionModule'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      excludeLastRequest: pulumi.decodeOptionalInput(
        map['excludeLastRequest'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      queryTimeout: pulumi.decodeOptionalInput(
        map['queryTimeout'],
        (value) => value,
      ),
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
