// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_basic_auth_credentials_result.dart';

/// Result data returned by getZeroTrustCwsBasicAuthCredentials.
class const GetZeroTrustCwsBasicAuthCredentialsInvokeResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,

  /// Filter to credentials attached to this deployment
  final String? deploymentId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Field to order results by (default: created*at)
  /// Available values: "username", "created*at", "updatedAt".
  final String? order,

  /// The items returned by the data source
  final List<GetZeroTrustCwsBasicAuthCredentialsResult>? results,

  /// Filter by username (case-insensitive substring match)
  final String? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'deploymentId': ?deploymentId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustCwsBasicAuthCredentialsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCwsBasicAuthCredentialsResult.fromMap,
        ),
      ),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
    );
  }
}
