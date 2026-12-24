// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkstationConfigEncryptionKey({
  /// The name of the Google Cloud KMS encryption key.
  required final pulumi.Input<String> kmsKey,

  /// The service account to use with the specified KMS key.
  required final pulumi.Input<String> kmsKeyServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKey': kmsKey,
      'kmsKeyServiceAccount': kmsKeyServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString),
      kmsKeyServiceAccount: pulumi.decodeInput(
        map['kmsKeyServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
