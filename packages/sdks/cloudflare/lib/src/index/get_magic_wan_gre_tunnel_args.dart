// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_wan_gre_tunnel_get_magic_wan_gre_tunnel_args_doc}
/// Arguments for getMagicWanGreTunnel.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_wan_gre_tunnel_get_magic_wan_gre_tunnel_args_doc}
class const GetMagicWanGreTunnelArgs({
  /// Identifier
  final pulumi.Input<String?>? accountId,

  /// Identifier
  required final pulumi.Input<String> greTunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'greTunnelId': greTunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      greTunnelId: pulumi.decodeInput(map['greTunnelId'], pulumi.decodeString),
    );
  }
}
