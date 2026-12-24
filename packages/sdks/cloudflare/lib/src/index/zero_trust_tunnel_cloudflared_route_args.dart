// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_tunnel_cloudflared_route_zero_trust_tunnel_cloudflared_route_args_doc}
/// The set of arguments for ZeroTrustTunnelCloudflaredRoute.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_tunnel_cloudflared_route_zero_trust_tunnel_cloudflared_route_args_doc}
class const ZeroTrustTunnelCloudflaredRouteArgs({
  /// Cloudflare account ID
  required final pulumi.Input<String> accountId,

  /// Optional remark describing the route.
  final pulumi.Input<String?>? comment,

  /// The private IPv4 or IPv6 range connected by the route, in CIDR notation.
  required final pulumi.Input<String> network,

  /// UUID of the tunnel.
  required final pulumi.Input<String> tunnelId,

  /// UUID of the virtual network.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'comment': ?comment,
      'network': network,
      'tunnelId': tunnelId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      tunnelId: pulumi.decodeInput(map['tunnelId'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
