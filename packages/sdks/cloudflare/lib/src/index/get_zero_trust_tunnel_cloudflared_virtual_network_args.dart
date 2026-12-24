// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_virtual_network_filter.dart';

/// {@template pulumi_index_get_zero_trust_tunnel_cloudflared_virtual_network_get_zero_trust_tunnel_cloudflared_virtual_network_args_doc}
/// Arguments for getZeroTrustTunnelCloudflaredVirtualNetwork.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_tunnel_cloudflared_virtual_network_get_zero_trust_tunnel_cloudflared_virtual_network_args_doc}
class const GetZeroTrustTunnelCloudflaredVirtualNetworkArgs({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustTunnelCloudflaredVirtualNetworkFilter?>?
  filter,

  /// UUID of the virtual network.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustTunnelCloudflaredVirtualNetworkFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'virtualNetworkId': ?virtualNetworkId,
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
        GetZeroTrustTunnelCloudflaredVirtualNetworkFilter.fromMap,
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
