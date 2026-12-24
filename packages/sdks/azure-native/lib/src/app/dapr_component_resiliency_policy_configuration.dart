// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_component_resiliency_policy_circuit_breaker_policy_configuration.dart';
import 'dapr_component_resiliency_policy_http_retry_policy_configuration.dart';
import 'dapr_component_resiliency_policy_timeout_policy_configuration.dart';

/// Dapr Component Resiliency Policy Configuration.
class const DaprComponentResiliencyPolicyConfiguration({
  /// The optional circuit breaker policy configuration
  final pulumi.Input<
    DaprComponentResiliencyPolicyCircuitBreakerPolicyConfiguration?
  >?
  circuitBreakerPolicy,

  /// The optional HTTP retry policy configuration
  final pulumi.Input<
    DaprComponentResiliencyPolicyHttpRetryPolicyConfiguration?
  >?
  httpRetryPolicy,

  /// The optional timeout policy configuration
  final pulumi.Input<DaprComponentResiliencyPolicyTimeoutPolicyConfiguration?>?
  timeoutPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'circuitBreakerPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DaprComponentResiliencyPolicyCircuitBreakerPolicyConfiguration,
            Map<String, dynamic>
          >(circuitBreakerPolicy, (value) => value.toMap()),
      'httpRetryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DaprComponentResiliencyPolicyHttpRetryPolicyConfiguration,
            Map<String, dynamic>
          >(httpRetryPolicy, (value) => value.toMap()),
      'timeoutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DaprComponentResiliencyPolicyTimeoutPolicyConfiguration,
            Map<String, dynamic>
          >(timeoutPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      circuitBreakerPolicy: pulumi.decodeOptionalObjectInput(
        map['circuitBreakerPolicy'],
        DaprComponentResiliencyPolicyCircuitBreakerPolicyConfiguration.fromMap,
      ),
      httpRetryPolicy: pulumi.decodeOptionalObjectInput(
        map['httpRetryPolicy'],
        DaprComponentResiliencyPolicyHttpRetryPolicyConfiguration.fromMap,
      ),
      timeoutPolicy: pulumi.decodeOptionalObjectInput(
        map['timeoutPolicy'],
        DaprComponentResiliencyPolicyTimeoutPolicyConfiguration.fromMap,
      ),
    );
  }
}
