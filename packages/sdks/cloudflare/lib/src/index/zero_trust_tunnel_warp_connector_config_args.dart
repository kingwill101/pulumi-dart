// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_tunnel_warp_connector_config_config.dart';

/// {@template pulumi_index_zero_trust_tunnel_warp_connector_config_zero_trust_tunnel_warp_connector_config_args_doc}
/// The set of arguments for ZeroTrustTunnelWarpConnectorConfig.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_tunnel_warp_connector_config_zero_trust_tunnel_warp_connector_config_args_doc}
class const ZeroTrustTunnelWarpConnectorConfigArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Provider-specific configuration. Required shape depends on ha_mode. For `aws`, must contain `fnrId`. For `local`, must contain `vips`. For `none` and `disabled`, must be empty or omitted.
  final pulumi.Input<ZeroTrustTunnelWarpConnectorConfigConfig?>? config,

  /// High-availability mode for the Mesh node. `none` means HA is enabled but no provider is configured yet (newly created nodes default to this). `disabled` means HA is explicitly turned off. `aws` uses AWS ENI move for failover. `local` uses virtual IPs (VIPs) on the local interface.
  /// Available values: "none", "disabled", "aws", "local".
  required final pulumi.Input<String> haMode,

  /// UUID of the tunnel.
  required final pulumi.Input<String> tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustTunnelWarpConnectorConfigConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'haMode': haMode,
      'tunnelId': tunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ZeroTrustTunnelWarpConnectorConfigConfig.fromMap,
      ),
      haMode: pulumi.decodeInput(map['haMode'], pulumi.decodeString),
      tunnelId: pulumi.decodeInput(map['tunnelId'], pulumi.decodeString),
    );
  }
}
