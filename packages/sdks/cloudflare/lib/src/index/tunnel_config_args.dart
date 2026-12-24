// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tunnel_config_config.dart';

/// {@template pulumi_index_tunnel_config_tunnel_config_args_doc}
/// The set of arguments for TunnelConfig.
/// {@endtemplate}
/// {@macro pulumi_index_tunnel_config_tunnel_config_args_doc}
class const TunnelConfigArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// The tunnel configuration and ingress rules.
  final pulumi.Input<TunnelConfigConfig?>? config,

  /// Indicates if this is a locally or remotely configured tunnel. If `local`, manage the tunnel using a YAML file on the origin machine. If `cloudflare`, manage the tunnel's configuration on the Zero Trust dashboard.
  /// Available values: "local", "cloudflare".
  final pulumi.Input<String?>? source,

  /// UUID of the tunnel.
  required final pulumi.Input<String> tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            TunnelConfigConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'source': ?source,
      'tunnelId': tunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        TunnelConfigConfig.fromMap,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      tunnelId: pulumi.decodeInput(map['tunnelId'], pulumi.decodeString),
    );
  }
}
