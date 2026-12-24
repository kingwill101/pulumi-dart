// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The request configuration.
class const RestApiPollerRequestConfigResponse({
  /// The API endpoint.
  required final pulumi.Input<String> apiEndpoint,

  /// The query parameter name which the remote server expect to end query. This property goes hand to hand with `startTimeAttributeName`
  final pulumi.Input<String?>? endTimeAttributeName,

  /// The header for the request for the remote server.
  final pulumi.Input<Map<String, String>?>? headers,

  /// The HTTP method, default value GET.
  final pulumi.Input<String?>? httpMethod,

  /// Flag to indicate if HTTP POST payload is in JSON format (vs form-urlencoded).
  final pulumi.Input<bool?>? isPostPayloadJson,

  /// The HTTP query parameters to RESTful API.
  final pulumi.Input<dynamic>? queryParameters,

  /// the query parameters template. Defines the query parameters template to use when passing query parameters in advanced scenarios.
  final pulumi.Input<String?>? queryParametersTemplate,

  /// The query time format. A remote server can have a query to pull data from range 'start' to 'end'. This property indicate what is the expected time format the remote server know to parse.
  final pulumi.Input<String?>? queryTimeFormat,

  /// The query parameter name which we need to send the server for query logs in time interval. Should be defined with `queryTimeIntervalPrepend` and `queryTimeIntervalDelimiter`
  final pulumi.Input<String?>? queryTimeIntervalAttributeName,

  /// The delimiter string between 2 QueryTimeFormat in the query parameter `queryTimeIntervalAttributeName`.
  final pulumi.Input<String?>? queryTimeIntervalDelimiter,

  /// The string prepend to the value of the query parameter in `queryTimeIntervalAttributeName`.
  final pulumi.Input<String?>? queryTimeIntervalPrepend,

  /// The query window in minutes for the request.
  final pulumi.Input<int?>? queryWindowInMin,

  /// The Rate limit queries per second for the request..
  final pulumi.Input<int?>? rateLimitQPS,

  /// The retry count.
  final pulumi.Input<int?>? retryCount,

  /// The query parameter name which the remote server expect to start query. This property goes hand to hand with `endTimeAttributeName`.
  final pulumi.Input<String?>? startTimeAttributeName,

  /// The timeout in seconds.
  final pulumi.Input<int?>? timeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEndpoint': apiEndpoint,
      'endTimeAttributeName': ?endTimeAttributeName,
      'headers': ?headers,
      'httpMethod': ?httpMethod,
      'isPostPayloadJson': ?isPostPayloadJson,
      'queryParameters': ?queryParameters,
      'queryParametersTemplate': ?queryParametersTemplate,
      'queryTimeFormat': ?queryTimeFormat,
      'queryTimeIntervalAttributeName': ?queryTimeIntervalAttributeName,
      'queryTimeIntervalDelimiter': ?queryTimeIntervalDelimiter,
      'queryTimeIntervalPrepend': ?queryTimeIntervalPrepend,
      'queryWindowInMin': ?queryWindowInMin,
      'rateLimitQPS': ?rateLimitQPS,
      'retryCount': ?retryCount,
      'startTimeAttributeName': ?startTimeAttributeName,
      'timeoutInSeconds': ?timeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEndpoint: pulumi.decodeInput(map['apiEndpoint'], pulumi.decodeString),
      endTimeAttributeName: pulumi.decodeOptionalInput(
        map['endTimeAttributeName'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      httpMethod: pulumi.decodeOptionalInput(
        map['httpMethod'],
        pulumi.decodeString,
      ),
      isPostPayloadJson: pulumi.decodeOptionalInput(
        map['isPostPayloadJson'],
        pulumi.decodeBool,
      ),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        (value) => value,
      ),
      queryParametersTemplate: pulumi.decodeOptionalInput(
        map['queryParametersTemplate'],
        pulumi.decodeString,
      ),
      queryTimeFormat: pulumi.decodeOptionalInput(
        map['queryTimeFormat'],
        pulumi.decodeString,
      ),
      queryTimeIntervalAttributeName: pulumi.decodeOptionalInput(
        map['queryTimeIntervalAttributeName'],
        pulumi.decodeString,
      ),
      queryTimeIntervalDelimiter: pulumi.decodeOptionalInput(
        map['queryTimeIntervalDelimiter'],
        pulumi.decodeString,
      ),
      queryTimeIntervalPrepend: pulumi.decodeOptionalInput(
        map['queryTimeIntervalPrepend'],
        pulumi.decodeString,
      ),
      queryWindowInMin: pulumi.decodeOptionalInput(
        map['queryWindowInMin'],
        pulumi.decodeInt,
      ),
      rateLimitQPS: pulumi.decodeOptionalInput(
        map['rateLimitQPS'],
        pulumi.decodeInt,
      ),
      retryCount: pulumi.decodeOptionalInput(
        map['retryCount'],
        pulumi.decodeInt,
      ),
      startTimeAttributeName: pulumi.decodeOptionalInput(
        map['startTimeAttributeName'],
        pulumi.decodeString,
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
