// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_subnet_nat_gateway_association_subnet_nat_gateway_association_args_doc}
/// The set of arguments for SubnetNatGatewayAssociation.
/// {@endtemplate}
/// {@macro pulumi_network_subnet_nat_gateway_association_subnet_nat_gateway_association_args_doc}
class const SubnetNatGatewayAssociationArgs({
  /// The ID of the NAT Gateway which should be associated with the Subnet. Changing this forces a new resource to be created.
  required final pulumi.Input<String> natGatewayId,

  /// The ID of the Subnet. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'natGatewayId': natGatewayId,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      natGatewayId: pulumi.decodeInput(
        map['natGatewayId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
