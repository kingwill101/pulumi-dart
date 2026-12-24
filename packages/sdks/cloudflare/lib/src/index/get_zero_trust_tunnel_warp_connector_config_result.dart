// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_warp_connector_config_config.dart';

/// Result data returned by getZeroTrustTunnelWarpConnectorConfig.
class const GetZeroTrustTunnelWarpConnectorConfigResult({
  /// Identifier.
  final String? accountId,

  /// Provider-specific configuration. Present for `aws` and `local` modes.
  final GetZeroTrustTunnelWarpConnectorConfigConfig? config,

  /// Monotonically increasing configuration version, incremented on each PUT.
  final int? configurationVersion,

  /// Timestamp of when the resource was created.
  final String? createdAt,

  /// High-availability mode for the Mesh node. `none` means HA is enabled but no provider is configured yet (newly created nodes default to this). `disabled` means HA is explicitly turned off. `aws` uses AWS ENI move for failover. `local` uses virtual IPs (VIPs) on the local interface.
  /// Available values: "none", "disabled", "aws", "local".
  final String? haMode,

  /// UUID of the tunnel.
  final String? tunnelId,

  /// Timestamp of the last update. Null if never updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config': ?config?.toMap(),
      'configurationVersion': ?configurationVersion,
      'createdAt': ?createdAt,
      'haMode': ?haMode,
      'tunnelId': ?tunnelId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeNullableObject(
        map['config'],
        GetZeroTrustTunnelWarpConnectorConfigConfig.fromMap,
      ),
      configurationVersion: pulumi.decodeOptional(
        map['configurationVersion'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      haMode: pulumi.decodeOptional(map['haMode'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptional(map['tunnelId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
