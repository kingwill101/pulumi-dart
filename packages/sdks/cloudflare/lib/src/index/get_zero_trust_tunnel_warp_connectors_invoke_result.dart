// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_warp_connectors_result.dart';

/// Result data returned by getZeroTrustTunnelWarpConnectors.
class const GetZeroTrustTunnelWarpConnectorsInvokeResult({
  /// Cloudflare account ID
  final String? accountId,
  final String? excludePrefix,

  /// If provided, include only resources that were created (and not deleted) before this time. URL encoded.
  final String? existedAt,
  final String? includePrefix,

  /// If `true`, only include deleted tunnels. If `false`, exclude deleted tunnels. If empty, all tunnels will be included.
  final bool? isDeleted,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// A user-friendly name for the tunnel.
  final String? name,

  /// The items returned by the data source
  final List<GetZeroTrustTunnelWarpConnectorsResult>? results,

  /// The status of the tunnel. Valid values are `inactive` (tunnel has never been run), `degraded` (tunnel is active and able to serve traffic but in an unhealthy state), `healthy` (tunnel is active and able to serve traffic), or `down` (tunnel can not serve traffic as it has no connections to the Cloudflare Edge).
  /// Available values: "inactive", "degraded", "healthy", "down".
  final String? status,

  /// UUID of the tunnel.
  final String? uuid,
  final String? wasActiveAt,
  final String? wasInactiveAt,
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
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustTunnelWarpConnectorsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'uuid': ?uuid,
      'wasActiveAt': ?wasActiveAt,
      'wasInactiveAt': ?wasInactiveAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      excludePrefix: pulumi.decodeOptional(
        map['excludePrefix'],
        pulumi.decodeString,
      ),
      existedAt: pulumi.decodeOptional(map['existedAt'], pulumi.decodeString),
      includePrefix: pulumi.decodeOptional(
        map['includePrefix'],
        pulumi.decodeString,
      ),
      isDeleted: pulumi.decodeOptional(map['isDeleted'], pulumi.decodeBool),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustTunnelWarpConnectorsResult.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      wasActiveAt: pulumi.decodeOptional(
        map['wasActiveAt'],
        pulumi.decodeString,
      ),
      wasInactiveAt: pulumi.decodeOptional(
        map['wasInactiveAt'],
        pulumi.decodeString,
      ),
    );
  }
}
