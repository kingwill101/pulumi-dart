// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'circuit_breaker_failure_condition_response.dart';

/// Rule configuration to trip the backend.
class const CircuitBreakerRuleResponse({
  /// flag to accept Retry-After header from the backend.
  final pulumi.Input<bool?>? acceptRetryAfter,

  /// The conditions for tripping the circuit breaker.
  final pulumi.Input<CircuitBreakerFailureConditionResponse?>? failureCondition,

  /// The rule name.
  final pulumi.Input<String?>? name,

  /// The duration for which the circuit will be tripped.
  final pulumi.Input<String?>? tripDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptRetryAfter': ?acceptRetryAfter,
      'failureCondition':
          ?pulumi.Input.mapOptionalInputValue<
            CircuitBreakerFailureConditionResponse,
            Map<String, dynamic>
          >(failureCondition, (value) => value.toMap()),
      'name': ?name,
      'tripDuration': ?tripDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptRetryAfter: pulumi.decodeOptionalInput(
        map['acceptRetryAfter'],
        pulumi.decodeBool,
      ),
      failureCondition: pulumi.decodeOptionalObjectInput(
        map['failureCondition'],
        CircuitBreakerFailureConditionResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tripDuration: pulumi.decodeOptionalInput(
        map['tripDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
