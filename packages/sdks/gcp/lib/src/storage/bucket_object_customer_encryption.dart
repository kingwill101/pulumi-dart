// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketObjectCustomerEncryption({
  /// Encryption algorithm. Default: AES256
  final pulumi.Input<String?>? encryptionAlgorithm,

  /// Base64 encoded Customer-Supplied Encryption Key.
  required final pulumi.Input<String> encryptionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionAlgorithm': ?encryptionAlgorithm,
      'encryptionKey': encryptionKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionAlgorithm: pulumi.decodeOptionalInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      encryptionKey: pulumi.decodeInput(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
    );
  }
}
