// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_nat_gateway_egress_public_gateway.dart';

class const GetVpcNatGatewayEgress({
  /// List of public gateway IPs
  required final pulumi.Input<List<GetVpcNatGatewayEgressPublicGateway>>
  publicGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicGateways':
          pulumi.Input.mapInputValue<
            List<GetVpcNatGatewayEgressPublicGateway>,
            List<Map<String, dynamic>>
          >(
            publicGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpcNatGatewayEgressPublicGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicGateways: pulumi.decodeInput(
        map['publicGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcNatGatewayEgressPublicGateway.fromMap,
        ),
      ),
    );
  }
}
