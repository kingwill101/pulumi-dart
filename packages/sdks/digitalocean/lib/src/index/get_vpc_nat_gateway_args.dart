// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_vpc_nat_gateway_get_vpc_nat_gateway_args_doc}
/// Arguments for getVpcNatGateway.
/// {@endtemplate}
/// {@macro pulumi_index_get_vpc_nat_gateway_get_vpc_nat_gateway_args_doc}
class const GetVpcNatGatewayArgs({
  /// The ID of VPC NAT Gateway.
  final pulumi.Input<String?>? id,

  /// The name of VPC NAT Gateway.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
