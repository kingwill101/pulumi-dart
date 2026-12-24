// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dapr Component Resiliency Policy Circuit Breaker Policy Configuration.
class const DaprComponentResiliencyPolicyCircuitBreakerPolicyConfigurationResponse({
  /// The number of consecutive errors before the circuit is opened.
  final pulumi.Input<int?>? consecutiveErrors,

  /// The optional interval in seconds after which the error count resets to 0. An interval of 0 will never reset. If not specified, the timeoutInSeconds value will be used.
  final pulumi.Input<int?>? intervalInSeconds,

  /// The interval in seconds until a retry attempt is made after the circuit is opened.
  final pulumi.Input<int?>? timeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consecutiveErrors': ?consecutiveErrors,
      'intervalInSeconds': ?intervalInSeconds,
      'timeoutInSeconds': ?timeoutInSeconds,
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
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
