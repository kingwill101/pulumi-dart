// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_locality_load_balancing_policy_config_custom_policy_response_compute_v1.dart';
import 'backend_service_locality_load_balancing_policy_config_policy_response_compute_v1.dart';

/// Container for either a built-in LB policy supported by gRPC or Envoy or a custom one implemented by the end user.
class const BackendServiceLocalityLoadBalancingPolicyConfigResponseComputeV1({
  required final pulumi.Input<
    BackendServiceLocalityLoadBalancingPolicyConfigCustomPolicyResponseComputeV1
  >
  customPolicy,
  required final pulumi.Input<
    BackendServiceLocalityLoadBalancingPolicyConfigPolicyResponseComputeV1
  >
  policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPolicy':
          pulumi.Input.mapInputValue<
            BackendServiceLocalityLoadBalancingPolicyConfigCustomPolicyResponseComputeV1,
            Map<String, dynamic>
          >(customPolicy, (value) => value.toMap()),
      'policy':
          pulumi.Input.mapInputValue<
            BackendServiceLocalityLoadBalancingPolicyConfigPolicyResponseComputeV1,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPolicy: pulumi.decodeObjectInput(
        map['customPolicy'],
        BackendServiceLocalityLoadBalancingPolicyConfigCustomPolicyResponseComputeV1
            .fromMap,
      ),
      policy: pulumi.decodeObjectInput(
        map['policy'],
        BackendServiceLocalityLoadBalancingPolicyConfigPolicyResponseComputeV1
            .fromMap,
      ),
    );
  }
}
