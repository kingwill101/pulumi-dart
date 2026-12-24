// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSshPublicKey.
class const GetSshPublicKeyOsloginV1alphaResult({
  /// An expiration time in microseconds since epoch.
  final String? expirationTimeUsec,

  /// The SHA-256 fingerprint of the SSH public key.
  final String? fingerprint,

  /// Public key text in SSH format, defined by RFC4253 section 6.6.
  final String? key,

  /// The canonical resource name.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTimeUsec': ?expirationTimeUsec,
      'fingerprint': ?fingerprint,
      'key': ?key,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTimeUsec: pulumi.decodeOptional(
        map['expirationTimeUsec'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
