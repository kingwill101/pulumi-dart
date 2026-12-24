// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_cws_basic_auth_secrets_get_zero_trust_cws_basic_auth_secrets_args_doc}
/// Arguments for getZeroTrustCwsBasicAuthSecrets.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_basic_auth_secrets_get_zero_trust_cws_basic_auth_secrets_args_doc}
class const GetZeroTrustCwsBasicAuthSecretsArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// ID of the parent credential
  required final pulumi.Input<String> credentialId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Field to order results by (default: created*at)
  /// Available values: "created*at".
  final pulumi.Input<String?>? order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'credentialId': credentialId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'order': ?order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      credentialId: pulumi.decodeInput(
        map['credentialId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
    );
  }
}
