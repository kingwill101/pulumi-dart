// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_tunnel_warp_connector_token_get_zero_trust_tunnel_warp_connector_token_args_doc}
/// Arguments for getZeroTrustTunnelWarpConnectorToken.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_tunnel_warp_connector_token_get_zero_trust_tunnel_warp_connector_token_args_doc}
class const GetZeroTrustTunnelWarpConnectorTokenArgs({
  /// Cloudflare account ID
  required final pulumi.Input<String> accountId,

  /// UUID of the tunnel.
  required final pulumi.Input<String> tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'tunnelId': tunnelId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      tunnelId: pulumi.decodeInput(map['tunnelId'], pulumi.decodeString),
    );
  }
}
