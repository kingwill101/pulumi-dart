// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectPeerConfigurationBgpConfiguration({
  /// Connect peer core network address.
  final pulumi.Input<String?>? coreNetworkAddress,

  /// Core network ASN.
  final pulumi.Input<int?>? coreNetworkAsn,

  /// Connect peer address.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? peerAddress,

  /// Peer ASN.
  final pulumi.Input<String?>? peerAsn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreNetworkAddress': ?coreNetworkAddress,
      'coreNetworkAsn': ?coreNetworkAsn,
      'peerAddress': ?peerAddress,
      'peerAsn': ?peerAsn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkAddress: pulumi.decodeOptionalInput(
        map['coreNetworkAddress'],
        pulumi.decodeString,
      ),
      coreNetworkAsn: pulumi.decodeOptionalInput(
        map['coreNetworkAsn'],
        pulumi.decodeInt,
      ),
      peerAddress: pulumi.decodeOptionalInput(
        map['peerAddress'],
        pulumi.decodeString,
      ),
      peerAsn: pulumi.decodeOptionalInput(map['peerAsn'], pulumi.decodeString),
    );
  }
}
