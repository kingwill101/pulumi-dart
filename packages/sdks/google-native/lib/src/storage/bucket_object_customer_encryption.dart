// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata of customer-supplied encryption key, if the object is encrypted by such a key.
class const BucketObjectCustomerEncryption({
  /// The encryption algorithm.
  final pulumi.Input<String?>? encryptionAlgorithm,

  /// SHA256 hash value of the encryption key.
  final pulumi.Input<String?>? keySha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionAlgorithm': ?encryptionAlgorithm,
      'keySha256': ?keySha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionAlgorithm: pulumi.decodeOptionalInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      keySha256: pulumi.decodeOptionalInput(
        map['keySha256'],
        pulumi.decodeString,
      ),
    );
  }
}
