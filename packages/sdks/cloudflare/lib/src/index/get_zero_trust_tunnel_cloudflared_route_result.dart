// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_route_filter.dart';

/// Result data returned by getZeroTrustTunnelCloudflaredRoute.
class const GetZeroTrustTunnelCloudflaredRouteResult({
  /// Cloudflare account ID
  final String? accountId,

  /// Optional remark describing the route.
  final String? comment,

  /// Timestamp of when the resource was created.
  final String? createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  final String? deletedAt,
  final GetZeroTrustTunnelCloudflaredRouteFilter? filter,

  /// UUID of the route.
  final String? id,

  /// The private IPv4 or IPv6 range connected by the route, in CIDR notation.
  final String? network,

  /// UUID of the route.
  final String? routeId,

  /// UUID of the tunnel.
  final String? tunnelId,

  /// UUID of the virtual network.
  final String? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comment': ?comment,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'network': ?network,
      'routeId': ?routeId,
      'tunnelId': ?tunnelId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeOptional(map['deletedAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustTunnelCloudflaredRouteFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      routeId: pulumi.decodeOptional(map['routeId'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptional(map['tunnelId'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
