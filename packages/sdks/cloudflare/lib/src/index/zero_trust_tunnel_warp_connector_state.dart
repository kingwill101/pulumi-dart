// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_tunnel_warp_connector_connection.dart';

/// Input properties used for looking up and filtering ZeroTrustTunnelWarpConnector resources.
class const ZeroTrustTunnelWarpConnectorState({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,

  /// Cloudflare account ID
  final pulumi.Input<String?>? accountTag,

  /// The Cloudflare Tunnel connections between your origin and Cloudflare's edge.
  final pulumi.Input<List<ZeroTrustTunnelWarpConnectorConnection>?>?
  connections,

  /// Timestamp of when the tunnel established at least one connection to Cloudflare's edge. If `null`, the tunnel is inactive.
  final pulumi.Input<String?>? connsActiveAt,

  /// Timestamp of when the tunnel became inactive (no connections to Cloudflare's edge). If `null`, the tunnel is active.
  final pulumi.Input<String?>? connsInactiveAt,

  /// Timestamp of when the resource was created.
  final pulumi.Input<String?>? createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  final pulumi.Input<String?>? deletedAt,

  /// Indicates that the tunnel will be created to be highly available. If omitted, defaults to false.
  final pulumi.Input<bool?>? ha,

  /// Metadata associated with the tunnel.
  final pulumi.Input<String?>? metadata,

  /// A user-friendly name for a tunnel.
  final pulumi.Input<String?>? name,

  /// The status of the tunnel. Valid values are `inactive` (tunnel has never been run), `degraded` (tunnel is active and able to serve traffic but in an unhealthy state), `healthy` (tunnel is active and able to serve traffic), or `down` (tunnel can not serve traffic as it has no connections to the Cloudflare Edge).
  /// Available values: "inactive", "degraded", "healthy", "down".
  final pulumi.Input<String?>? status,

  /// The type of tunnel.
  /// Available values: "cfd*tunnel", "warp*connector", "warp", "magic", "ipSec", "gre", "cni".
  final pulumi.Input<String?>? tunType,

  /// Sets the password required to run a locally-managed tunnel. Must be at least 32 bytes and encoded as a base64 string.
  final pulumi.Input<String?>? tunnelSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountTag': ?accountTag,
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustTunnelWarpConnectorConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustTunnelWarpConnectorConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connsActiveAt': ?connsActiveAt,
      'connsInactiveAt': ?connsInactiveAt,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'ha': ?ha,
      'metadata': ?metadata,
      'name': ?name,
      'status': ?status,
      'tunType': ?tunType,
      'tunnelSecret': ?tunnelSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      accountTag: pulumi.decodeOptionalInput(
        map['accountTag'],
        pulumi.decodeString,
      ),
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustTunnelWarpConnectorConnection.fromMap,
        ),
      ),
      connsActiveAt: pulumi.decodeOptionalInput(
        map['connsActiveAt'],
        pulumi.decodeString,
      ),
      connsInactiveAt: pulumi.decodeOptionalInput(
        map['connsInactiveAt'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deletedAt: pulumi.decodeOptionalInput(
        map['deletedAt'],
        pulumi.decodeString,
      ),
      ha: pulumi.decodeOptionalInput(map['ha'], pulumi.decodeBool),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tunType: pulumi.decodeOptionalInput(map['tunType'], pulumi.decodeString),
      tunnelSecret: pulumi.decodeOptionalInput(
        map['tunnelSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
