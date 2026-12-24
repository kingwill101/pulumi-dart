// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LocalNetworkGatewayBgpSettings({
  /// The BGP speaker's ASN.
  required final pulumi.Input<int> asn,

  /// The BGP peering address and BGP identifier of this BGP speaker.
  required final pulumi.Input<String> bgpPeeringAddress,

  /// The weight added to routes learned from this BGP speaker.
  final pulumi.Input<int?>? peerWeight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'bgpPeeringAddress': bgpPeeringAddress,
      'peerWeight': ?peerWeight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      bgpPeeringAddress: pulumi.decodeInput(
        map['bgpPeeringAddress'],
        pulumi.decodeString,
      ),
      peerWeight: pulumi.decodeOptionalInput(
        map['peerWeight'],
        pulumi.decodeInt,
      ),
    );
  }
}
