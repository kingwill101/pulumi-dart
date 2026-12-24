// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_service_token_filter.dart';

/// Result data returned by getZeroTrustAccessServiceToken.
class const GetZeroTrustAccessServiceTokenResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// The Client ID for the service token. Access will check for this value in the `CF-Access-Client-ID` request header.
  final String? clientId,

  /// The duration for how long the service token will be valid. Must be in the format `300ms` or `2h45m`, or the special value `forever` for non-expiring tokens. Valid time units are: ns, us (or µs), ms, s, m, h. The default is 1 year in hours (8760h).
  final String? duration,

  /// Whether the service token is enabled. A disabled service token cannot be used to authenticate; both its current and previous `clientSecret` stop being accepted, but the token itself is preserved and can be re-enabled. A service token reported as leaked is disabled automatically and cannot be re-enabled until its secret is rotated; attempting to do so returns a 409. Defaults to enabled when omitted on create.
  final bool? enabled,
  final String? expiresAt,
  final GetZeroTrustAccessServiceTokenFilter? filter,

  /// UUID.
  final String? id,

  /// Where the leaked `clientSecret` was found, if provided by the reporter. Omitted if the token has not been reported as leaked.
  final String? leakReportUrl,

  /// When a secret scanning partner reported this service token's `clientSecret` as leaked. A leaked service token is disabled and must be rotated before it can be re-enabled. Cleared once the secret is rotated. Omitted if the token has not been reported as leaked.
  final String? leakReportedAt,

  /// The secret scanning partner that reported the leak. Omitted if the token has not been reported as leaked.
  final String? leakReporter,

  /// The name of the service token.
  final String? name,

  /// UUID.
  final String? serviceTokenId,

  /// Tags associated with the service token, as key-value pairs. On update, replaces all existing tags.
  final Map<String, String>? tags,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'clientId': ?clientId,
      'duration': ?duration,
      'enabled': ?enabled,
      'expiresAt': ?expiresAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'leakReportUrl': ?leakReportUrl,
      'leakReportedAt': ?leakReportedAt,
      'leakReporter': ?leakReporter,
      'name': ?name,
      'serviceTokenId': ?serviceTokenId,
      'tags': ?tags,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      expiresAt: pulumi.decodeOptional(map['expiresAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustAccessServiceTokenFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      leakReportUrl: pulumi.decodeOptional(
        map['leakReportUrl'],
        pulumi.decodeString,
      ),
      leakReportedAt: pulumi.decodeOptional(
        map['leakReportedAt'],
        pulumi.decodeString,
      ),
      leakReporter: pulumi.decodeOptional(
        map['leakReporter'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceTokenId: pulumi.decodeOptional(
        map['serviceTokenId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
