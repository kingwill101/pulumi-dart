// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_local_gateway_virtual_interface_filter.dart';

/// Result data returned by getLocalGatewayVirtualInterface.
class const GetLocalGatewayVirtualInterfaceResult({
  final List<GetLocalGatewayVirtualInterfaceFilter>? filters,
  final String? id,

  /// Local address.
  final String? localAddress,

  /// Border Gateway Protocol (BGP) Autonomous System Number (ASN) of the EC2 Local Gateway.
  final int? localBgpAsn,

  /// Identifier of the EC2 Local Gateway.
  final String? localGatewayId,

  /// Identifier of the EC2 Local Gateway Virtual Interface Group.
  final String? localGatewayVirtualInterfaceGroupId,
  final List<String>? localGatewayVirtualInterfaceIds,

  /// Identifier of the Outpost LAG.
  final String? outpostLagId,

  /// Peer address.
  final String? peerAddress,

  /// Border Gateway Protocol (BGP) Autonomous System Number (ASN) of the peer.
  final int? peerBgpAsn,
  final String? region,
  final Map<String, String>? tags,

  /// Virtual Local Area Network.
  final int? vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLocalGatewayVirtualInterfaceFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'localAddress': ?localAddress,
      'localBgpAsn': ?localBgpAsn,
      'localGatewayId': ?localGatewayId,
      'localGatewayVirtualInterfaceGroupId':
          ?localGatewayVirtualInterfaceGroupId,
      'localGatewayVirtualInterfaceIds': ?localGatewayVirtualInterfaceIds,
      'outpostLagId': ?outpostLagId,
      'peerAddress': ?peerAddress,
      'peerBgpAsn': ?peerBgpAsn,
      'region': ?region,
      'tags': ?tags,
      'vlan': ?vlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLocalGatewayVirtualInterfaceFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localAddress: pulumi.decodeOptional(
        map['localAddress'],
        pulumi.decodeString,
      ),
      localBgpAsn: pulumi.decodeOptional(map['localBgpAsn'], pulumi.decodeInt),
      localGatewayId: pulumi.decodeOptional(
        map['localGatewayId'],
        pulumi.decodeString,
      ),
      localGatewayVirtualInterfaceGroupId: pulumi.decodeOptional(
        map['localGatewayVirtualInterfaceGroupId'],
        pulumi.decodeString,
      ),
      localGatewayVirtualInterfaceIds: pulumi.decodeOptional(
        map['localGatewayVirtualInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outpostLagId: pulumi.decodeOptional(
        map['outpostLagId'],
        pulumi.decodeString,
      ),
      peerAddress: pulumi.decodeOptional(
        map['peerAddress'],
        pulumi.decodeString,
      ),
      peerBgpAsn: pulumi.decodeOptional(map['peerBgpAsn'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vlan: pulumi.decodeOptional(map['vlan'], pulumi.decodeInt),
    );
  }
}
