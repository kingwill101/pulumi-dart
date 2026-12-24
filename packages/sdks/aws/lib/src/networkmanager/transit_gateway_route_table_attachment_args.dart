// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_transit_gateway_route_table_attachment_transit_gateway_route_table_attachment_args_doc}
/// The set of arguments for TransitGatewayRouteTableAttachment.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_transit_gateway_route_table_attachment_transit_gateway_route_table_attachment_args_doc}
class const TransitGatewayRouteTableAttachmentArgs({
  /// ID of the peer for the attachment.
  required final pulumi.Input<String> peeringId,

  /// Routing policy label to apply to the Transit Gateway route table attachment for traffic routing decisions. Maximum length of 256 characters. Changing this value will force recreation of the resource.
  final pulumi.Input<String?>? routingPolicyLabel,

  /// Key-value tags for the attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARN of the transit gateway route table for the attachment.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> transitGatewayRouteTableArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peeringId': peeringId,
      'routingPolicyLabel': ?routingPolicyLabel,
      'tags': ?tags,
      'transitGatewayRouteTableArn': transitGatewayRouteTableArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peeringId: pulumi.decodeInput(map['peeringId'], pulumi.decodeString),
      routingPolicyLabel: pulumi.decodeOptionalInput(
        map['routingPolicyLabel'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayRouteTableArn: pulumi.decodeInput(
        map['transitGatewayRouteTableArn'],
        pulumi.decodeString,
      ),
    );
  }
}
