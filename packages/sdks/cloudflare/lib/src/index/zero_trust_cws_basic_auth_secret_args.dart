// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_cws_basic_auth_secret_zero_trust_cws_basic_auth_secret_args_doc}
/// The set of arguments for ZeroTrustCwsBasicAuthSecret.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_basic_auth_secret_zero_trust_cws_basic_auth_secret_args_doc}
class const ZeroTrustCwsBasicAuthSecretArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// ID of the parent credential
  required final pulumi.Input<String> credentialId,

  /// Optional deactivation deadline (RFC 3339). Omit or null for no expiry.
  final pulumi.Input<String?>? expiresAt,

  /// Password stored only as a one-way hash and never returned. Maximum 72 UTF-8 bytes.
  final pulumi.Input<String?>? password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'credentialId': credentialId,
      'expiresAt': ?expiresAt,
      'password': ?password,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      credentialId: pulumi.decodeInput(
        map['credentialId'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
    );
  }
}
