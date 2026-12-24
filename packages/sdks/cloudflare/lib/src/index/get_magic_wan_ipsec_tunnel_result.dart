// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_wan_ipsec_tunnel_ipsec_tunnel.dart';

/// Result data returned by getMagicWanIpsecTunnel.
class const GetMagicWanIpsecTunnelResult({
  /// Identifier
  final String? accountId,

  /// Identifier
  final String? id,
  final GetMagicWanIpsecTunnelIpsecTunnel? ipsecTunnel,

  /// Identifier
  final String? ipsecTunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'ipsecTunnel': ?ipsecTunnel?.toMap(),
      'ipsecTunnelId': ?ipsecTunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipsecTunnel: pulumi.decodeNullableObject(
        map['ipsecTunnel'],
        GetMagicWanIpsecTunnelIpsecTunnel.fromMap,
      ),
      ipsecTunnelId: pulumi.decodeOptional(
        map['ipsecTunnelId'],
        pulumi.decodeString,
      ),
    );
  }
}
