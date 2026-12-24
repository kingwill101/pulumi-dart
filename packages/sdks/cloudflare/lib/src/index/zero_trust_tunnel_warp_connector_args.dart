// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_tunnel_warp_connector_zero_trust_tunnel_warp_connector_args_doc}
/// The set of arguments for ZeroTrustTunnelWarpConnector.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_tunnel_warp_connector_zero_trust_tunnel_warp_connector_args_doc}
class const ZeroTrustTunnelWarpConnectorArgs({
  /// Cloudflare account ID
  required final pulumi.Input<String> accountId,

  /// Indicates that the tunnel will be created to be highly available. If omitted, defaults to false.
  final pulumi.Input<bool?>? ha,

  /// A user-friendly name for a tunnel.
  required final pulumi.Input<String> name,

  /// Sets the password required to run a locally-managed tunnel. Must be at least 32 bytes and encoded as a base64 string.
  final pulumi.Input<String?>? tunnelSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'ha': ?ha,
      'name': name,
      'tunnelSecret': ?tunnelSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      ha: pulumi.decodeOptionalInput(map['ha'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tunnelSecret: pulumi.decodeOptionalInput(
        map['tunnelSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
