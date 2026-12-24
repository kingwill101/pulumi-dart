// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_network_hostname_route_filter.dart';

/// Result data returned by getZeroTrustNetworkHostnameRoute.
class const GetZeroTrustNetworkHostnameRouteResult({
  /// Cloudflare account ID
  final String? accountId,

  /// An optional description of the hostname route.
  final String? comment,

  /// Timestamp of when the resource was created.
  final String? createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  final String? deletedAt,
  final GetZeroTrustNetworkHostnameRouteFilter? filter,

  /// The hostname of the route.
  final String? hostname,

  /// The hostname route ID.
  final String? hostnameRouteId,

  /// The hostname route ID.
  final String? id,

  /// The type of tunnel.
  /// Available values: "cfd*tunnel", "warp*connector", "warp", "magic", "ipSec", "gre", "cni".
  final String? tunType,

  /// UUID of the tunnel.
  final String? tunnelId,

  /// A user-friendly name for a tunnel.
  final String? tunnelName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comment': ?comment,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'filter': ?filter?.toMap(),
      'hostname': ?hostname,
      'hostnameRouteId': ?hostnameRouteId,
      'id': ?id,
      'tunType': ?tunType,
      'tunnelId': ?tunnelId,
      'tunnelName': ?tunnelName,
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
        GetZeroTrustNetworkHostnameRouteFilter.fromMap,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      hostnameRouteId: pulumi.decodeOptional(
        map['hostnameRouteId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      tunType: pulumi.decodeOptional(map['tunType'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptional(map['tunnelId'], pulumi.decodeString),
      tunnelName: pulumi.decodeOptional(map['tunnelName'], pulumi.decodeString),
    );
  }
}
