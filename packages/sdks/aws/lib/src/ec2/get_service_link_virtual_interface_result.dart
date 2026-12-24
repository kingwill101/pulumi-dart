// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_link_virtual_interface_filter.dart';

/// Result data returned by getServiceLinkVirtualInterface.
class const GetServiceLinkVirtualInterfaceResult({
  /// ARN of the Service Link Virtual Interface.
  final String? arn,

  /// Current state of the Service Link Virtual Interface.
  final String? configurationState,
  final List<GetServiceLinkVirtualInterfaceFilter>? filters,
  final String? id,

  /// IPv4 address assigned to the local gateway virtual interface on the Outpost side.
  final String? localAddress,

  /// Outpost ARN for the Service Link Virtual Interface.
  final String? outpostArn,

  /// Outpost ID for the Service Link Virtual Interface.
  final String? outpostId,

  /// Link aggregation group (LAG) ID for the Service Link Virtual Interface.
  final String? outpostLagId,

  /// ID of the AWS account that owns the Service Link Virtual Interface.
  final String? ownerId,

  /// IPv4 peer address for the Service Link Virtual Interface.
  final String? peerAddress,

  /// BGP Autonomous System Number (ASN) of the peer.
  final int? peerBgpAsn,
  final String? region,

  /// Key-value map of resource tags.
  final Map<String, String>? tags,

  /// Virtual Local Area Network.
  final int? vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configurationState': ?configurationState,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceLinkVirtualInterfaceFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'localAddress': ?localAddress,
      'outpostArn': ?outpostArn,
      'outpostId': ?outpostId,
      'outpostLagId': ?outpostLagId,
      'ownerId': ?ownerId,
      'peerAddress': ?peerAddress,
      'peerBgpAsn': ?peerBgpAsn,
      'region': ?region,
      'tags': ?tags,
      'vlan': ?vlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceLinkVirtualInterfaceFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localAddress: pulumi.decodeOptional(
        map['localAddress'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptional(map['outpostArn'], pulumi.decodeString),
      outpostId: pulumi.decodeOptional(map['outpostId'], pulumi.decodeString),
      outpostLagId: pulumi.decodeOptional(
        map['outpostLagId'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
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
