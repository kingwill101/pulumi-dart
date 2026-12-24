// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elb_listener_policy_listener_policy_args_doc}
/// The set of arguments for ListenerPolicy.
/// {@endtemplate}
/// {@macro pulumi_elb_listener_policy_listener_policy_args_doc}
class const ListenerPolicyArgs({
  /// The load balancer to attach the policy to.
  required final pulumi.Input<String> loadBalancerName,

  /// The load balancer listener port to apply the policy to.
  required final pulumi.Input<int> loadBalancerPort,

  /// List of Policy Names to apply to the backend server.
  final pulumi.Input<List<String>?>? policyNames,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of arbitrary keys and values that, when changed, will trigger an update.
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerName': loadBalancerName,
      'loadBalancerPort': loadBalancerPort,
      'policyNames': ?policyNames,
      'region': ?region,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerName: pulumi.decodeInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      loadBalancerPort: pulumi.decodeInput(
        map['loadBalancerPort'],
        pulumi.decodeInt,
      ),
      policyNames: pulumi.decodeOptionalInput(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
