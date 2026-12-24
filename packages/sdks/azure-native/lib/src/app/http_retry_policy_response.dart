// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_match_response.dart';

/// Policy that defines http request retry conditions
class const HttpRetryPolicyResponse({
  /// Errors that can trigger a retry
  final pulumi.Input<List<String>?>? errors,

  /// Headers that must be present for a request to be retried
  final pulumi.Input<List<HeaderMatchResponse>?>? headers,

  /// Additional http status codes that can trigger a retry
  final pulumi.Input<List<int>?>? httpStatusCodes,

  /// Initial delay, in milliseconds, before retrying a request
  final pulumi.Input<double?>? initialDelayInMilliseconds,

  /// Maximum interval, in milliseconds, between retries
  final pulumi.Input<double?>? maxIntervalInMilliseconds,

  /// Maximum number of times a request will retry
  final pulumi.Input<int?>? maxRetries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors': ?errors,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<HeaderMatchResponse>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  HeaderMatchResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpStatusCodes': ?httpStatusCodes,
      'initialDelayInMilliseconds': ?initialDelayInMilliseconds,
      'maxIntervalInMilliseconds': ?maxIntervalInMilliseconds,
      'maxRetries': ?maxRetries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, HeaderMatchResponse.fromMap),
      ),
      httpStatusCodes: pulumi.decodeOptionalInput(
        map['httpStatusCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      initialDelayInMilliseconds: pulumi.decodeOptionalInput(
        map['initialDelayInMilliseconds'],
        pulumi.decodeNumber,
      ),
      maxIntervalInMilliseconds: pulumi.decodeOptionalInput(
        map['maxIntervalInMilliseconds'],
        pulumi.decodeNumber,
      ),
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
    );
  }
}
