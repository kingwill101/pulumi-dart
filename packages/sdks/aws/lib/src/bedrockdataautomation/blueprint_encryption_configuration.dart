// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BlueprintEncryptionConfiguration({
  /// Map of key-value pairs to use as the KMS encryption context.
  final pulumi.Input<Map<String, String>?>? kmsEncryptionContext,

  /// Identifier of the KMS key used to encrypt the blueprint.
  required final pulumi.Input<String> kmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsEncryptionContext': ?kmsEncryptionContext,
      'kmsKeyId': kmsKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsEncryptionContext: pulumi.decodeOptionalInput(
        map['kmsEncryptionContext'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
    );
  }
}
