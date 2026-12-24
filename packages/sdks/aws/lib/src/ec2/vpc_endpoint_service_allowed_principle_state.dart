// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcEndpointServiceAllowedPrinciple resources.
class const VpcEndpointServiceAllowedPrincipleState({
  /// ARN of the principal to allow permissions.
  final pulumi.Input<String?>? principalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPC endpoint service to allow permission.
  final pulumi.Input<String?>? vpcEndpointServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalArn': ?principalArn,
      'region': ?region,
      'vpcEndpointServiceId': ?vpcEndpointServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalArn: pulumi.decodeOptionalInput(
        map['principalArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcEndpointServiceId: pulumi.decodeOptionalInput(
        map['vpcEndpointServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
