// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_network_hostname_route_filter.dart';

/// {@template pulumi_index_get_zero_trust_network_hostname_route_get_zero_trust_network_hostname_route_args_doc}
/// Arguments for getZeroTrustNetworkHostnameRoute.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_network_hostname_route_get_zero_trust_network_hostname_route_args_doc}
class const GetZeroTrustNetworkHostnameRouteArgs({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustNetworkHostnameRouteFilter?>? filter,

  /// The hostname route ID.
  final pulumi.Input<String?>? hostnameRouteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustNetworkHostnameRouteFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'hostnameRouteId': ?hostnameRouteId,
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
        GetZeroTrustNetworkHostnameRouteFilter.fromMap,
      ),
      hostnameRouteId: pulumi.decodeOptionalInput(
        map['hostnameRouteId'],
        pulumi.decodeString,
      ),
    );
  }
}
