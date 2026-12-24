// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_policy_policy_attribute.dart';

/// {@template pulumi_elb_load_balancer_policy_load_balancer_policy_args_doc}
/// The set of arguments for LoadBalancerPolicy.
/// {@endtemplate}
/// {@macro pulumi_elb_load_balancer_policy_load_balancer_policy_args_doc}
class const LoadBalancerPolicyArgs({
  /// The load balancer on which the policy is defined.
  required final pulumi.Input<String> loadBalancerName,

  /// Policy attribute to apply to the policy.
  final pulumi.Input<List<LoadBalancerPolicyPolicyAttribute>?>?
  policyAttributes,

  /// The name of the load balancer policy.
  required final pulumi.Input<String> policyName,

  /// The policy type.
  required final pulumi.Input<String> policyTypeName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerName': loadBalancerName,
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
      'policyName': policyName,
      'policyTypeName': policyTypeName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerName: pulumi.decodeInput(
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
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
      policyTypeName: pulumi.decodeInput(
        map['policyTypeName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
