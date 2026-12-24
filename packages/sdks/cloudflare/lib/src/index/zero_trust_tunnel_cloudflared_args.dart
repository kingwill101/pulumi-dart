// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_tunnel_cloudflared_zero_trust_tunnel_cloudflared_args_doc}
/// The set of arguments for ZeroTrustTunnelCloudflared.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_tunnel_cloudflared_zero_trust_tunnel_cloudflared_args_doc}
class const ZeroTrustTunnelCloudflaredArgs({
  /// Cloudflare account ID
  required final pulumi.Input<String> accountId,

  /// Indicates if this is a locally or remotely configured tunnel. If `local`, manage the tunnel using a YAML file on the origin machine. If `cloudflare`, manage the tunnel on the Zero Trust dashboard.
  /// Available values: "local", "cloudflare".
  final pulumi.Input<String?>? configSrc,

  /// A user-friendly name for a tunnel.
  required final pulumi.Input<String> name,

  /// Sets the password required to run a locally-managed tunnel. Must be at least 32 bytes and encoded as a base64 string.
  final pulumi.Input<String?>? tunnelSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'configSrc': ?configSrc,
      'name': name,
      'tunnelSecret': ?tunnelSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      configSrc: pulumi.decodeOptionalInput(
        map['configSrc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tunnelSecret: pulumi.decodeOptionalInput(
        map['tunnelSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
