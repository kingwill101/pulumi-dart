// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPartnerAttachmentBgp({
  final pulumi.Input<String?>? localRouterIp,
  final pulumi.Input<int?>? peerRouterAsn,
  final pulumi.Input<String?>? peerRouterIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localRouterIp': ?localRouterIp,
      'peerRouterAsn': ?peerRouterAsn,
      'peerRouterIp': ?peerRouterIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
