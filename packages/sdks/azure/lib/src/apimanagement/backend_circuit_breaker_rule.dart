// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_circuit_breaker_rule_failure_condition.dart';

class const BackendCircuitBreakerRule({
  /// Specifies whether the circuit breaker should honor `Retry-After` requests. Defaults to `false`.
  final pulumi.Input<bool?>? acceptRetryAfterEnabled,

  /// A `failureCondition` block as defined below.
  required final pulumi.Input<BackendCircuitBreakerRuleFailureCondition>
  failureCondition,

  /// The name of the circuit breaker rule.
  required final pulumi.Input<String> name,

  /// Specifies the duration for which the circuit remains open before retrying, in ISO 8601 format.
  required final pulumi.Input<String> tripDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptRetryAfterEnabled': ?acceptRetryAfterEnabled,
      'failureCondition':
          pulumi.Input.mapInputValue<
            BackendCircuitBreakerRuleFailureCondition,
            Map<String, dynamic>
          >(failureCondition, (value) => value.toMap()),
      'name': name,
      'tripDuration': tripDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptRetryAfterEnabled: pulumi.decodeOptionalInput(
        map['acceptRetryAfterEnabled'],
        pulumi.decodeBool,
      ),
      failureCondition: pulumi.decodeObjectInput(
        map['failureCondition'],
        BackendCircuitBreakerRuleFailureCondition.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tripDuration: pulumi.decodeInput(
        map['tripDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
