// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_nat_gateway_egress.dart';
import 'get_vpc_nat_gateway_vpc.dart';

/// Result data returned by getVpcNatGateway.
class const GetVpcNatGatewayResult({
  final String? createdAt,
  final List<GetVpcNatGatewayEgress>? egresses,
  final int? icmpTimeoutSeconds,
  final String? id,
  final String? name,
  final String? projectId,
  final String? region,
  final int? size,
  final String? state,
  final int? tcpTimeoutSeconds,
  final String? type,
  final int? udpTimeoutSeconds,
  final String? updatedAt,
  final List<GetVpcNatGatewayVpc>? vpcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'egresses': ?switch (egresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcNatGatewayEgress, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'icmpTimeoutSeconds': ?icmpTimeoutSeconds,
      'id': ?id,
      'name': ?name,
      'projectId': ?projectId,
      'region': ?region,
      'size': ?size,
      'state': ?state,
      'tcpTimeoutSeconds': ?tcpTimeoutSeconds,
      'type': ?type,
      'udpTimeoutSeconds': ?udpTimeoutSeconds,
      'updatedAt': ?updatedAt,
      'vpcs': ?switch (vpcs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcNatGatewayVpc, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      egresses: pulumi.decodeOptional(
        map['egresses'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcNatGatewayEgress.fromMap),
      ),
      icmpTimeoutSeconds: pulumi.decodeOptional(
        map['icmpTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tcpTimeoutSeconds: pulumi.decodeOptional(
        map['tcpTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      udpTimeoutSeconds: pulumi.decodeOptional(
        map['udpTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      vpcs: pulumi.decodeOptional(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(value, GetVpcNatGatewayVpc.fromMap),
      ),
    );
  }
}
