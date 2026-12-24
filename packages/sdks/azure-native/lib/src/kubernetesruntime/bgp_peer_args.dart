// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetesruntime_bgp_peer_args_doc}
/// The set of arguments for BgpPeer.
/// {@endtemplate}
/// {@macro pulumi_kubernetesruntime_bgp_peer_args_doc}
class const BgpPeerArgs({
  /// The name of the BgpPeer
  final pulumi.Input<String?>? bgpPeerName,

  /// My ASN
  required final pulumi.Input<int> myAsn,

  /// Peer Address
  required final pulumi.Input<String> peerAddress,

  /// Peer ASN
  required final pulumi.Input<int> peerAsn,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpPeerName': ?bgpPeerName,
      'myAsn': myAsn,
      'peerAddress': peerAddress,
      'peerAsn': peerAsn,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpPeerName: pulumi.decodeOptionalInput(
        map['bgpPeerName'],
        pulumi.decodeString,
      ),
      myAsn: pulumi.decodeInput(map['myAsn'], pulumi.decodeInt),
      peerAddress: pulumi.decodeInput(map['peerAddress'], pulumi.decodeString),
      peerAsn: pulumi.decodeInput(map['peerAsn'], pulumi.decodeInt),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
