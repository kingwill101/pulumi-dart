// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connect_peer_filter.dart';

/// Result data returned by getConnectPeer.
class const GetConnectPeerResult({
  /// EC2 Transit Gateway Connect Peer ARN
  final String? arn,

  /// BGP ASN number assigned customer device
  final String? bgpAsn,

  /// The IP address assigned to customer device, which is used as BGP IP address.
  final String? bgpPeerAddress,

  /// The IP addresses assigned to Transit Gateway, which are used as BGP IP addresses.
  final List<String>? bgpTransitGatewayAddresses,
  final List<GetConnectPeerFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// CIDR blocks that will be used for addressing within the tunnel.
  final List<String>? insideCidrBlocks,

  /// IP addressed assigned to customer device, which is used as tunnel endpoint
  final String? peerAddress,
  final String? region,

  /// Key-value tags for the EC2 Transit Gateway Connect Peer
  final Map<String, String>? tags,

  /// The IP address assigned to Transit Gateway, which is used as tunnel endpoint.
  final String? transitGatewayAddress,

  /// The Transit Gateway Connect
  final String? transitGatewayAttachmentId,
  final String? transitGatewayConnectPeerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bgpAsn': ?bgpAsn,
      'bgpPeerAddress': ?bgpPeerAddress,
      'bgpTransitGatewayAddresses': ?bgpTransitGatewayAddresses,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetConnectPeerFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'insideCidrBlocks': ?insideCidrBlocks,
      'peerAddress': ?peerAddress,
      'region': ?region,
      'tags': ?tags,
      'transitGatewayAddress': ?transitGatewayAddress,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'transitGatewayConnectPeerId': ?transitGatewayConnectPeerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      bgpAsn: pulumi.decodeOptional(map['bgpAsn'], pulumi.decodeString),
      bgpPeerAddress: pulumi.decodeOptional(
        map['bgpPeerAddress'],
        pulumi.decodeString,
      ),
      bgpTransitGatewayAddresses: pulumi.decodeOptional(
        map['bgpTransitGatewayAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetConnectPeerFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      insideCidrBlocks: pulumi.decodeOptional(
        map['insideCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peerAddress: pulumi.decodeOptional(
        map['peerAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayAddress: pulumi.decodeOptional(
        map['transitGatewayAddress'],
        pulumi.decodeString,
      ),
      transitGatewayAttachmentId: pulumi.decodeOptional(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayConnectPeerId: pulumi.decodeOptional(
        map['transitGatewayConnectPeerId'],
        pulumi.decodeString,
      ),
    );
  }
}
