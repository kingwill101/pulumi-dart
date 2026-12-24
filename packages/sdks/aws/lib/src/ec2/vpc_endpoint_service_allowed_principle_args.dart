// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_endpoint_service_allowed_principle_vpc_endpoint_service_allowed_principle_args_doc}
/// The set of arguments for VpcEndpointServiceAllowedPrinciple.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_endpoint_service_allowed_principle_vpc_endpoint_service_allowed_principle_args_doc}
class const VpcEndpointServiceAllowedPrincipleArgs({
  /// ARN of the principal to allow permissions.
  required final pulumi.Input<String> principalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPC endpoint service to allow permission.
  required final pulumi.Input<String> vpcEndpointServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalArn': principalArn,
      'region': ?region,
      'vpcEndpointServiceId': vpcEndpointServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalArn: pulumi.decodeInput(
        map['principalArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcEndpointServiceId: pulumi.decodeInput(
        map['vpcEndpointServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
