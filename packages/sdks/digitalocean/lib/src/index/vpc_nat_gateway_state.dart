// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_nat_gateway_egress.dart';
import 'vpc_nat_gateway_vpc.dart';

/// Input properties used for looking up and filtering VpcNatGateway resources.
class const VpcNatGatewayState({
  /// Created at timestamp for the VPC NAT Gateway.
  final pulumi.Input<String?>? createdAt,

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
  final pulumi.Input<String?>? region,

  /// The size of the VPC NAT Gateway.
  final pulumi.Input<int?>? size,

  /// State of the VPC NAT Gateway
  final pulumi.Input<String?>? state,

  /// The egress timeout value for TCP connections of the VPC NAT Gateway.
  final pulumi.Input<int?>? tcpTimeoutSeconds,

  /// The type of the VPC NAT Gateway.
  final pulumi.Input<String?>? type,

  /// The egress timeout value for UDP connections of the VPC NAT Gateway.
  final pulumi.Input<int?>? udpTimeoutSeconds,

  /// Updated at timestamp for the VPC NAT Gateway.
  final pulumi.Input<String?>? updatedAt,

  /// The ingress VPC configuration of the VPC NAT Gateway, the supported arguments are
  /// documented below.
  final pulumi.Input<List<VpcNatGatewayVpc>?>? vpcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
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
      'region': ?region,
      'size': ?size,
      'state': ?state,
      'tcpTimeoutSeconds': ?tcpTimeoutSeconds,
      'type': ?type,
      'udpTimeoutSeconds': ?udpTimeoutSeconds,
      'updatedAt': ?updatedAt,
      'vpcs':
          ?pulumi.Input.mapOptionalInputValue<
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tcpTimeoutSeconds: pulumi.decodeOptionalInput(
        map['tcpTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      udpTimeoutSeconds: pulumi.decodeOptionalInput(
        map['udpTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      vpcs: pulumi.decodeOptionalInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(value, VpcNatGatewayVpc.fromMap),
      ),
    );
  }
}
