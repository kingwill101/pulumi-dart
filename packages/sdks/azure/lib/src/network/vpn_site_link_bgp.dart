// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnSiteLinkBgp({
  /// The BGP speaker's ASN.
  required final pulumi.Input<int> asn,

  /// The BGP peering IP address.
  required final pulumi.Input<String> peeringAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'asn': asn, 'peeringAddress': peeringAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      peeringAddress: pulumi.decodeInput(
        map['peeringAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
