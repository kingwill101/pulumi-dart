// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_circuit_breaker_rule_failure_condition_status_code_range.dart';

class const BackendCircuitBreakerRuleFailureCondition({
  /// Specifies the number of failures within the specified interval that will trigger the circuit breaker. Possible values are between `1` and `10000`.
  final pulumi.Input<int?>? count,

  /// Specifies a list of error reasons to consider as failures.
  final pulumi.Input<List<String>?>? errorReasons,

  /// Specifies the time window over which failures are counted, in ISO 8601 format.
  required final pulumi.Input<String> intervalDuration,

  /// Specifies the percentage of failures within the specified interval that will trigger the circuit breaker. Possible values are between `1` and `100`.
  ///
  /// &gt; **Note:** Exactly one of `percentage` or `count` must be specified.
  final pulumi.Input<int?>? percentage,

  /// One or more `statusCodeRange` blocks as defined below.
  ///
  /// &gt; **Note:** At least one of `statusCodeRange`, and `errorReasons` must be set.
  final pulumi.Input<
    List<BackendCircuitBreakerRuleFailureConditionStatusCodeRange>?
  >?
  statusCodeRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'errorReasons': ?errorReasons,
      'intervalDuration': intervalDuration,
      'percentage': ?percentage,
      'statusCodeRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendCircuitBreakerRuleFailureConditionStatusCodeRange>,
            List<Map<String, dynamic>>
          >(
            statusCodeRanges,
            (value) =>
                pulumi.Input.encodeList<
                  BackendCircuitBreakerRuleFailureConditionStatusCodeRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      errorReasons: pulumi.decodeOptionalInput(
        map['errorReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      intervalDuration: pulumi.decodeInput(
        map['intervalDuration'],
        pulumi.decodeString,
      ),
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeInt,
      ),
      statusCodeRanges: pulumi.decodeOptionalInput(
        map['statusCodeRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          BackendCircuitBreakerRuleFailureConditionStatusCodeRange.fromMap,
        ),
      ),
    );
  }
}
