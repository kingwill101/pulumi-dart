// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_network_hostname_routes_result.dart';

/// Result data returned by getZeroTrustNetworkHostnameRoutes.
class const GetZeroTrustNetworkHostnameRoutesInvokeResult({
  /// Cloudflare account ID
  final String? accountId,

  /// If set, only list hostname routes with the given comment.
  final String? comment,

  /// If provided, include only resources that were created (and not deleted) before this time. URL encoded.
  final String? existedAt,

  /// If set, only list hostname routes that contain a substring of the given value, the filter is case-insensitive.
  final String? hostname,

  /// The hostname route ID.
  final String? id,

  /// If `true`, only return deleted hostname routes. If `false`, exclude deleted hostname routes.
  final bool? isDeleted,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetZeroTrustNetworkHostnameRoutesResult>? results,

  /// If set, only list hostname routes that point to a specific tunnel.
  final String? tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comment': ?comment,
      'existedAt': ?existedAt,
      'hostname': ?hostname,
      'id': ?id,
      'isDeleted': ?isDeleted,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustNetworkHostnameRoutesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tunnelId': ?tunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      existedAt: pulumi.decodeOptional(map['existedAt'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDeleted: pulumi.decodeOptional(map['isDeleted'], pulumi.decodeBool),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustNetworkHostnameRoutesResult.fromMap,
        ),
      ),
      tunnelId: pulumi.decodeOptional(map['tunnelId'], pulumi.decodeString),
    );
  }
}
