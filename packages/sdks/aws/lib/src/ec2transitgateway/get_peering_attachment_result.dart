// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_peering_attachment_filter.dart';

/// Result data returned by getPeeringAttachment.
class const GetPeeringAttachmentResult({
  /// ARN of the attachment.
  final String? arn,
  final List<GetPeeringAttachmentFilter>? filters,
  final String? id,

  /// Identifier of the peer AWS account.
  final String? peerAccountId,

  /// Identifier of the peer AWS region.
  final String? peerRegion,

  /// Identifier of the peer EC2 Transit Gateway.
  final String? peerTransitGatewayId,
  final String? region,
  final String? state,
  final Map<String, String>? tags,

  /// Identifier of the local EC2 Transit Gateway.
  final String? transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPeeringAttachmentFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'peerAccountId': ?peerAccountId,
      'peerRegion': ?peerRegion,
      'peerTransitGatewayId': ?peerTransitGatewayId,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'transitGatewayId': ?transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetPeeringAttachmentFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      peerAccountId: pulumi.decodeOptional(
        map['peerAccountId'],
        pulumi.decodeString,
      ),
      peerRegion: pulumi.decodeOptional(map['peerRegion'], pulumi.decodeString),
      peerTransitGatewayId: pulumi.decodeOptional(
        map['peerTransitGatewayId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
