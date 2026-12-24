// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_wan_gre_tunnel_gre_tunnel.dart';

/// Result data returned by getMagicWanGreTunnel.
class const GetMagicWanGreTunnelResult({
  /// Identifier
  final String? accountId,
  final GetMagicWanGreTunnelGreTunnel? greTunnel,

  /// Identifier
  final String? greTunnelId,

  /// Identifier
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'greTunnel': ?greTunnel?.toMap(),
      'greTunnelId': ?greTunnelId,
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      greTunnel: pulumi.decodeNullableObject(
        map['greTunnel'],
        GetMagicWanGreTunnelGreTunnel.fromMap,
      ),
      greTunnelId: pulumi.decodeOptional(
        map['greTunnelId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}
