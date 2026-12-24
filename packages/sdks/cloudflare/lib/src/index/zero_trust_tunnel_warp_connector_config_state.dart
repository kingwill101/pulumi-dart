// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_tunnel_warp_connector_config_config.dart';

/// Input properties used for looking up and filtering ZeroTrustTunnelWarpConnectorConfig resources.
class const ZeroTrustTunnelWarpConnectorConfigState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Provider-specific configuration. Required shape depends on ha_mode. For `aws`, must contain `fnrId`. For `local`, must contain `vips`. For `none` and `disabled`, must be empty or omitted.
  final pulumi.Input<ZeroTrustTunnelWarpConnectorConfigConfig?>? config,

  /// Monotonically increasing configuration version, incremented on each PUT.
  final pulumi.Input<int?>? configurationVersion,

  /// Timestamp of when the resource was created.
  final pulumi.Input<String?>? createdAt,

  /// High-availability mode for the Mesh node. `none` means HA is enabled but no provider is configured yet (newly created nodes default to this). `disabled` means HA is explicitly turned off. `aws` uses AWS ENI move for failover. `local` uses virtual IPs (VIPs) on the local interface.
  /// Available values: "none", "disabled", "aws", "local".
  final pulumi.Input<String?>? haMode,

  /// UUID of the tunnel.
  final pulumi.Input<String?>? tunnelId,

  /// Timestamp of the last update. Null if never updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustTunnelWarpConnectorConfigConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'configurationVersion': ?configurationVersion,
      'createdAt': ?createdAt,
      'haMode': ?haMode,
      'tunnelId': ?tunnelId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ZeroTrustTunnelWarpConnectorConfigConfig.fromMap,
      ),
      configurationVersion: pulumi.decodeOptionalInput(
        map['configurationVersion'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      haMode: pulumi.decodeOptionalInput(map['haMode'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
