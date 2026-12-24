// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_peering_connection_cidr_block_set.dart';
import 'get_vpc_peering_connection_filter.dart';
import 'get_vpc_peering_connection_ipv6_cidr_block_set.dart';
import 'get_vpc_peering_connection_peer_cidr_block_set.dart';
import 'get_vpc_peering_connection_peer_ipv6_cidr_block_set.dart';

/// Result data returned by getVpcPeeringConnection.
class const GetVpcPeeringConnectionResult({
  /// Configuration block that describes [VPC Peering Connection](https://docs.aws.amazon.com/vpc/latest/peering/what-is-vpc-peering.html) options set for the accepter VPC. The map contains `allowRemoteVpcDnsResolution`, which is whether a local VPC can resolve public DNS hostnames to private IP addresses when queried from instances in a peer VPC.
  final Map<String, bool>? accepter,

  /// CIDR block associated to the VPC of the specific VPC Peering Connection.
  final String? cidrBlock,

  /// List of objects with IPv4 CIDR blocks of the requester VPC. See `cidrBlockSet` Block below.
  final List<GetVpcPeeringConnectionCidrBlockSet>? cidrBlockSets,
  final List<GetVpcPeeringConnectionFilter>? filters,
  final String? id,

  /// List of objects with IPv6 CIDR blocks of the requester VPC. See `ipv6CidrBlockSet` Block below.
  final List<GetVpcPeeringConnectionIpv6CidrBlockSet>? ipv6CidrBlockSets,
  final String? ownerId,
  final String? peerCidrBlock,

  /// List of objects with IPv4 CIDR blocks of the accepter VPC. See `peerCidrBlockSet` Block below.
  final List<GetVpcPeeringConnectionPeerCidrBlockSet>? peerCidrBlockSets,

  /// List of objects with IPv6 CIDR blocks of the accepter VPC. See `peerIpv6CidrBlockSet` Block below.
  final List<GetVpcPeeringConnectionPeerIpv6CidrBlockSet>?
  peerIpv6CidrBlockSets,
  final String? peerOwnerId,

  /// Region of the accepter VPC.
  final String? peerRegion,
  final String? peerVpcId,

  /// (**Deprecated**) Region of the requester VPC. Use `requesterRegion` instead.
  final String? region,

  /// Configuration block that describes [VPC Peering Connection](https://docs.aws.amazon.com/vpc/latest/peering/what-is-vpc-peering.html) options set for the requester VPC. The map contains `allowRemoteVpcDnsResolution`, which is whether a local VPC can resolve public DNS hostnames to private IP addresses when queried from instances in a peer VPC.
  final Map<String, bool>? requester,

  /// Region of the requester VPC.
  final String? requesterRegion,
  final String? status,
  final Map<String, String>? tags,
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accepter': ?accepter,
      'cidrBlock': ?cidrBlock,
      'cidrBlockSets': ?switch (cidrBlockSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcPeeringConnectionCidrBlockSet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcPeeringConnectionFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ipv6CidrBlockSets': ?switch (ipv6CidrBlockSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcPeeringConnectionIpv6CidrBlockSet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ownerId': ?ownerId,
      'peerCidrBlock': ?peerCidrBlock,
      'peerCidrBlockSets': ?switch (peerCidrBlockSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcPeeringConnectionPeerCidrBlockSet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'peerIpv6CidrBlockSets': ?switch (peerIpv6CidrBlockSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcPeeringConnectionPeerIpv6CidrBlockSet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'peerOwnerId': ?peerOwnerId,
      'peerRegion': ?peerRegion,
      'peerVpcId': ?peerVpcId,
      'region': ?region,
      'requester': ?requester,
      'requesterRegion': ?requesterRegion,
      'status': ?status,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accepter: pulumi.decodeOptional(
        map['accepter'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      cidrBlock: pulumi.decodeOptional(map['cidrBlock'], pulumi.decodeString),
      cidrBlockSets: pulumi.decodeOptional(
        map['cidrBlockSets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcPeeringConnectionCidrBlockSet.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcPeeringConnectionFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv6CidrBlockSets: pulumi.decodeOptional(
        map['ipv6CidrBlockSets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcPeeringConnectionIpv6CidrBlockSet.fromMap,
        ),
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      peerCidrBlock: pulumi.decodeOptional(
        map['peerCidrBlock'],
        pulumi.decodeString,
      ),
      peerCidrBlockSets: pulumi.decodeOptional(
        map['peerCidrBlockSets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcPeeringConnectionPeerCidrBlockSet.fromMap,
        ),
      ),
      peerIpv6CidrBlockSets: pulumi.decodeOptional(
        map['peerIpv6CidrBlockSets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcPeeringConnectionPeerIpv6CidrBlockSet.fromMap,
        ),
      ),
      peerOwnerId: pulumi.decodeOptional(
        map['peerOwnerId'],
        pulumi.decodeString,
      ),
      peerRegion: pulumi.decodeOptional(map['peerRegion'], pulumi.decodeString),
      peerVpcId: pulumi.decodeOptional(map['peerVpcId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requester: pulumi.decodeOptional(
        map['requester'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      requesterRegion: pulumi.decodeOptional(
        map['requesterRegion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
