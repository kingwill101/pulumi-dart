// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_endpoint_connection_accepter_vpc_endpoint_connection_accepter_args_doc}
/// The set of arguments for VpcEndpointConnectionAccepter.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_endpoint_connection_accepter_vpc_endpoint_connection_accepter_args_doc}
class const VpcEndpointConnectionAccepterArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS VPC Endpoint ID.
  required final pulumi.Input<String> vpcEndpointId,

  /// AWS VPC Endpoint Service ID.
  required final pulumi.Input<String> vpcEndpointServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'vpcEndpointId': vpcEndpointId,
      'vpcEndpointServiceId': vpcEndpointServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcEndpointServiceId: pulumi.decodeInput(
        map['vpcEndpointServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
