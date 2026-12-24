// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tunnel_config_config.dart';

/// Input properties used for looking up and filtering TunnelConfig resources.
class const TunnelConfigState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The tunnel configuration and ingress rules.
  final pulumi.Input<TunnelConfigConfig?>? config,
  final pulumi.Input<String?>? createdAt,

  /// Indicates if this is a locally or remotely configured tunnel. If `local`, manage the tunnel using a YAML file on the origin machine. If `cloudflare`, manage the tunnel's configuration on the Zero Trust dashboard.
  /// Available values: "local", "cloudflare".
  final pulumi.Input<String?>? source,

  /// UUID of the tunnel.
  final pulumi.Input<String?>? tunnelId,

  /// The version of the Tunnel Configuration.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            TunnelConfigConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'source': ?source,
      'tunnelId': ?tunnelId,
      'version': ?version,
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
        TunnelConfigConfig.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
