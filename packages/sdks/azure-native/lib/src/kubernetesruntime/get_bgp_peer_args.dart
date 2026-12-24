// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetesruntime_get_bgp_peer_args_doc}
/// Arguments for getBgpPeer.
/// {@endtemplate}
/// {@macro pulumi_kubernetesruntime_get_bgp_peer_args_doc}
class const GetBgpPeerArgs({
  /// The name of the BgpPeer
  required final pulumi.Input<String> bgpPeerName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpPeerName': bgpPeerName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpPeerName: pulumi.decodeInput(map['bgpPeerName'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
