// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LoadBalancerBackendServerPolicy resources.
class const LoadBalancerBackendServerPolicyState({
  /// The instance port to apply the policy to.
  final pulumi.Input<int?>? instancePort,

  /// The load balancer to attach the policy to.
  final pulumi.Input<String?>? loadBalancerName,

  /// List of Policy Names to apply to the backend server.
  final pulumi.Input<List<String>?>? policyNames,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancePort': ?instancePort,
      'loadBalancerName': ?loadBalancerName,
      'policyNames': ?policyNames,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancePort: pulumi.decodeOptionalInput(
        map['instancePort'],
        pulumi.decodeInt,
      ),
      loadBalancerName: pulumi.decodeOptionalInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      policyNames: pulumi.decodeOptionalInput(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
