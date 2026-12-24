// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_tunnel_warp_connectors_get_zero_trust_tunnel_warp_connectors_args_doc}
/// Arguments for getZeroTrustTunnelWarpConnectors.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_tunnel_warp_connectors_get_zero_trust_tunnel_warp_connectors_args_doc}
class const GetZeroTrustTunnelWarpConnectorsArgs({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? excludePrefix,

  /// If provided, include only resources that were created (and not deleted) before this time. URL encoded.
  final pulumi.Input<String?>? existedAt,
  final pulumi.Input<String?>? includePrefix,

  /// If `true`, only include deleted tunnels. If `false`, exclude deleted tunnels. If empty, all tunnels will be included.
  final pulumi.Input<bool?>? isDeleted,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// A user-friendly name for the tunnel.
  final pulumi.Input<String?>? name,

  /// The status of the tunnel. Valid values are `inactive` (tunnel has never been run), `degraded` (tunnel is active and able to serve traffic but in an unhealthy state), `healthy` (tunnel is active and able to serve traffic), or `down` (tunnel can not serve traffic as it has no connections to the Cloudflare Edge).
  /// Available values: "inactive", "degraded", "healthy", "down".
  final pulumi.Input<String?>? status,

  /// UUID of the tunnel.
  final pulumi.Input<String?>? uuid,
  final pulumi.Input<String?>? wasActiveAt,
  final pulumi.Input<String?>? wasInactiveAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'excludePrefix': ?excludePrefix,
      'existedAt': ?existedAt,
      'includePrefix': ?includePrefix,
      'isDeleted': ?isDeleted,
      'maxItems': ?maxItems,
      'name': ?name,
      'status': ?status,
      'uuid': ?uuid,
      'wasActiveAt': ?wasActiveAt,
      'wasInactiveAt': ?wasInactiveAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      excludePrefix: pulumi.decodeOptionalInput(
        map['excludePrefix'],
        pulumi.decodeString,
      ),
      existedAt: pulumi.decodeOptionalInput(
        map['existedAt'],
        pulumi.decodeString,
      ),
      includePrefix: pulumi.decodeOptionalInput(
        map['includePrefix'],
        pulumi.decodeString,
      ),
      isDeleted: pulumi.decodeOptionalInput(
        map['isDeleted'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      wasActiveAt: pulumi.decodeOptionalInput(
        map['wasActiveAt'],
        pulumi.decodeString,
      ),
      wasInactiveAt: pulumi.decodeOptionalInput(
        map['wasInactiveAt'],
        pulumi.decodeString,
      ),
    );
  }
}
