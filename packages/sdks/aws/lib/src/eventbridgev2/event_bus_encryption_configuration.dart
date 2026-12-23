// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class EventBusEncryptionConfiguration {
  /// Identifier of the symmetric AWS KMS customer managed key used to encrypt events. Can be a key ID, key ARN, alias name, or alias ARN. The key policy must grant EventBridge access to the key; see [Encryption at rest for custom event buses](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-custom-bus-encryption.html).
  final pulumi.Input<String> kmsKeyIdentifier;

  /// Creates a new [EventBusEncryptionConfiguration].
  /// [kmsKeyIdentifier] Identifier of the symmetric AWS KMS customer managed key used to encrypt events. Can be a key ID, key ARN, alias name, or alias ARN. The key policy must grant EventBridge access to the key; see [Encryption at rest for custom event buses](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-custom-bus-encryption.html).
  const EventBusEncryptionConfiguration({
    required this.kmsKeyIdentifier,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyIdentifier': kmsKeyIdentifier,
    };
  }

  factory EventBusEncryptionConfiguration.fromMap(Map<String, dynamic> map) {
    return EventBusEncryptionConfiguration(
      kmsKeyIdentifier: pulumi.Input.fromValue(map['kmsKeyIdentifier'] as String),
    );
  }
}
