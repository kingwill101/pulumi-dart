// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_endpoint_policy_vpc_endpoint_policy_args_doc}
/// The set of arguments for VpcEndpointPolicy.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_endpoint_policy_vpc_endpoint_policy_args_doc}
class const VpcEndpointPolicyArgs({
  /// Policy to attach to the endpoint that controls access to the service. Defaults to full access. All `Gateway` and some `Interface` endpoints support policies - see the [relevant AWS documentation](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-endpoints-access.html) for more details.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// VPC Endpoint ID.
  required final pulumi.Input<String> vpcEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': ?policy,
      'region': ?region,
      'vpcEndpointId': vpcEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
