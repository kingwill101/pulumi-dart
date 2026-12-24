// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_nat_gateway_egress_public_gateway.dart';

class const VpcNatGatewayEgress({
  /// Set of public gateway IPs
  final pulumi.Input<List<VpcNatGatewayEgressPublicGateway>?>? publicGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcNatGatewayEgressPublicGateway>,
            List<Map<String, dynamic>>
          >(
            publicGateways,
            (value) =>
                pulumi.Input.encodeList<
                  VpcNatGatewayEgressPublicGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicGateways: pulumi.decodeOptionalInput(
        map['publicGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          VpcNatGatewayEgressPublicGateway.fromMap,
        ),
      ),
    );
  }
}
