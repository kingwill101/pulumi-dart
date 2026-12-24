// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy that defines circuit breaker conditions
class const CircuitBreakerPolicyResponse({
  /// Number of consecutive errors before the circuit breaker opens
  final pulumi.Input<int?>? consecutiveErrors,

  /// The time interval, in seconds, between endpoint checks. This can result in opening the circuit breaker if the check fails as well as closing the circuit breaker if the check succeeds. Defaults to 10s.
  final pulumi.Input<int?>? intervalInSeconds,

  /// Maximum percentage of hosts that will be ejected after failure threshold has been met
  final pulumi.Input<int?>? maxEjectionPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consecutiveErrors': ?consecutiveErrors,
      'intervalInSeconds': ?intervalInSeconds,
      'maxEjectionPercent': ?maxEjectionPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consecutiveErrors: pulumi.decodeOptionalInput(
        map['consecutiveErrors'],
        pulumi.decodeInt,
      ),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      maxEjectionPercent: pulumi.decodeOptionalInput(
        map['maxEjectionPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
