// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_nat_gateway_public_ip_association_nat_gateway_public_ip_association_args_doc}
/// The set of arguments for NatGatewayPublicIpAssociation.
/// {@endtemplate}
/// {@macro pulumi_network_nat_gateway_public_ip_association_nat_gateway_public_ip_association_args_doc}
class const NatGatewayPublicIpAssociationArgs({
  /// The ID of the NAT Gateway. Changing this forces a new resource to be created.
  required final pulumi.Input<String> natGatewayId,

  /// The ID of the Public IP Address which this NAT Gateway should be connected to. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When `natGatewayId` references a NAT Gateway with SKU `Standard`, `publicIpAddressId` must reference a Public IP Address with SKU `Standard`. When `natGatewayId` references a NAT Gateway with SKU `StandardV2`, `publicIpAddressId` must reference a Public IP Address with SKU `StandardV2`.
  ///
  /// &gt; **Note:** When `publicIpAddressId` references an `IPv6` Public IP Address, `natGatewayId` must reference a NAT Gateway with SKU `StandardV2`, and `publicIpAddressId` must reference an `IPv6` Public IP Address with SKU `StandardV2`.
  required final pulumi.Input<String> publicIpAddressId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'natGatewayId': natGatewayId,
      'publicIpAddressId': publicIpAddressId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      natGatewayId: pulumi.decodeInput(
        map['natGatewayId'],
        pulumi.decodeString,
      ),
      publicIpAddressId: pulumi.decodeInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
    );
  }
}
