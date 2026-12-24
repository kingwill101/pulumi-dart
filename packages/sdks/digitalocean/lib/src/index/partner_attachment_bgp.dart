// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PartnerAttachmentBgp({
  /// The authentication key for the BGP session. This value is stored in state; use `bgpAuthKeyWo` to avoid that.
  final pulumi.Input<String?>? authKey,
  final pulumi.Input<String?>? localRouterIp,
  final pulumi.Input<int?>? peerRouterAsn,
  final pulumi.Input<String?>? peerRouterIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authKey': ?authKey,
      'localRouterIp': ?localRouterIp,
      'peerRouterAsn': ?peerRouterAsn,
      'peerRouterIp': ?peerRouterIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authKey: pulumi.decodeOptionalInput(map['authKey'], pulumi.decodeString),
      localRouterIp: pulumi.decodeOptionalInput(
        map['localRouterIp'],
        pulumi.decodeString,
      ),
      peerRouterAsn: pulumi.decodeOptionalInput(
        map['peerRouterAsn'],
        pulumi.decodeInt,
      ),
      peerRouterIp: pulumi.decodeOptionalInput(
        map['peerRouterIp'],
        pulumi.decodeString,
      ),
    );
  }
}
