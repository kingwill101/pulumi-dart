// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPublicKey.
class const GetPublicKeyResult({
  /// Key ARN of the asymmetric CMK from which the public key was downloaded.
  final String? arn,

  /// Type of the public key that was downloaded.
  final String? customerMasterKeySpec,

  /// Encryption algorithms that AWS KMS supports for this key. Only set when the `keyUsage` of the public key is `ENCRYPT_DECRYPT`.
  final List<String>? encryptionAlgorithms,
  final List<String>? grantTokens,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyId,

  /// Permitted use of the public key. Valid values are `ENCRYPT_DECRYPT` or `SIGN_VERIFY`
  final String? keyUsage,

  /// Exported public key. The value is a DER-encoded X.509 public key, also known as SubjectPublicKeyInfo (SPKI), as defined in [RFC 5280](https://tools.ietf.org/html/rfc5280). The value is Base64-encoded.
  final String? publicKey,

  /// Exported public key. The value is Privacy Enhanced Mail (PEM) encoded.
  final String? publicKeyPem,
  final String? region,

  /// Signing algorithms that AWS KMS supports for this key. Only set when the `keyUsage` of the public key is `SIGN_VERIFY`.
  final List<String>? signingAlgorithms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'customerMasterKeySpec': ?customerMasterKeySpec,
      'encryptionAlgorithms': ?encryptionAlgorithms,
      'grantTokens': ?grantTokens,
      'id': ?id,
      'keyId': ?keyId,
      'keyUsage': ?keyUsage,
      'publicKey': ?publicKey,
      'publicKeyPem': ?publicKeyPem,
      'region': ?region,
      'signingAlgorithms': ?signingAlgorithms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      customerMasterKeySpec: pulumi.decodeOptional(
        map['customerMasterKeySpec'],
        pulumi.decodeString,
      ),
      encryptionAlgorithms: pulumi.decodeOptional(
        map['encryptionAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      grantTokens: pulumi.decodeOptional(
        map['grantTokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyId: pulumi.decodeOptional(map['keyId'], pulumi.decodeString),
      keyUsage: pulumi.decodeOptional(map['keyUsage'], pulumi.decodeString),
      publicKey: pulumi.decodeOptional(map['publicKey'], pulumi.decodeString),
      publicKeyPem: pulumi.decodeOptional(
        map['publicKeyPem'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      signingAlgorithms: pulumi.decodeOptional(
        map['signingAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
