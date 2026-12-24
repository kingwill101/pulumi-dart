// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_locality_load_balancing_policy_config_custom_policy_compute_beta.dart';
import 'backend_service_locality_load_balancing_policy_config_policy_compute_beta.dart';

/// Container for either a built-in LB policy supported by gRPC or Envoy or a custom one implemented by the end user.
class const BackendServiceLocalityLoadBalancingPolicyConfigComputeBeta({
  final pulumi.Input<
    BackendServiceLocalityLoadBalancingPolicyConfigCustomPolicyComputeBeta?
  >?
  customPolicy,
  final pulumi.Input<
    BackendServiceLocalityLoadBalancingPolicyConfigPolicyComputeBeta?
  >?
  policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceLocalityLoadBalancingPolicyConfigCustomPolicyComputeBeta,
            Map<String, dynamic>
          >(customPolicy, (value) => value.toMap()),
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceLocalityLoadBalancingPolicyConfigPolicyComputeBeta,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPolicy: pulumi.decodeOptionalObjectInput(
        map['customPolicy'],
        BackendServiceLocalityLoadBalancingPolicyConfigCustomPolicyComputeBeta
            .fromMap,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        BackendServiceLocalityLoadBalancingPolicyConfigPolicyComputeBeta
            .fromMap,
      ),
    );
  }
}
