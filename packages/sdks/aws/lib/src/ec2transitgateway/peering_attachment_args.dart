// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'peering_attachment_options.dart';

/// {@template pulumi_ec2transitgateway_peering_attachment_peering_attachment_args_doc}
/// The set of arguments for PeeringAttachment.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_peering_attachment_peering_attachment_args_doc}
class const PeeringAttachmentArgs({
  /// Block describing whether dynamic routing is enabled or disabled for the transit gateway peering request. If not configured, the value is populated from the API. See options below for more details!
  final pulumi.Input<PeeringAttachmentOptions?>? options,

  /// Account ID of EC2 Transit Gateway to peer with. Defaults to the account ID the AWS provider is currently connected to.
  final pulumi.Input<String?>? peerAccountId,

  /// Region of EC2 Transit Gateway to peer with.
  required final pulumi.Input<String> peerRegion,

  /// Identifier of EC2 Transit Gateway to peer with.
  required final pulumi.Input<String> peerTransitGatewayId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the EC2 Transit Gateway Peering Attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier of EC2 Transit Gateway.
  required final pulumi.Input<String> transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            PeeringAttachmentOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'peerAccountId': ?peerAccountId,
      'peerRegion': peerRegion,
      'peerTransitGatewayId': peerTransitGatewayId,
      'region': ?region,
      'tags': ?tags,
      'transitGatewayId': transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        PeeringAttachmentOptions.fromMap,
      ),
      peerAccountId: pulumi.decodeOptionalInput(
        map['peerAccountId'],
        pulumi.decodeString,
      ),
      peerRegion: pulumi.decodeInput(map['peerRegion'], pulumi.decodeString),
      peerTransitGatewayId: pulumi.decodeInput(
        map['peerTransitGatewayId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
