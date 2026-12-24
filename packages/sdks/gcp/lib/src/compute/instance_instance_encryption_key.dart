// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceInstanceEncryptionKey({
  /// The selfLink of the encryption key that is
  /// stored in Google Cloud KMS to encrypt the data on this instance.
  final pulumi.Input<String?>? kmsKeySelfLink,

  /// The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used.
  final pulumi.Input<String?>? kmsKeyServiceAccount,

  /// The SHA256 hash of the customer's encryption key.
  final pulumi.Input<String?>? sha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeySelfLink': ?kmsKeySelfLink,
      'kmsKeyServiceAccount': ?kmsKeyServiceAccount,
      'sha256': ?sha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeySelfLink: pulumi.decodeOptionalInput(
        map['kmsKeySelfLink'],
        pulumi.decodeString,
      ),
      kmsKeyServiceAccount: pulumi.decodeOptionalInput(
        map['kmsKeyServiceAccount'],
        pulumi.decodeString,
      ),
      sha256: pulumi.decodeOptionalInput(map['sha256'], pulumi.decodeString),
    );
  }
}
