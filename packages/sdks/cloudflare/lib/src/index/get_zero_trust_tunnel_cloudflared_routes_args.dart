// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_tunnel_cloudflared_routes_get_zero_trust_tunnel_cloudflared_routes_args_doc}
/// Arguments for getZeroTrustTunnelCloudflaredRoutes.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_tunnel_cloudflared_routes_get_zero_trust_tunnel_cloudflared_routes_args_doc}
class const GetZeroTrustTunnelCloudflaredRoutesArgs({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,

  /// Optional remark describing the route.
  final pulumi.Input<String?>? comment,

  /// If provided, include only resources that were created (and not deleted) before this time. URL encoded.
  final pulumi.Input<String?>? existedAt,

  /// If `true`, only include deleted routes. If `false`, exclude deleted routes. If empty, all routes will be included.
  final pulumi.Input<bool?>? isDeleted,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// If set, only list routes that are contained within this IP range.
  final pulumi.Input<String?>? networkSubset,

  /// If set, only list routes that contain this IP range.
  final pulumi.Input<String?>? networkSuperset,

  /// UUID of the route.
  final pulumi.Input<String?>? routeId,

  /// The types of tunnels to filter by, separated by commas.
  final pulumi.Input<List<String>?>? tunTypes,

  /// UUID of the tunnel.
  final pulumi.Input<String?>? tunnelId,

  /// UUID of the virtual network.
  final pulumi.Input<String?>? virtualNetworkId,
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
      'routeId': ?routeId,
      'tunTypes': ?tunTypes,
      'tunnelId': ?tunnelId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      existedAt: pulumi.decodeOptionalInput(
        map['existedAt'],
        pulumi.decodeString,
      ),
      isDeleted: pulumi.decodeOptionalInput(
        map['isDeleted'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      networkSubset: pulumi.decodeOptionalInput(
        map['networkSubset'],
        pulumi.decodeString,
      ),
      networkSuperset: pulumi.decodeOptionalInput(
        map['networkSuperset'],
        pulumi.decodeString,
      ),
      routeId: pulumi.decodeOptionalInput(map['routeId'], pulumi.decodeString),
      tunTypes: pulumi.decodeOptionalInput(
        map['tunTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
