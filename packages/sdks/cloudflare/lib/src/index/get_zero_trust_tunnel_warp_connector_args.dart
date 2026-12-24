// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_warp_connector_filter.dart';

/// {@template pulumi_index_get_zero_trust_tunnel_warp_connector_get_zero_trust_tunnel_warp_connector_args_doc}
/// Arguments for getZeroTrustTunnelWarpConnector.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_tunnel_warp_connector_get_zero_trust_tunnel_warp_connector_args_doc}
class const GetZeroTrustTunnelWarpConnectorArgs({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustTunnelWarpConnectorFilter?>? filter,

  /// UUID of the tunnel.
  final pulumi.Input<String?>? tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustTunnelWarpConnectorFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'tunnelId': ?tunnelId,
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
        GetZeroTrustTunnelWarpConnectorFilter.fromMap,
      ),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
    );
  }
}
