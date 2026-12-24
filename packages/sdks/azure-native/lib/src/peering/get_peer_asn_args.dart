// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_get_peer_asn_args_doc}
/// Arguments for getPeerAsn.
/// {@endtemplate}
/// {@macro pulumi_peering_get_peer_asn_args_doc}
class const GetPeerAsnArgs({
  /// The peer ASN name.
  required final pulumi.Input<String> peerAsnName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'peerAsnName': peerAsnName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peerAsnName: pulumi.decodeInput(map['peerAsnName'], pulumi.decodeString),
    );
  }
}
