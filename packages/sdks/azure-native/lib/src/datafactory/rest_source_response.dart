// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A copy activity Rest service source.
class const RestSourceResponse({
  /// Specifies the additional columns to be added to source data. Type: key value pairs (value should be string type).
  final pulumi.Input<dynamic>? additionalColumns,

  /// The additional HTTP headers in the request to the RESTful API. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? additionalHeaders,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The timeout (TimeSpan) to get an HTTP response. It is the timeout to get a response, not the timeout to read response data. Default value: 00:01:40. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? httpRequestTimeout,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// The pagination rules to compose next page requests. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? paginationRules,

  /// The HTTP request body to the RESTful API if requestMethod is POST. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? requestBody,

  /// The time to await before sending next page request.
  final pulumi.Input<dynamic>? requestInterval,

  /// The HTTP method used to call the RESTful API. The default is GET. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? requestMethod,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Copy source type.
  /// Expected value is 'RestSource'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'additionalHeaders': ?additionalHeaders,
      'disableMetricsCollection': ?disableMetricsCollection,
      'httpRequestTimeout': ?httpRequestTimeout,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'paginationRules': ?paginationRules,
      'requestBody': ?requestBody,
      'requestInterval': ?requestInterval,
      'requestMethod': ?requestMethod,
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
      additionalHeaders: pulumi.decodeOptionalInput(
        map['additionalHeaders'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      httpRequestTimeout: pulumi.decodeOptionalInput(
        map['httpRequestTimeout'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      paginationRules: pulumi.decodeOptionalInput(
        map['paginationRules'],
        (value) => value,
      ),
      requestBody: pulumi.decodeOptionalInput(
        map['requestBody'],
        (value) => value,
      ),
      requestInterval: pulumi.decodeOptionalInput(
        map['requestInterval'],
        (value) => value,
      ),
      requestMethod: pulumi.decodeOptionalInput(
        map['requestMethod'],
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
