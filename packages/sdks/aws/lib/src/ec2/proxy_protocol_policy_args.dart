// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_proxy_protocol_policy_proxy_protocol_policy_args_doc}
/// The set of arguments for ProxyProtocolPolicy.
/// {@endtemplate}
/// {@macro pulumi_ec2_proxy_protocol_policy_proxy_protocol_policy_args_doc}
class const ProxyProtocolPolicyArgs({
  /// List of instance ports to which the policy should be applied. This can be specified if the protocol is SSL or TCP.
  required final pulumi.Input<List<String>> instancePorts,

  /// Load balancer to which the policy should be attached.
  required final pulumi.Input<String> loadBalancer,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancePorts': instancePorts,
      'loadBalancer': loadBalancer,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancePorts: pulumi.decodeInput(
        map['instancePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancer: pulumi.decodeInput(
        map['loadBalancer'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
