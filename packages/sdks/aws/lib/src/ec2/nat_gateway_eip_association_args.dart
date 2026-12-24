// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_eip_association_timeouts.dart';

/// {@template pulumi_ec2_nat_gateway_eip_association_nat_gateway_eip_association_args_doc}
/// The set of arguments for NatGatewayEipAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2_nat_gateway_eip_association_nat_gateway_eip_association_args_doc}
class const NatGatewayEipAssociationArgs({
  /// ID of the Elastic IP Allocation to associate with the NAT Gateway.
  required final pulumi.Input<String> allocationId,

  /// ID of the NAT Gateway to associate the Elastic IP Allocation to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> natGatewayId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<NatGatewayEipAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': allocationId,
      'natGatewayId': natGatewayId,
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
      allocationId: pulumi.decodeInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      natGatewayId: pulumi.decodeInput(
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
