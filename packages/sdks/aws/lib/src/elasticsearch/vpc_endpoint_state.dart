// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_endpoint_vpc_options.dart';

/// Input properties used for looking up and filtering VpcEndpoint resources.
class const VpcEndpointState({
  /// ARN of the domain to create the endpoint for
  final pulumi.Input<String?>? domainArn,

  /// The connection endpoint ID for connecting to the domain.
  final pulumi.Input<String?>? endpoint,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Options to specify the subnets and security groups for the endpoint.
  final pulumi.Input<VpcEndpointVpcOptions?>? vpcOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainArn': ?domainArn,
      'endpoint': ?endpoint,
      'region': ?region,
      'vpcOptions':
          ?pulumi.Input.mapOptionalInputValue<
            VpcEndpointVpcOptions,
            Map<String, dynamic>
          >(vpcOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainArn: pulumi.decodeOptionalInput(
        map['domainArn'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcOptions: pulumi.decodeOptionalObjectInput(
        map['vpcOptions'],
        VpcEndpointVpcOptions.fromMap,
      ),
    );
  }
}
