// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'failure_status_code_range_response.dart';

/// The trip conditions of the circuit breaker
class const CircuitBreakerFailureConditionResponse({
  /// The threshold for opening the circuit.
  final pulumi.Input<double?>? count,

  /// The error reasons which are considered as failure.
  final pulumi.Input<List<String>?>? errorReasons,

  /// The interval during which the failures are counted.
  final pulumi.Input<String?>? interval,

  /// The threshold for opening the circuit.
  final pulumi.Input<double?>? percentage,

  /// The status code ranges which are considered as failure.
  final pulumi.Input<List<FailureStatusCodeRangeResponse>?>? statusCodeRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'errorReasons': ?errorReasons,
      'interval': ?interval,
      'percentage': ?percentage,
      'statusCodeRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<FailureStatusCodeRangeResponse>,
            List<Map<String, dynamic>>
          >(
            statusCodeRanges,
            (value) =>
                pulumi.Input.encodeList<
                  FailureStatusCodeRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeNumber),
      errorReasons: pulumi.decodeOptionalInput(
        map['errorReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeNumber,
      ),
      statusCodeRanges: pulumi.decodeOptionalInput(
        map['statusCodeRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          FailureStatusCodeRangeResponse.fromMap,
        ),
      ),
    );
  }
}
