// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpaceEncryptionConfiguration({
  /// Encryption strategy. Valid values are `AWS_OWNED` and `CUSTOMER_MANAGED`.
  required final pulumi.Input<String> encryptionStrategy,

  /// ARN of the KMS key to use. Required when `encryptionStrategy` is `CUSTOMER_MANAGED`.
  final pulumi.Input<String?>? kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionStrategy': encryptionStrategy,
      'kmsKeyArn': ?kmsKeyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionStrategy: pulumi.decodeInput(
        map['encryptionStrategy'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
