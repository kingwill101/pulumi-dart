// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationApplicationEncryptionConfiguration({
  /// ARN of the KMS key to use for encryption. Required when `keyType` is set to `CUSTOMER_MANAGED_KEY`. The KMS key must be in the same Region as the application.
  final pulumi.Input<String?>? keyId,

  /// Type of encryption key to use. Valid values: `CUSTOMER_MANAGED_KEY`, `AWS_OWNED_KEY`.
  required final pulumi.Input<String> keyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyId': ?keyId, 'keyType': keyType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
    );
  }
}
