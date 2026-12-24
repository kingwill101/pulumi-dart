// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backend_service_locality_lb_policy_custom_policy.dart';
import 'get_backend_service_locality_lb_policy_policy.dart';

class const GetBackendServiceLocalityLbPolicy({
  /// The configuration for a custom policy implemented by the user and
  /// deployed with the client.
  required final pulumi.Input<
    List<GetBackendServiceLocalityLbPolicyCustomPolicy>
  >
  customPolicies,

  /// The configuration for a built-in load balancing policy.
  required final pulumi.Input<List<GetBackendServiceLocalityLbPolicyPolicy>>
  policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPolicies':
          pulumi.Input.mapInputValue<
            List<GetBackendServiceLocalityLbPolicyCustomPolicy>,
            List<Map<String, dynamic>>
          >(
            customPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendServiceLocalityLbPolicyCustomPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policies':
          pulumi.Input.mapInputValue<
            List<GetBackendServiceLocalityLbPolicyPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendServiceLocalityLbPolicyPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPolicies: pulumi.decodeInput(
        map['customPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceLocalityLbPolicyCustomPolicy.fromMap,
        ),
      ),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceLocalityLbPolicyPolicy.fromMap,
        ),
      ),
    );
  }
}
