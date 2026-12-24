// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_nat_gateway_egress.dart';
import 'vpc_nat_gateway_vpc.dart';

/// {@template pulumi_index_vpc_nat_gateway_vpc_nat_gateway_args_doc}
/// The set of arguments for VpcNatGateway.
/// {@endtemplate}
/// {@macro pulumi_index_vpc_nat_gateway_vpc_nat_gateway_args_doc}
class const VpcNatGatewayArgs({
  /// Embeds the list of public egresses assigned to the VPC NAT Gateway: resolves as list of
  /// `publicGateways` embedding the reserved `ipv4` addresses.
  final pulumi.Input<List<VpcNatGatewayEgress>?>? egresses,

  /// The egress timeout value for ICMP connections of the VPC NAT Gateway.
  final pulumi.Input<int?>? icmpTimeoutSeconds,

  /// The name of the VPC NAT Gateway.
  final pulumi.Input<String?>? name,

  /// ID of the project to which the VPC NAT Gateway will be assigned.
  final pulumi.Input<String?>? projectId,

  /// The region for the VPC NAT Gateway.
  required final pulumi.Input<String> region,

  /// The size of the VPC NAT Gateway.
  required final pulumi.Input<int> size,

  /// The egress timeout value for TCP connections of the VPC NAT Gateway.
  final pulumi.Input<int?>? tcpTimeoutSeconds,

  /// The type of the VPC NAT Gateway.
  required final pulumi.Input<String> type,

  /// The egress timeout value for UDP connections of the VPC NAT Gateway.
  final pulumi.Input<int?>? udpTimeoutSeconds,

  /// The ingress VPC configuration of the VPC NAT Gateway, the supported arguments are
  /// documented below.
  required final pulumi.Input<List<VpcNatGatewayVpc>> vpcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcNatGatewayEgress>,
            List<Map<String, dynamic>>
          >(
            egresses,
            (value) =>
                pulumi.Input.encodeList<
                  VpcNatGatewayEgress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'icmpTimeoutSeconds': ?icmpTimeoutSeconds,
      'name': ?name,
      'projectId': ?projectId,
      'region': region,
      'size': size,
      'tcpTimeoutSeconds': ?tcpTimeoutSeconds,
      'type': type,
      'udpTimeoutSeconds': ?udpTimeoutSeconds,
      'vpcs':
          pulumi.Input.mapInputValue<
            List<VpcNatGatewayVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) =>
                pulumi.Input.encodeList<VpcNatGatewayVpc, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egresses: pulumi.decodeOptionalInput(
        map['egresses'],
        (value) => pulumi.decodeObjectList(value, VpcNatGatewayEgress.fromMap),
      ),
      icmpTimeoutSeconds: pulumi.decodeOptionalInput(
        map['icmpTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      tcpTimeoutSeconds: pulumi.decodeOptionalInput(
        map['tcpTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      udpTimeoutSeconds: pulumi.decodeOptionalInput(
        map['udpTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      vpcs: pulumi.decodeInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(value, VpcNatGatewayVpc.fromMap),
      ),
    );
  }
}
