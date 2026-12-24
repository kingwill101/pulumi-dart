// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_warp_connector_connection.dart';
import 'get_zero_trust_tunnel_warp_connector_filter.dart';

/// Result data returned by getZeroTrustTunnelWarpConnector.
class const GetZeroTrustTunnelWarpConnectorResult({
  /// Cloudflare account ID
  final String? accountId,

  /// Cloudflare account ID
  final String? accountTag,

  /// The Cloudflare Tunnel connections between your origin and Cloudflare's edge.
  final List<GetZeroTrustTunnelWarpConnectorConnection>? connections,

  /// Timestamp of when the tunnel established at least one connection to Cloudflare's edge. If `null`, the tunnel is inactive.
  final String? connsActiveAt,

  /// Timestamp of when the tunnel became inactive (no connections to Cloudflare's edge). If `null`, the tunnel is active.
  final String? connsInactiveAt,

  /// Timestamp of when the resource was created.
  final String? createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  final String? deletedAt,
  final GetZeroTrustTunnelWarpConnectorFilter? filter,

  /// UUID of the tunnel.
  final String? id,

  /// Metadata associated with the tunnel.
  final String? metadata,

  /// A user-friendly name for a tunnel.
  final String? name,

  /// The status of the tunnel. Valid values are `inactive` (tunnel has never been run), `degraded` (tunnel is active and able to serve traffic but in an unhealthy state), `healthy` (tunnel is active and able to serve traffic), or `down` (tunnel can not serve traffic as it has no connections to the Cloudflare Edge).
  /// Available values: "inactive", "degraded", "healthy", "down".
  final String? status,

  /// The type of tunnel.
  /// Available values: "cfd*tunnel", "warp*connector", "warp", "magic", "ipSec", "gre", "cni".
  final String? tunType,

  /// UUID of the tunnel.
  final String? tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountTag': ?accountTag,
      'connections': ?switch (connections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustTunnelWarpConnectorConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connsActiveAt': ?connsActiveAt,
      'connsInactiveAt': ?connsInactiveAt,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'status': ?status,
      'tunType': ?tunType,
      'tunnelId': ?tunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      accountTag: pulumi.decodeOptional(map['accountTag'], pulumi.decodeString),
      connections: pulumi.decodeOptional(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustTunnelWarpConnectorConnection.fromMap,
        ),
      ),
      connsActiveAt: pulumi.decodeOptional(
        map['connsActiveAt'],
        pulumi.decodeString,
      ),
      connsInactiveAt: pulumi.decodeOptional(
        map['connsInactiveAt'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeOptional(map['deletedAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustTunnelWarpConnectorFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tunType: pulumi.decodeOptional(map['tunType'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptional(map['tunnelId'], pulumi.decodeString),
    );
  }
}
