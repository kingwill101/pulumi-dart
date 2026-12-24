// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNetworkGatewayBgpSetting({
  /// The Autonomous System Number (ASN) to use as part of the BGP.
  required final pulumi.Input<int> asn,

  /// The weight added to routes which have been learned
  /// through BGP peering.
  required final pulumi.Input<int> peerWeight,

  /// The BGP peer IP address of the virtual network
  /// gateway. This address is needed to configure the created gateway as a BGP Peer
  /// on the on-premises VPN devices.
  required final pulumi.Input<String> peeringAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'peerWeight': peerWeight,
      'peeringAddress': peeringAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      peerWeight: pulumi.decodeInput(map['peerWeight'], pulumi.decodeInt),
      peeringAddress: pulumi.decodeInput(
        map['peeringAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
