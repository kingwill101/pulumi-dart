// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_peer_bgp_options.dart';

/// {@template pulumi_networkmanager_connect_peer_connect_peer_args_doc}
/// The set of arguments for ConnectPeer.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_connect_peer_connect_peer_args_doc}
class const ConnectPeerArgs({
  /// Connect peer BGP options. See bgpOptions for more information.
  final pulumi.Input<ConnectPeerBgpOptions?>? bgpOptions,

  /// ID of the connection attachment.
  required final pulumi.Input<String> connectAttachmentId,

  /// Connect peer core network address.
  final pulumi.Input<String?>? coreNetworkAddress,

  /// Inside IP addresses used for BGP peering. Required when the Connect attachment protocol is `GRE`. See `aws.networkmanager.ConnectAttachment` for details.
  final pulumi.Input<List<String>?>? insideCidrBlocks,

  /// Connect peer address.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> peerAddress,

  /// Subnet ARN for the Connect peer. Required when the Connect attachment protocol is `NO_ENCAP`. See `aws.networkmanager.ConnectAttachment` for details.
  final pulumi.Input<String?>? subnetArn,

  /// Key-value tags for the attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectPeerBgpOptions,
            Map<String, dynamic>
          >(bgpOptions, (value) => value.toMap()),
      'connectAttachmentId': connectAttachmentId,
      'coreNetworkAddress': ?coreNetworkAddress,
      'insideCidrBlocks': ?insideCidrBlocks,
      'peerAddress': peerAddress,
      'subnetArn': ?subnetArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpOptions: pulumi.decodeOptionalObjectInput(
        map['bgpOptions'],
        ConnectPeerBgpOptions.fromMap,
      ),
      connectAttachmentId: pulumi.decodeInput(
        map['connectAttachmentId'],
        pulumi.decodeString,
      ),
      coreNetworkAddress: pulumi.decodeOptionalInput(
        map['coreNetworkAddress'],
        pulumi.decodeString,
      ),
      insideCidrBlocks: pulumi.decodeOptionalInput(
        map['insideCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peerAddress: pulumi.decodeInput(map['peerAddress'], pulumi.decodeString),
      subnetArn: pulumi.decodeOptionalInput(
        map['subnetArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
