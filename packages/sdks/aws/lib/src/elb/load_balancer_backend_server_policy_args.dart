// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elb_load_balancer_backend_server_policy_load_balancer_backend_server_policy_args_doc}
/// The set of arguments for LoadBalancerBackendServerPolicy.
/// {@endtemplate}
/// {@macro pulumi_elb_load_balancer_backend_server_policy_load_balancer_backend_server_policy_args_doc}
class const LoadBalancerBackendServerPolicyArgs({
  /// The instance port to apply the policy to.
  required final pulumi.Input<int> instancePort,

  /// The load balancer to attach the policy to.
  required final pulumi.Input<String> loadBalancerName,

  /// List of Policy Names to apply to the backend server.
  final pulumi.Input<List<String>?>? policyNames,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancePort': instancePort,
      'loadBalancerName': loadBalancerName,
      'policyNames': ?policyNames,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancePort: pulumi.decodeInput(map['instancePort'], pulumi.decodeInt),
      loadBalancerName: pulumi.decodeInput(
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
