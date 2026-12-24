// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BGP settings details for a link.
class const VpnLinkBgpSettingsResponse({
  /// The BGP speaker's ASN.
  final pulumi.Input<double?>? asn,

  /// The BGP peering address and BGP identifier of this BGP speaker.
  final pulumi.Input<String?>? bgpPeeringAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'bgpPeeringAddress': ?bgpPeeringAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeNumber),
      bgpPeeringAddress: pulumi.decodeOptionalInput(
        map['bgpPeeringAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
