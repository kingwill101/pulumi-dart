// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_component_resiliency_policy_circuit_breaker_policy_configuration_response.dart';
import 'dapr_component_resiliency_policy_http_retry_policy_configuration_response.dart';
import 'dapr_component_resiliency_policy_timeout_policy_configuration_response.dart';

/// Dapr Component Resiliency Policy Configuration.
class const DaprComponentResiliencyPolicyConfigurationResponse({
  /// The optional circuit breaker policy configuration
  final pulumi.Input<
    DaprComponentResiliencyPolicyCircuitBreakerPolicyConfigurationResponse?
  >?
  circuitBreakerPolicy,

  /// The optional HTTP retry policy configuration
  final pulumi.Input<
    DaprComponentResiliencyPolicyHttpRetryPolicyConfigurationResponse?
  >?
  httpRetryPolicy,

  /// The optional timeout policy configuration
  final pulumi.Input<
    DaprComponentResiliencyPolicyTimeoutPolicyConfigurationResponse?
  >?
  timeoutPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'circuitBreakerPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DaprComponentResiliencyPolicyCircuitBreakerPolicyConfigurationResponse,
            Map<String, dynamic>
          >(circuitBreakerPolicy, (value) => value.toMap()),
      'httpRetryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DaprComponentResiliencyPolicyHttpRetryPolicyConfigurationResponse,
            Map<String, dynamic>
          >(httpRetryPolicy, (value) => value.toMap()),
      'timeoutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DaprComponentResiliencyPolicyTimeoutPolicyConfigurationResponse,
            Map<String, dynamic>
          >(timeoutPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      circuitBreakerPolicy: pulumi.decodeOptionalObjectInput(
        map['circuitBreakerPolicy'],
        DaprComponentResiliencyPolicyCircuitBreakerPolicyConfigurationResponse
            .fromMap,
      ),
      httpRetryPolicy: pulumi.decodeOptionalObjectInput(
        map['httpRetryPolicy'],
        DaprComponentResiliencyPolicyHttpRetryPolicyConfigurationResponse
            .fromMap,
      ),
      timeoutPolicy: pulumi.decodeOptionalObjectInput(
        map['timeoutPolicy'],
        DaprComponentResiliencyPolicyTimeoutPolicyConfigurationResponse.fromMap,
      ),
    );
  }
}
