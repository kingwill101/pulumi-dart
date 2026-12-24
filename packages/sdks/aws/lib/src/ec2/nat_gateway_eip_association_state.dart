// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_eip_association_timeouts.dart';

/// Input properties used for looking up and filtering NatGatewayEipAssociation resources.
class const NatGatewayEipAssociationState({
  /// ID of the Elastic IP Allocation to associate with the NAT Gateway.
  final pulumi.Input<String?>? allocationId,

  /// ID of the association between the Elastic IP address and the NAT Gateway.
  final pulumi.Input<String?>? associationId,

  /// ID of the NAT Gateway to associate the Elastic IP Allocation to.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? natGatewayId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<NatGatewayEipAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': ?allocationId,
      'associationId': ?associationId,
      'natGatewayId': ?natGatewayId,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            NatGatewayEipAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeOptionalInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      natGatewayId: pulumi.decodeOptionalInput(
        map['natGatewayId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        NatGatewayEipAssociationTimeouts.fromMap,
      ),
    );
  }
}
