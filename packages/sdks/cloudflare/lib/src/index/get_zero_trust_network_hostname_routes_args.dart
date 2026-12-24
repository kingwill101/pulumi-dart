// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_network_hostname_routes_get_zero_trust_network_hostname_routes_args_doc}
/// Arguments for getZeroTrustNetworkHostnameRoutes.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_network_hostname_routes_get_zero_trust_network_hostname_routes_args_doc}
class const GetZeroTrustNetworkHostnameRoutesArgs({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,

  /// If set, only list hostname routes with the given comment.
  final pulumi.Input<String?>? comment,

  /// If provided, include only resources that were created (and not deleted) before this time. URL encoded.
  final pulumi.Input<String?>? existedAt,

  /// If set, only list hostname routes that contain a substring of the given value, the filter is case-insensitive.
  final pulumi.Input<String?>? hostname,

  /// The hostname route ID.
  final pulumi.Input<String?>? id,

  /// If `true`, only return deleted hostname routes. If `false`, exclude deleted hostname routes.
  final pulumi.Input<bool?>? isDeleted,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// If set, only list hostname routes that point to a specific tunnel.
  final pulumi.Input<String?>? tunnelId,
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
      'tunnelId': ?tunnelId,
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
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isDeleted: pulumi.decodeOptionalInput(
        map['isDeleted'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
    );
  }
}
