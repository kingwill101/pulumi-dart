// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subnet_dhcp_address_range.dart';

/// Result data returned by getSubnet.
class const GetSubnetResult({
  final String? createTime,
  final List<GetSubnetDhcpAddressRange>? dhcpAddressRanges,
  final String? gatewayId,
  final String? gatewayIp,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipCidrRange,
  final String? name,
  final String? parent,
  final bool? standardConfig,
  final String? state,
  final String? type,
  final String? uid,
  final String? updateTime,
  final int? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dhcpAddressRanges': ?switch (dhcpAddressRanges) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubnetDhcpAddressRange,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'gatewayId': ?gatewayId,
      'gatewayIp': ?gatewayIp,
      'id': ?id,
      'ipCidrRange': ?ipCidrRange,
      'name': ?name,
      'parent': ?parent,
      'standardConfig': ?standardConfig,
      'state': ?state,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dhcpAddressRanges: pulumi.decodeOptional(
        map['dhcpAddressRanges'],
        (value) =>
            pulumi.decodeObjectList(value, GetSubnetDhcpAddressRange.fromMap),
      ),
      gatewayId: pulumi.decodeOptional(map['gatewayId'], pulumi.decodeString),
      gatewayIp: pulumi.decodeOptional(map['gatewayIp'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipCidrRange: pulumi.decodeOptional(
        map['ipCidrRange'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      standardConfig: pulumi.decodeOptional(
        map['standardConfig'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vlanId: pulumi.decodeOptional(map['vlanId'], pulumi.decodeInt),
    );
  }
}
