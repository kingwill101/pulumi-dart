// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Common properties for Layer3Configuration.
class const NetworkToNetworkInterconnectPropertiesResponseOptionBLayer3Configuration({
  /// ASN of CE devices for CE/PE connectivity.
  required final pulumi.Input<double> fabricASN,

  /// ASN of PE devices for CE/PE connectivity.Example : 28
  required final pulumi.Input<double> peerASN,

  /// IPv4 Address Prefix.
  final pulumi.Input<String?>? primaryIpv4Prefix,

  /// IPv6 Address Prefix.
  final pulumi.Input<String?>? primaryIpv6Prefix,

  /// Secondary IPv4 Address Prefix.
  final pulumi.Input<String?>? secondaryIpv4Prefix,

  /// Secondary IPv6 Address Prefix.
  final pulumi.Input<String?>? secondaryIpv6Prefix,

  /// VLAN for CE/PE Layer 3 connectivity.Example : 501
  required final pulumi.Input<int> vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricASN': fabricASN,
      'peerASN': peerASN,
      'primaryIpv4Prefix': ?primaryIpv4Prefix,
      'primaryIpv6Prefix': ?primaryIpv6Prefix,
      'secondaryIpv4Prefix': ?secondaryIpv4Prefix,
      'secondaryIpv6Prefix': ?secondaryIpv6Prefix,
      'vlanId': vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricASN: pulumi.decodeInput(map['fabricASN'], pulumi.decodeNumber),
      peerASN: pulumi.decodeInput(map['peerASN'], pulumi.decodeNumber),
      primaryIpv4Prefix: pulumi.decodeOptionalInput(
        map['primaryIpv4Prefix'],
        pulumi.decodeString,
      ),
      primaryIpv6Prefix: pulumi.decodeOptionalInput(
        map['primaryIpv6Prefix'],
        pulumi.decodeString,
      ),
      secondaryIpv4Prefix: pulumi.decodeOptionalInput(
        map['secondaryIpv4Prefix'],
        pulumi.decodeString,
      ),
      secondaryIpv6Prefix: pulumi.decodeOptionalInput(
        map['secondaryIpv6Prefix'],
        pulumi.decodeString,
      ),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
