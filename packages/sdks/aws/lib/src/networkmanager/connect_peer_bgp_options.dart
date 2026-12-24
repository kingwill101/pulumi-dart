// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectPeerBgpOptions({
  /// Peer ASN. Supports 2-byte and 4-byte ASNs (1 to 4294967295).
  final pulumi.Input<String?>? peerAsn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'peerAsn': ?peerAsn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peerAsn: pulumi.decodeOptionalInput(map['peerAsn'], pulumi.decodeString),
    );
  }
}
