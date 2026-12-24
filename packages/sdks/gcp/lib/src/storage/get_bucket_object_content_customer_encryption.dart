// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketObjectContentCustomerEncryption({
  /// The encryption algorithm. Default: AES256
  required final pulumi.Input<String> encryptionAlgorithm,

  /// Base64 encoded customer supplied encryption key.
  required final pulumi.Input<String> encryptionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionAlgorithm': encryptionAlgorithm,
      'encryptionKey': encryptionKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionAlgorithm: pulumi.decodeInput(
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
