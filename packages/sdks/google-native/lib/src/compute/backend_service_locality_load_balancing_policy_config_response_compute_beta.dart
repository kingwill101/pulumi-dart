// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_locality_load_balancing_policy_config_custom_policy_response_compute_beta.dart';
import 'backend_service_locality_load_balancing_policy_config_policy_response_compute_beta.dart';

/// Container for either a built-in LB policy supported by gRPC or Envoy or a custom one implemented by the end user.
class const BackendServiceLocalityLoadBalancingPolicyConfigResponseComputeBeta({
  required final pulumi.Input<
    BackendServiceLocalityLoadBalancingPolicyConfigCustomPolicyResponseComputeBeta
  >
  customPolicy,
  required final pulumi.Input<
    BackendServiceLocalityLoadBalancingPolicyConfigPolicyResponseComputeBeta
  >
  policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPolicy':
          pulumi.Input.mapInputValue<
            BackendServiceLocalityLoadBalancingPolicyConfigCustomPolicyResponseComputeBeta,
            Map<String, dynamic>
          >(customPolicy, (value) => value.toMap()),
      'policy':
          pulumi.Input.mapInputValue<
            BackendServiceLocalityLoadBalancingPolicyConfigPolicyResponseComputeBeta,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPolicy: pulumi.decodeObjectInput(
        map['customPolicy'],
        BackendServiceLocalityLoadBalancingPolicyConfigCustomPolicyResponseComputeBeta
            .fromMap,
      ),
      policy: pulumi.decodeObjectInput(
        map['policy'],
        BackendServiceLocalityLoadBalancingPolicyConfigPolicyResponseComputeBeta
            .fromMap,
      ),
    );
  }
}
