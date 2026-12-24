// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouteServerPeerBgpOptions({
  /// Border Gateway Protocol (BGP) Autonomous System Number (ASN) for the appliance. Valid values are from 1 to 4294967295. We recommend using a private ASN in the 64512–65534 (16-bit ASN) or 4200000000–4294967294 (32-bit ASN) range.
  required final pulumi.Input<int> peerAsn,

  /// Requested liveness detection protocol for the BGP peer. Valid values are `bgp-keepalive` and `bfd`. Default value is `bgp-keepalive`.
  final pulumi.Input<String?>? peerLivenessDetection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peerAsn': peerAsn,
      'peerLivenessDetection': ?peerLivenessDetection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peerAsn: pulumi.decodeInput(map['peerAsn'], pulumi.decodeInt),
      peerLivenessDetection: pulumi.decodeOptionalInput(
        map['peerLivenessDetection'],
        pulumi.decodeString,
      ),
    );
  }
}
