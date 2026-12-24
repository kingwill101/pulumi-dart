// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpn_attachment_filter.dart';

/// Result data returned by getVpnAttachment.
class const GetVpnAttachmentResult({
  final List<GetVpnAttachmentFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Key-value tags for the EC2 Transit Gateway VPN Attachment
  final Map<String, String>? tags,
  final String? transitGatewayId,
  final String? vpnConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpnAttachmentFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'region': ?region,
      'tags': ?tags,
      'transitGatewayId': ?transitGatewayId,
      'vpnConnectionId': ?vpnConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpnAttachmentFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpnConnectionId: pulumi.decodeOptional(
        map['vpnConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
