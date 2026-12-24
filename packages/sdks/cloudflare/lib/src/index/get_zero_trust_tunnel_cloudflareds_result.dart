// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflareds_result_connection.dart';

class const GetZeroTrustTunnelCloudflaredsResult({
  /// Cloudflare account ID
  required final pulumi.Input<String> accountTag,

  /// Indicates if this is a locally or remotely configured tunnel. If `local`, manage the tunnel using a YAML file on the origin machine. If `cloudflare`, manage the tunnel on the Zero Trust dashboard.
  /// Available values: "local", "cloudflare".
  required final pulumi.Input<String> configSrc,

  /// The Cloudflare Tunnel connections between your origin and Cloudflare's edge.
  required final pulumi.Input<
    List<GetZeroTrustTunnelCloudflaredsResultConnection>
  >
  connections,

  /// Timestamp of when the tunnel established at least one connection to Cloudflare's edge. If `null`, the tunnel is inactive.
  required final pulumi.Input<String> connsActiveAt,

  /// Timestamp of when the tunnel became inactive (no connections to Cloudflare's edge). If `null`, the tunnel is active.
  required final pulumi.Input<String> connsInactiveAt,

  /// Timestamp of when the resource was created.
  required final pulumi.Input<String> createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  required final pulumi.Input<String> deletedAt,

  /// UUID of the tunnel.
  required final pulumi.Input<String> id,

  /// Metadata associated with the tunnel.
  required final pulumi.Input<String> metadata,

  /// A user-friendly name for a tunnel.
  required final pulumi.Input<String> name,

  /// If `true`, the tunnel can be configured remotely from the Zero Trust dashboard. If `false`, the tunnel must be configured locally on the origin machine.
  required final pulumi.Input<bool> remoteConfig,

  /// The status of the tunnel. Valid values are `inactive` (tunnel has never been run), `degraded` (tunnel is active and able to serve traffic but in an unhealthy state), `healthy` (tunnel is active and able to serve traffic), or `down` (tunnel can not serve traffic as it has no connections to the Cloudflare Edge).
  /// Available values: "inactive", "degraded", "healthy", "down".
  required final pulumi.Input<String> status,

  /// The type of tunnel.
  /// Available values: "cfd*tunnel", "warp*connector", "warp", "magic", "ipSec", "gre", "cni".
  required final pulumi.Input<String> tunType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountTag': accountTag,
      'configSrc': configSrc,
      'connections':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustTunnelCloudflaredsResultConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustTunnelCloudflaredsResultConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connsActiveAt': connsActiveAt,
      'connsInactiveAt': connsInactiveAt,
      'createdAt': createdAt,
      'deletedAt': deletedAt,
      'id': id,
      'metadata': metadata,
      'name': name,
      'remoteConfig': remoteConfig,
      'status': status,
      'tunType': tunType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountTag: pulumi.decodeInput(map['accountTag'], pulumi.decodeString),
      configSrc: pulumi.decodeInput(map['configSrc'], pulumi.decodeString),
      connections: pulumi.decodeInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustTunnelCloudflaredsResultConnection.fromMap,
        ),
      ),
      connsActiveAt: pulumi.decodeInput(
        map['connsActiveAt'],
        pulumi.decodeString,
      ),
      connsInactiveAt: pulumi.decodeInput(
        map['connsInactiveAt'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeInput(map['deletedAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeInput(map['metadata'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      remoteConfig: pulumi.decodeInput(map['remoteConfig'], pulumi.decodeBool),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tunType: pulumi.decodeInput(map['tunType'], pulumi.decodeString),
    );
  }
}
