// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_config_config.dart';

/// Result data returned by getZeroTrustTunnelCloudflaredConfig.
class const GetZeroTrustTunnelCloudflaredConfigResult({
  /// Identifier.
  final String? accountId,

  /// The tunnel configuration and ingress rules.
  final GetZeroTrustTunnelCloudflaredConfigConfig? config,
  final String? createdAt,

  /// Indicates if this is a locally or remotely configured tunnel. If `local`, manage the tunnel using a YAML file on the origin machine. If `cloudflare`, manage the tunnel's configuration on the Zero Trust dashboard.
  /// Available values: "local", "cloudflare".
  final String? source,

  /// UUID of the tunnel.
  final String? tunnelId,

  /// The version of the Tunnel Configuration.
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config': ?config?.toMap(),
      'createdAt': ?createdAt,
      'source': ?source,
      'tunnelId': ?tunnelId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeNullableObject(
        map['config'],
        GetZeroTrustTunnelCloudflaredConfigConfig.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptional(map['tunnelId'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
