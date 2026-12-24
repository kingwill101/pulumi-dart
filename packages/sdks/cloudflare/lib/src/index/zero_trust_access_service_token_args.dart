// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_access_service_token_zero_trust_access_service_token_args_doc}
/// The set of arguments for ZeroTrustAccessServiceToken.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_access_service_token_zero_trust_access_service_token_args_doc}
class const ZeroTrustAccessServiceTokenArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// A version number identifying the current `clientSecret` associated with the service token. Incrementing it triggers a rotation; the previous secret will still be accepted until the time indicated by `previousClientSecretExpiresAt`. If the service token was reported as leaked, `previousClientSecretExpiresAt` is not required, may not be in the future, and the previous secret is discarded immediately.
  final pulumi.Input<double?>? clientSecretVersion,

  /// The duration for how long the service token will be valid. Must be in the format `300ms` or `2h45m`, or the special value `forever` for non-expiring tokens. Valid time units are: ns, us (or µs), ms, s, m, h. The default is 1 year in hours (8760h).
  final pulumi.Input<String?>? duration,

  /// Whether the service token is enabled. A disabled service token cannot be used to authenticate; both its current and previous `clientSecret` stop being accepted, but the token itself is preserved and can be re-enabled. A service token reported as leaked is disabled automatically and cannot be re-enabled until its secret is rotated; attempting to do so returns a 409. Defaults to enabled when omitted on create.
  final pulumi.Input<bool?>? enabled,

  /// The name of the service token.
  required final pulumi.Input<String> name,

  /// The expiration of the previous `clientSecret`. This can be modified at any point after a rotation. For example, you may extend it further into the future if you need more time to update services with the new secret; or move it into the past to immediately invalidate the previous token in case of compromise. Rotating a service token that was reported as leaked discards the previous secret entirely, so no grace period can be set.
  final pulumi.Input<String?>? previousClientSecretExpiresAt,

  /// Tags associated with the service token, as key-value pairs. On update, replaces all existing tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'clientSecretVersion': ?clientSecretVersion,
      'duration': ?duration,
      'enabled': ?enabled,
      'name': name,
      'previousClientSecretExpiresAt': ?previousClientSecretExpiresAt,
      'tags': ?tags,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      clientSecretVersion: pulumi.decodeOptionalInput(
        map['clientSecretVersion'],
        pulumi.decodeNumber,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      previousClientSecretExpiresAt: pulumi.decodeOptionalInput(
        map['previousClientSecretExpiresAt'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
