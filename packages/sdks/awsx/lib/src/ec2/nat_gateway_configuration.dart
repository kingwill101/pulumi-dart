// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_strategy.dart';

/// Configuration for NAT Gateways.
class const NatGatewayConfiguration({
  /// A list of EIP allocation IDs to assign to the NAT Gateways. Optional. If specified, the number of supplied values must match the chosen strategy (either one, or the number of availability zones).
  final pulumi.Input<List<String>?>? elasticIpAllocationIds,

  /// The strategy for deploying NAT Gateways.
  required final pulumi.Input<NatGatewayStrategy> strategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticIpAllocationIds': ?elasticIpAllocationIds,
      'strategy': pulumi.Input.mapInputValue<NatGatewayStrategy, String>(
        strategy,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticIpAllocationIds: pulumi.decodeOptionalInput(
        map['elasticIpAllocationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      strategy: pulumi.decodeEnumInput(
        map['strategy'],
        NatGatewayStrategy.fromValue,
      ),
    );
  }
}
