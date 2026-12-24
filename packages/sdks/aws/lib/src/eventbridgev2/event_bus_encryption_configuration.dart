// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventBusEncryptionConfiguration({
  /// Identifier of the symmetric AWS KMS customer managed key used to encrypt events. Can be a key ID, key ARN, alias name, or alias ARN. The key policy must grant EventBridge access to the key; see [Encryption at rest for custom event buses](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-custom-bus-encryption.html).
  required final pulumi.Input<String> kmsKeyIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyIdentifier': kmsKeyIdentifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyIdentifier: pulumi.decodeInput(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
