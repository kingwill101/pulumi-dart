// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceInstanceEncryptionKey({
  /// The self link of the encryption key that is stored in Google Cloud KMS.
  required final pulumi.Input<String> kmsKeySelfLink,

  /// The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used.
  required final pulumi.Input<String> kmsKeyServiceAccount,

  /// The SHA256 hash of the customer's encryption key.
  required final pulumi.Input<String> sha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeySelfLink': kmsKeySelfLink,
      'kmsKeyServiceAccount': kmsKeyServiceAccount,
      'sha256': sha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeySelfLink: pulumi.decodeInput(
        map['kmsKeySelfLink'],
        pulumi.decodeString,
      ),
      kmsKeyServiceAccount: pulumi.decodeInput(
        map['kmsKeyServiceAccount'],
        pulumi.decodeString,
      ),
      sha256: pulumi.decodeInput(map['sha256'], pulumi.decodeString),
    );
  }
}
