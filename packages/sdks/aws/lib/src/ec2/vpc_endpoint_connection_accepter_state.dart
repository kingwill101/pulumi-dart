// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcEndpointConnectionAccepter resources.
class const VpcEndpointConnectionAccepterState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS VPC Endpoint ID.
  final pulumi.Input<String?>? vpcEndpointId,

  /// AWS VPC Endpoint Service ID.
  final pulumi.Input<String?>? vpcEndpointServiceId,

  /// State of the VPC Endpoint.
  final pulumi.Input<String?>? vpcEndpointState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'vpcEndpointId': ?vpcEndpointId,
      'vpcEndpointServiceId': ?vpcEndpointServiceId,
      'vpcEndpointState': ?vpcEndpointState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcEndpointId: pulumi.decodeOptionalInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcEndpointServiceId: pulumi.decodeOptionalInput(
        map['vpcEndpointServiceId'],
        pulumi.decodeString,
      ),
      vpcEndpointState: pulumi.decodeOptionalInput(
        map['vpcEndpointState'],
        pulumi.decodeString,
      ),
    );
  }
}
