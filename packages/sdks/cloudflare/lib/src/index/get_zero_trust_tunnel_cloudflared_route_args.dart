// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_route_filter.dart';

/// {@template pulumi_index_get_zero_trust_tunnel_cloudflared_route_get_zero_trust_tunnel_cloudflared_route_args_doc}
/// Arguments for getZeroTrustTunnelCloudflaredRoute.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_tunnel_cloudflared_route_get_zero_trust_tunnel_cloudflared_route_args_doc}
class const GetZeroTrustTunnelCloudflaredRouteArgs({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustTunnelCloudflaredRouteFilter?>? filter,

  /// UUID of the route.
  final pulumi.Input<String?>? routeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustTunnelCloudflaredRouteFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'routeId': ?routeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustTunnelCloudflaredRouteFilter.fromMap,
      ),
      routeId: pulumi.decodeOptionalInput(map['routeId'], pulumi.decodeString),
    );
  }
}
