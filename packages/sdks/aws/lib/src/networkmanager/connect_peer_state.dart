// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_peer_bgp_options.dart';
import 'connect_peer_configuration.dart';

/// Input properties used for looking up and filtering ConnectPeer resources.
class const ConnectPeerState({
  /// ARN of the Connect peer.
  final pulumi.Input<String?>? arn,

  /// Connect peer BGP options. See bgpOptions for more information.
  final pulumi.Input<ConnectPeerBgpOptions?>? bgpOptions,

  /// Configuration of the Connect peer. See `configuration` Block for details.
  final pulumi.Input<List<ConnectPeerConfiguration>?>? configurations,

  /// ID of the connection attachment.
  final pulumi.Input<String?>? connectAttachmentId,

  /// ID of the Connect peer.
  final pulumi.Input<String?>? connectPeerId,

  /// Connect peer core network address.
  final pulumi.Input<String?>? coreNetworkAddress,

  /// ID of a core network.
  final pulumi.Input<String?>? coreNetworkId,

  /// Timestamp when the Connect peer was created.
  final pulumi.Input<String?>? createdAt,

  /// Region where the peer is located.
  final pulumi.Input<String?>? edgeLocation,

  /// Inside IP addresses used for BGP peering. Required when the Connect attachment protocol is `GRE`. See `aws.networkmanager.ConnectAttachment` for details.
  final pulumi.Input<List<String>?>? insideCidrBlocks,

  /// Connect peer address.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? peerAddress,

  /// State of the Connect peer.
  final pulumi.Input<String?>? state,

  /// Subnet ARN for the Connect peer. Required when the Connect attachment protocol is `NO_ENCAP`. See `aws.networkmanager.ConnectAttachment` for details.
  final pulumi.Input<String?>? subnetArn,

  /// Key-value tags for the attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bgpOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectPeerBgpOptions,
            Map<String, dynamic>
          >(bgpOptions, (value) => value.toMap()),
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectPeerConfiguration>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectPeerConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectAttachmentId': ?connectAttachmentId,
      'connectPeerId': ?connectPeerId,
      'coreNetworkAddress': ?coreNetworkAddress,
      'coreNetworkId': ?coreNetworkId,
      'createdAt': ?createdAt,
      'edgeLocation': ?edgeLocation,
      'insideCidrBlocks': ?insideCidrBlocks,
      'peerAddress': ?peerAddress,
      'state': ?state,
      'subnetArn': ?subnetArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bgpOptions: pulumi.decodeOptionalObjectInput(
        map['bgpOptions'],
        ConnectPeerBgpOptions.fromMap,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectPeerConfiguration.fromMap),
      ),
      connectAttachmentId: pulumi.decodeOptionalInput(
        map['connectAttachmentId'],
        pulumi.decodeString,
      ),
      connectPeerId: pulumi.decodeOptionalInput(
        map['connectPeerId'],
        pulumi.decodeString,
      ),
      coreNetworkAddress: pulumi.decodeOptionalInput(
        map['coreNetworkAddress'],
        pulumi.decodeString,
      ),
      coreNetworkId: pulumi.decodeOptionalInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      edgeLocation: pulumi.decodeOptionalInput(
        map['edgeLocation'],
        pulumi.decodeString,
      ),
      insideCidrBlocks: pulumi.decodeOptionalInput(
        map['insideCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peerAddress: pulumi.decodeOptionalInput(
        map['peerAddress'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subnetArn: pulumi.decodeOptionalInput(
        map['subnetArn'],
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
    );
  }
}
