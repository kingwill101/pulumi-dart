// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_direct_connect_gateway_attachment_filter.dart';

/// {@template pulumi_ec2transitgateway_get_direct_connect_gateway_attachment_get_direct_connect_gateway_attachment_args_doc}
/// Arguments for getDirectConnectGatewayAttachment.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_get_direct_connect_gateway_attachment_get_direct_connect_gateway_attachment_args_doc}
class const GetDirectConnectGatewayAttachmentArgs({
  /// Identifier of the Direct Connect Gateway.
  final pulumi.Input<String?>? dxGatewayId,

  /// Configuration block(s) for filtering. Detailed below.
  final pulumi.Input<List<GetDirectConnectGatewayAttachmentFilter>?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags, each pair of which must exactly match a pair on the desired Transit Gateway Direct Connect Gateway Attachment.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier of the EC2 Transit Gateway.
  final pulumi.Input<String?>? transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dxGatewayId': ?dxGatewayId,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDirectConnectGatewayAttachmentFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetDirectConnectGatewayAttachmentFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
      'transitGatewayId': ?transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dxGatewayId: pulumi.decodeOptionalInput(
        map['dxGatewayId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectConnectGatewayAttachmentFilter.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
