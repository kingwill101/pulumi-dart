// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustAccessShortLivedCertificate.
class const GetZeroTrustAccessShortLivedCertificateResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// UUID.
  final String? appId,

  /// The Application Audience (AUD) tag. Identifies the application associated with the CA.
  final String? aud,

  /// UUID.
  final String? id,

  /// The public key to add to your SSH server configuration.
  final String? publicKey,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appId': ?appId,
      'aud': ?aud,
      'id': ?id,
      'publicKey': ?publicKey,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      aud: pulumi.decodeOptional(map['aud'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      publicKey: pulumi.decodeOptional(map['publicKey'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
