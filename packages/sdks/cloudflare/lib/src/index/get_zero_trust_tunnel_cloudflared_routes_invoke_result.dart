// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_routes_result.dart';

/// Result data returned by getZeroTrustTunnelCloudflaredRoutes.
class const GetZeroTrustTunnelCloudflaredRoutesInvokeResult({
  /// Cloudflare account ID
  final String? accountId,

  /// Optional remark describing the route.
  final String? comment,

  /// If provided, include only resources that were created (and not deleted) before this time. URL encoded.
  final String? existedAt,

  /// If `true`, only include deleted routes. If `false`, exclude deleted routes. If empty, all routes will be included.
  final bool? isDeleted,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// If set, only list routes that are contained within this IP range.
  final String? networkSubset,

  /// If set, only list routes that contain this IP range.
  final String? networkSuperset,

  /// The items returned by the data source
  final List<GetZeroTrustTunnelCloudflaredRoutesResult>? results,

  /// UUID of the route.
  final String? routeId,

  /// The types of tunnels to filter by, separated by commas.
  final List<String>? tunTypes,

  /// UUID of the tunnel.
  final String? tunnelId,

  /// UUID of the virtual network.
  final String? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comment': ?comment,
      'existedAt': ?existedAt,
      'isDeleted': ?isDeleted,
      'maxItems': ?maxItems,
      'networkSubset': ?networkSubset,
      'networkSuperset': ?networkSuperset,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustTunnelCloudflaredRoutesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'routeId': ?routeId,
      'tunTypes': ?tunTypes,
      'tunnelId': ?tunnelId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      existedAt: pulumi.decodeOptional(map['existedAt'], pulumi.decodeString),
      isDeleted: pulumi.decodeOptional(map['isDeleted'], pulumi.decodeBool),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      networkSubset: pulumi.decodeOptional(
        map['networkSubset'],
        pulumi.decodeString,
      ),
      networkSuperset: pulumi.decodeOptional(
        map['networkSuperset'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustTunnelCloudflaredRoutesResult.fromMap,
        ),
      ),
      routeId: pulumi.decodeOptional(map['routeId'], pulumi.decodeString),
      tunTypes: pulumi.decodeOptional(
        map['tunTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnelId: pulumi.decodeOptional(map['tunnelId'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
