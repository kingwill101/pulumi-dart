// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomSslKeylessServerTunnel({
  /// Private IP of the Key Server Host.
  final pulumi.Input<String?>? privateIp,

  /// Cloudflare Tunnel Virtual Network ID.
  final pulumi.Input<String?>? vnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privateIp': ?privateIp, 'vnetId': ?vnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIp: pulumi.decodeOptionalInput(
        map['privateIp'],
        pulumi.decodeString,
      ),
      vnetId: pulumi.decodeOptionalInput(map['vnetId'], pulumi.decodeString),
    );
  }
}
