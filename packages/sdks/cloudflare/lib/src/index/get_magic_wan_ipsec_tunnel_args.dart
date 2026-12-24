// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_wan_ipsec_tunnel_get_magic_wan_ipsec_tunnel_args_doc}
/// Arguments for getMagicWanIpsecTunnel.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_wan_ipsec_tunnel_get_magic_wan_ipsec_tunnel_args_doc}
class const GetMagicWanIpsecTunnelArgs({
  /// Identifier
  final pulumi.Input<String?>? accountId,

  /// Identifier
  required final pulumi.Input<String> ipsecTunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'ipsecTunnelId': ipsecTunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      ipsecTunnelId: pulumi.decodeInput(
        map['ipsecTunnelId'],
        pulumi.decodeString,
      ),
    );
  }
}
