// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TransitGatewayPeering resources.
class const TransitGatewayPeeringState({
  /// Peering ARN.
  final pulumi.Input<String?>? arn,

  /// ARN of the core network.
  final pulumi.Input<String?>? coreNetworkArn,

  /// ID of a core network.
  final pulumi.Input<String?>? coreNetworkId,

  /// Edge location for the peer.
  final pulumi.Input<String?>? edgeLocation,

  /// ID of the account owner.
  final pulumi.Input<String?>? ownerAccountId,

  /// Type of peering. This will be `TRANSIT_GATEWAY`.
  final pulumi.Input<String?>? peeringType,

  /// Resource ARN of the peer.
  final pulumi.Input<String?>? resourceArn,

  /// Key-value tags for the peering. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of the transit gateway for the peering request.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? transitGatewayArn,

  /// ID of the transit gateway peering attachment.
  final pulumi.Input<String?>? transitGatewayPeeringAttachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'coreNetworkArn': ?coreNetworkArn,
      'coreNetworkId': ?coreNetworkId,
      'edgeLocation': ?edgeLocation,
      'ownerAccountId': ?ownerAccountId,
      'peeringType': ?peeringType,
      'resourceArn': ?resourceArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'transitGatewayArn': ?transitGatewayArn,
      'transitGatewayPeeringAttachmentId': ?transitGatewayPeeringAttachmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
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
      peeringType: pulumi.decodeOptionalInput(
        map['peeringType'],
        pulumi.decodeString,
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayArn: pulumi.decodeOptionalInput(
        map['transitGatewayArn'],
        pulumi.decodeString,
      ),
      transitGatewayPeeringAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayPeeringAttachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
