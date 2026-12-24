// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_endpoint_vpc_options.dart';

/// {@template pulumi_elasticsearch_vpc_endpoint_vpc_endpoint_args_doc}
/// The set of arguments for VpcEndpoint.
/// {@endtemplate}
/// {@macro pulumi_elasticsearch_vpc_endpoint_vpc_endpoint_args_doc}
class const VpcEndpointArgs({
  /// ARN of the domain to create the endpoint for
  required final pulumi.Input<String> domainArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Options to specify the subnets and security groups for the endpoint.
  required final pulumi.Input<VpcEndpointVpcOptions> vpcOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainArn': domainArn,
      'region': ?region,
      'vpcOptions':
          pulumi.Input.mapInputValue<
            VpcEndpointVpcOptions,
            Map<String, dynamic>
          >(vpcOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainArn: pulumi.decodeInput(map['domainArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcOptions: pulumi.decodeObjectInput(
        map['vpcOptions'],
        VpcEndpointVpcOptions.fromMap,
      ),
    );
  }
}
