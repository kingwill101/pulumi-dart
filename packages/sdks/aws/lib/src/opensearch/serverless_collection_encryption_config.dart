// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerlessCollectionEncryptionConfig({
  /// Whether to use an AWS owned key for collection encryption.
  required final pulumi.Input<bool> awsOwnedKey,

  /// ARN of the AWS KMS key to use for collection encryption.
  required final pulumi.Input<String> kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsOwnedKey': awsOwnedKey,
      'kmsKeyArn': kmsKeyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsOwnedKey: pulumi.decodeInput(map['awsOwnedKey'], pulumi.decodeBool),
      kmsKeyArn: pulumi.decodeInput(map['kmsKeyArn'], pulumi.decodeString),
    );
  }
}
