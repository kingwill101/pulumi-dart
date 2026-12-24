// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TransitGatewayRouteTableAttachment resources.
class const TransitGatewayRouteTableAttachmentState({
  /// Attachment ARN.
  final pulumi.Input<String?>? arn,

  /// Policy rule number associated with the attachment.
  final pulumi.Input<int?>? attachmentPolicyRuleNumber,

  /// Type of attachment.
  final pulumi.Input<String?>? attachmentType,

  /// ARN of the core network.
  final pulumi.Input<String?>? coreNetworkArn,

  /// ID of the core network.
  final pulumi.Input<String?>? coreNetworkId,

  /// Edge location for the peer.
  final pulumi.Input<String?>? edgeLocation,

  /// ID of the attachment account owner.
  final pulumi.Input<String?>? ownerAccountId,

  /// ID of the peer for the attachment.
  final pulumi.Input<String?>? peeringId,

  /// Attachment resource ARN.
  final pulumi.Input<String?>? resourceArn,

  /// Routing policy label to apply to the Transit Gateway route table attachment for traffic routing decisions. Maximum length of 256 characters. Changing this value will force recreation of the resource.
  final pulumi.Input<String?>? routingPolicyLabel,

  /// Name of the segment attachment.
  final pulumi.Input<String?>? segmentName,

  /// State of the attachment.
  final pulumi.Input<String?>? state,

  /// Key-value tags for the attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of the transit gateway route table for the attachment.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? transitGatewayRouteTableArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachmentPolicyRuleNumber': ?attachmentPolicyRuleNumber,
      'attachmentType': ?attachmentType,
      'coreNetworkArn': ?coreNetworkArn,
      'coreNetworkId': ?coreNetworkId,
      'edgeLocation': ?edgeLocation,
      'ownerAccountId': ?ownerAccountId,
      'peeringId': ?peeringId,
      'resourceArn': ?resourceArn,
      'routingPolicyLabel': ?routingPolicyLabel,
      'segmentName': ?segmentName,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'transitGatewayRouteTableArn': ?transitGatewayRouteTableArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attachmentPolicyRuleNumber: pulumi.decodeOptionalInput(
        map['attachmentPolicyRuleNumber'],
        pulumi.decodeInt,
      ),
      attachmentType: pulumi.decodeOptionalInput(
        map['attachmentType'],
        pulumi.decodeString,
      ),
      coreNetworkArn: pulumi.decodeOptionalInput(
        map['coreNetworkArn'],
        pulumi.decodeString,
      ),
      coreNetworkId: pulumi.decodeOptionalInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      edgeLocation: pulumi.decodeOptionalInput(
        map['edgeLocation'],
        pulumi.decodeString,
      ),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      peeringId: pulumi.decodeOptionalInput(
        map['peeringId'],
        pulumi.decodeString,
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      routingPolicyLabel: pulumi.decodeOptionalInput(
        map['routingPolicyLabel'],
        pulumi.decodeString,
      ),
      segmentName: pulumi.decodeOptionalInput(
        map['segmentName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayRouteTableArn: pulumi.decodeOptionalInput(
        map['transitGatewayRouteTableArn'],
        pulumi.decodeString,
      ),
    );
  }
}
