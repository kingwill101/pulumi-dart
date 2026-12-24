// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Cloud KMS key configuration that a CertificateAuthority will use.
class const KeyVersionSpecResponse({
  /// The algorithm to use for creating a managed Cloud KMS key for a for a simplified experience. All managed keys will be have their ProtectionLevel as `HSM`.
  required final pulumi.Input<String> algorithm,

  /// The resource name for an existing Cloud KMS CryptoKeyVersion in the format `projects/*/locations/*/keyRings/*/cryptoKeys/*/cryptoKeyVersions/*`. This option enables full flexibility in the key's capabilities and properties.
  required final pulumi.Input<String> cloudKmsKeyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'cloudKmsKeyVersion': cloudKmsKeyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      cloudKmsKeyVersion: pulumi.decodeInput(
        map['cloudKmsKeyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
