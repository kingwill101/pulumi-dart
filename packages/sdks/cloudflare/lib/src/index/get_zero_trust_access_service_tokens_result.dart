// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessServiceTokensResult({
  /// The Client ID for the service token. Access will check for this value in the `CF-Access-Client-ID` request header.
  required final pulumi.Input<String> clientId,

  /// The duration for how long the service token will be valid. Must be in the format `300ms` or `2h45m`, or the special value `forever` for non-expiring tokens. Valid time units are: ns, us (or µs), ms, s, m, h. The default is 1 year in hours (8760h).
  required final pulumi.Input<String> duration,

  /// Whether the service token is enabled. A disabled service token cannot be used to authenticate; both its current and previous `clientSecret` stop being accepted, but the token itself is preserved and can be re-enabled. A service token reported as leaked is disabled automatically and cannot be re-enabled until its secret is rotated; attempting to do so returns a 409. Defaults to enabled when omitted on create.
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> expiresAt,

  /// The ID of the service token.
  required final pulumi.Input<String> id,

  /// Where the leaked `clientSecret` was found, if provided by the reporter. Omitted if the token has not been reported as leaked.
  required final pulumi.Input<String> leakReportUrl,

  /// When a secret scanning partner reported this service token's `clientSecret` as leaked. A leaked service token is disabled and must be rotated before it can be re-enabled. Cleared once the secret is rotated. Omitted if the token has not been reported as leaked.
  required final pulumi.Input<String> leakReportedAt,

  /// The secret scanning partner that reported the leak. Omitted if the token has not been reported as leaked.
  required final pulumi.Input<String> leakReporter,

  /// The name of the service token.
  required final pulumi.Input<String> name,

  /// Tags associated with the service token, as key-value pairs. On update, replaces all existing tags.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'duration': duration,
      'enabled': enabled,
      'expiresAt': expiresAt,
      'id': id,
      'leakReportUrl': leakReportUrl,
      'leakReportedAt': leakReportedAt,
      'leakReporter': leakReporter,
      'name': name,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      leakReportUrl: pulumi.decodeInput(
        map['leakReportUrl'],
        pulumi.decodeString,
      ),
      leakReportedAt: pulumi.decodeInput(
        map['leakReportedAt'],
        pulumi.decodeString,
      ),
      leakReporter: pulumi.decodeInput(
        map['leakReporter'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
