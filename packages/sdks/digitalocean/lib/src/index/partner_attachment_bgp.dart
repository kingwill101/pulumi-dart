// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class PartnerAttachmentBgp {
  /// The authentication key for the BGP session. This value is stored in state; use `bgpAuthKeyWo` to avoid that.
  final pulumi.Input<String?>? authKey;
  final pulumi.Input<String?>? localRouterIp;
  final pulumi.Input<int?>? peerRouterAsn;
  final pulumi.Input<String?>? peerRouterIp;

  /// Creates a new [PartnerAttachmentBgp].
  /// [authKey] The authentication key for the BGP session. This value is stored in state; use `bgpAuthKeyWo` to avoid that.
  /// [localRouterIp] Optional.
  /// [peerRouterAsn] Optional.
  /// [peerRouterIp] Optional.
  const PartnerAttachmentBgp({
    this.authKey,
    this.localRouterIp,
    this.peerRouterAsn,
    this.peerRouterIp,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authKey': ?authKey,
      'localRouterIp': ?localRouterIp,
      'peerRouterAsn': ?peerRouterAsn,
      'peerRouterIp': ?peerRouterIp,
    };
  }

  factory PartnerAttachmentBgp.fromMap(Map<String, dynamic> map) {
    return PartnerAttachmentBgp(
      authKey: (() { final guardedValue = map['authKey']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      localRouterIp: (() { final guardedValue = map['localRouterIp']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      peerRouterAsn: (() { final guardedValue = map['peerRouterAsn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      peerRouterIp: (() { final guardedValue = map['peerRouterIp']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
