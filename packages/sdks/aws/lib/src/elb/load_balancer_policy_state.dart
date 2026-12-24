// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_policy_policy_attribute.dart';

/// Input properties used for looking up and filtering LoadBalancerPolicy resources.
class const LoadBalancerPolicyState({
  /// The load balancer on which the policy is defined.
  final pulumi.Input<String?>? loadBalancerName,

  /// Policy attribute to apply to the policy.
  final pulumi.Input<List<LoadBalancerPolicyPolicyAttribute>?>?
  policyAttributes,

  /// The name of the load balancer policy.
  final pulumi.Input<String?>? policyName,

  /// The policy type.
  final pulumi.Input<String?>? policyTypeName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerName': ?loadBalancerName,
      'policyAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerPolicyPolicyAttribute>,
            List<Map<String, dynamic>>
          >(
            policyAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerPolicyPolicyAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyName': ?policyName,
      'policyTypeName': ?policyTypeName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerName: pulumi.decodeOptionalInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      policyAttributes: pulumi.decodeOptionalInput(
        map['policyAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerPolicyPolicyAttribute.fromMap,
        ),
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      policyTypeName: pulumi.decodeOptionalInput(
        map['policyTypeName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
