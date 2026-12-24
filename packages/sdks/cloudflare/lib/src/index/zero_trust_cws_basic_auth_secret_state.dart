// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustCwsBasicAuthSecret resources.
class const ZeroTrustCwsBasicAuthSecretState({
  /// Cloudflare account ID (32-character hexadecimal string)
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// ID of the parent credential
  final pulumi.Input<String?>? credentialId,

  /// Optional deactivation deadline (RFC 3339). Omit or null for no expiry.
  final pulumi.Input<String?>? expiresAt,

  /// Password stored only as a one-way hash and never returned. Maximum 72 UTF-8 bytes.
  final pulumi.Input<String?>? password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'credentialId': ?credentialId,
      'expiresAt': ?expiresAt,
      'password': ?password,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      credentialId: pulumi.decodeOptionalInput(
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
