// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_peering_connection_filter.dart';

/// {@template pulumi_ec2_get_vpc_peering_connection_get_vpc_peering_connection_args_doc}
/// Arguments for getVpcPeeringConnection.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_vpc_peering_connection_get_vpc_peering_connection_args_doc}
class const GetVpcPeeringConnectionArgs({
  /// Primary CIDR block of the requester VPC of the specific VPC Peering Connection to retrieve.
  final pulumi.Input<String?>? cidrBlock,

  /// Custom filter block as described below.
  final pulumi.Input<List<GetVpcPeeringConnectionFilter>?>? filters,

  /// ID of the specific VPC Peering Connection to retrieve.
  final pulumi.Input<String?>? id,

  /// AWS account ID of the owner of the requester VPC of the specific VPC Peering Connection to retrieve.
  final pulumi.Input<String?>? ownerId,

  /// Primary CIDR block of the accepter VPC of the specific VPC Peering Connection to retrieve.
  final pulumi.Input<String?>? peerCidrBlock,

  /// AWS account ID of the owner of the accepter VPC of the specific VPC Peering Connection to retrieve.
  final pulumi.Input<String?>? peerOwnerId,

  /// ID of the accepter VPC of the specific VPC Peering Connection to retrieve.
  final pulumi.Input<String?>? peerVpcId,

  /// Status of the specific VPC Peering Connection to retrieve.
  final pulumi.Input<String?>? status,

  /// Map of tags, each pair of which must exactly match a pair on the desired VPC Peering Connection.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the requester VPC of the specific VPC Peering Connection to retrieve.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': ?cidrBlock,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVpcPeeringConnectionFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpcPeeringConnectionFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'ownerId': ?ownerId,
      'peerCidrBlock': ?peerCidrBlock,
      'peerOwnerId': ?peerOwnerId,
      'peerVpcId': ?peerVpcId,
      'status': ?status,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcPeeringConnectionFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      peerCidrBlock: pulumi.decodeOptionalInput(
        map['peerCidrBlock'],
        pulumi.decodeString,
      ),
      peerOwnerId: pulumi.decodeOptionalInput(
        map['peerOwnerId'],
        pulumi.decodeString,
      ),
      peerVpcId: pulumi.decodeOptionalInput(
        map['peerVpcId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
