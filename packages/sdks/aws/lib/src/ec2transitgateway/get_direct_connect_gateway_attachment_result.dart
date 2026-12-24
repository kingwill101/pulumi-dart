// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_direct_connect_gateway_attachment_filter.dart';

/// Result data returned by getDirectConnectGatewayAttachment.
class const GetDirectConnectGatewayAttachmentResult({
  /// ARN of the attachment.
  final String? arn,
  final String? dxGatewayId,
  final List<GetDirectConnectGatewayAttachmentFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Key-value tags for the EC2 Transit Gateway Attachment.
  final Map<String, String>? tags,
  final String? transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dxGatewayId': ?dxGatewayId,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDirectConnectGatewayAttachmentFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'region': ?region,
      'tags': ?tags,
      'transitGatewayId': ?transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      dxGatewayId: pulumi.decodeOptional(
        map['dxGatewayId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectConnectGatewayAttachmentFilter.fromMap,
        ),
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
    );
  }
}
