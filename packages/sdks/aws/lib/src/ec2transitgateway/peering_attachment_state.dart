// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'peering_attachment_options.dart';

/// Input properties used for looking up and filtering PeeringAttachment resources.
class const PeeringAttachmentState({
  /// ARN of the attachment.
  final pulumi.Input<String?>? arn,

  /// Block describing whether dynamic routing is enabled or disabled for the transit gateway peering request. If not configured, the value is populated from the API. See options below for more details!
  final pulumi.Input<PeeringAttachmentOptions?>? options,

  /// Account ID of EC2 Transit Gateway to peer with. Defaults to the account ID the AWS provider is currently connected to.
  final pulumi.Input<String?>? peerAccountId,

  /// Region of EC2 Transit Gateway to peer with.
  final pulumi.Input<String?>? peerRegion,

  /// Identifier of EC2 Transit Gateway to peer with.
  final pulumi.Input<String?>? peerTransitGatewayId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<String?>? state,

  /// Key-value tags for the EC2 Transit Gateway Peering Attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Identifier of EC2 Transit Gateway.
  final pulumi.Input<String?>? transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            PeeringAttachmentOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'peerAccountId': ?peerAccountId,
      'peerRegion': ?peerRegion,
      'peerTransitGatewayId': ?peerTransitGatewayId,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'transitGatewayId': ?transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        PeeringAttachmentOptions.fromMap,
      ),
      peerAccountId: pulumi.decodeOptionalInput(
        map['peerAccountId'],
        pulumi.decodeString,
      ),
      peerRegion: pulumi.decodeOptionalInput(
        map['peerRegion'],
        pulumi.decodeString,
      ),
      peerTransitGatewayId: pulumi.decodeOptionalInput(
        map['peerTransitGatewayId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
